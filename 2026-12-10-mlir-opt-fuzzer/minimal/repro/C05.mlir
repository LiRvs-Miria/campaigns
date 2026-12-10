module {
  acc.reduction.recipe @reduction_mul_array : memref<4xcomplex<f32>> reduction_operator <mul> init {
  ^bb0(%arg0: memref<4xcomplex<f32>>):
    %alloca = memref.alloca() : memref<4xcomplex<f32>>
    acc.yield %alloca : memref<4xcomplex<f32>>
  } combiner {
  ^bb0(%arg0: memref<4xcomplex<f32>>, %arg1: memref<4xcomplex<f32>>):
    acc.yield %arg0 : memref<4xcomplex<f32>>
  }
  func.func @array_complex_mul(%arg0: memref<4xcomplex<f32>>) {
    %0 = acc.reduction varPtr(%arg0 : memref<4xcomplex<f32>>) recipe(@reduction_mul_array) -> memref<4xcomplex<f32>>
    acc.parallel reduction(%0 : memref<4xcomplex<f32>>) {
      acc.yield
    }
    return
  }
}
