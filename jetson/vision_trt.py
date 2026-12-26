"""Static TensorRT 10 runner for YOLO; existing SqueezeNet runner is separate."""
import ctypes
from pathlib import Path

import numpy as np


class StaticTensorRT:
    def __init__(self, engine_path):
        import tensorrt as trt
        self.cuda = ctypes.CDLL('libcudart.so.12')
        self.cuda.cudaMalloc.argtypes = [ctypes.POINTER(ctypes.c_void_p), ctypes.c_size_t]
        self.cuda.cudaFree.argtypes = [ctypes.c_void_p]
        self.cuda.cudaMemcpy.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int]
        self.cuda.cudaStreamCreate.argtypes = [ctypes.POINTER(ctypes.c_void_p)]
        self.cuda.cudaStreamSynchronize.argtypes = [ctypes.c_void_p]
        self.cuda.cudaStreamDestroy.argtypes = [ctypes.c_void_p]
        self.logger = trt.Logger(trt.Logger.WARNING)
        self.runtime = trt.Runtime(self.logger)
        self.engine = self.runtime.deserialize_cuda_engine(Path(engine_path).read_bytes())
        if self.engine is None:
            raise RuntimeError('Cannot deserialize TensorRT engine')
        self.context = self.engine.create_execution_context()
        self.buffers = {}
        self.inputs, self.outputs = [], []
        self.stream = ctypes.c_void_p()
        try:
            self.check(self.cuda.cudaStreamCreate(ctypes.byref(self.stream)))
            for index in range(self.engine.num_io_tensors):
                name = self.engine.get_tensor_name(index)
                shape = tuple(self.engine.get_tensor_shape(name))
                if not shape or any(n <= 0 for n in shape):
                    raise ValueError('Only fixed positive tensor shapes are supported')
                array = np.empty(shape, dtype=trt.nptype(self.engine.get_tensor_dtype(name)))
                pointer = ctypes.c_void_p()
                self.check(self.cuda.cudaMalloc(ctypes.byref(pointer), array.nbytes))
                self.buffers[name] = (array, pointer)
                if not self.context.set_tensor_address(name, pointer.value):
                    raise RuntimeError('Cannot bind ' + name)
                collection = self.inputs if self.engine.get_tensor_mode(name) == trt.TensorIOMode.INPUT else self.outputs
                collection.append(name)
            if len(self.inputs) != 1:
                raise ValueError('Expected one image input')
        except BaseException:
            self.close()
            raise

    @staticmethod
    def check(status):
        if status:
            raise RuntimeError(f'CUDA runtime error {status}')

    def upload(self, blob):
        array, pointer = self.buffers[self.inputs[0]]
        if blob.shape != array.shape:
            raise ValueError(f'Expected {array.shape}, received {blob.shape}')
        np.copyto(array, blob)
        self.check(self.cuda.cudaMemcpy(pointer, array.ctypes.data, array.nbytes, 1))

    def execute(self, download=True):
        if not self.context.execute_async_v3(stream_handle=self.stream.value):
            raise RuntimeError('TensorRT execution failed')
        self.check(self.cuda.cudaStreamSynchronize(self.stream))
        if not download:
            return None
        result = {}
        for name in self.outputs:
            array, pointer = self.buffers[name]
            self.check(self.cuda.cudaMemcpy(array.ctypes.data, pointer, array.nbytes, 2))
            result[name] = array
        return result

    def close(self):
        if self.stream:
            self.cuda.cudaStreamSynchronize(self.stream)
            self.cuda.cudaStreamDestroy(self.stream)
            self.stream = ctypes.c_void_p()
        for _, pointer in self.buffers.values():
            self.cuda.cudaFree(pointer)
        self.buffers.clear()
