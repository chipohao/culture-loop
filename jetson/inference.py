"""Shared fixed-shape TensorRT inference for the thermal and sensor demos."""
import ctypes

import cv2
import numpy as np


class TensorRTInference:
    """Fixed-size input and output buffers for a single-image TensorRT engine."""

    def __init__(self, engine_path):
        import tensorrt as trt

        self.cuda = ctypes.CDLL("libcudart.so.12")
        self.cuda.cudaMalloc.argtypes = [ctypes.POINTER(ctypes.c_void_p), ctypes.c_size_t]
        self.cuda.cudaFree.argtypes = [ctypes.c_void_p]
        self.cuda.cudaMemcpy.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_int]
        self.cuda.cudaStreamCreate.argtypes = [ctypes.POINTER(ctypes.c_void_p)]
        self.cuda.cudaStreamSynchronize.argtypes = [ctypes.c_void_p]
        self.cuda.cudaStreamDestroy.argtypes = [ctypes.c_void_p]
        self.logger = trt.Logger(trt.Logger.WARNING)
        self.runtime = trt.Runtime(self.logger)
        self.engine = self.runtime.deserialize_cuda_engine(engine_path.read_bytes())
        if self.engine is None or self.engine.num_io_tensors != 2:
            raise RuntimeError("Expected a TensorRT engine with one input and one output.")
        self.context = self.engine.create_execution_context()
        self.buffers = {}
        self.stream = ctypes.c_void_p()
        try:
            self.check(self.cuda.cudaStreamCreate(ctypes.byref(self.stream)))
            for index in range(self.engine.num_io_tensors):
                name = self.engine.get_tensor_name(index)
                shape = tuple(self.engine.get_tensor_shape(name))
                dtype = trt.nptype(self.engine.get_tensor_dtype(name))
                array = np.empty(shape, dtype=dtype)
                pointer = ctypes.c_void_p()
                self.check(self.cuda.cudaMalloc(ctypes.byref(pointer), array.nbytes))
                self.buffers[name] = (array, pointer)
                if not self.context.set_tensor_address(name, pointer.value):
                    raise RuntimeError(f"Cannot bind TensorRT buffer {name}.")
                if self.engine.get_tensor_mode(name) == trt.TensorIOMode.INPUT:
                    self.input = self.buffers[name]
                else:
                    self.output = self.buffers[name]
            if self.input[0].shape != (1, 3, 224, 224):
                raise RuntimeError(f"Unexpected input shape {self.input[0].shape}.")
        except BaseException:
            self.close()
            raise

    @staticmethod
    def check(status):
        if status:
            raise RuntimeError(f"CUDA runtime error {status}.")

    def __call__(self, blob):
        array, pointer = self.input
        np.copyto(array, blob)
        self.check(self.cuda.cudaMemcpy(pointer, array.ctypes.data, array.nbytes, 1))
        if not self.context.execute_async_v3(stream_handle=self.stream.value):
            raise RuntimeError("TensorRT inference failed.")
        self.check(self.cuda.cudaStreamSynchronize(self.stream))
        array, pointer = self.output
        self.check(self.cuda.cudaMemcpy(array.ctypes.data, pointer, array.nbytes, 2))
        return array

    def close(self):
        if self.stream:
            self.cuda.cudaStreamDestroy(self.stream)
            self.stream = ctypes.c_void_p()
        for _, pointer in self.buffers.values():
            self.cuda.cudaFree(pointer)
        self.buffers.clear()


def image_blob(frame):
    rgb = cv2.cvtColor(cv2.resize(frame, (224, 224)), cv2.COLOR_BGR2RGB).astype(np.float32)
    rgb *= 1 / 255
    rgb -= np.array([.485, .456, .406], dtype=np.float32)
    rgb /= np.array([.229, .224, .225], dtype=np.float32)
    return np.ascontiguousarray(rgb.transpose(2, 0, 1)[None, ...])
