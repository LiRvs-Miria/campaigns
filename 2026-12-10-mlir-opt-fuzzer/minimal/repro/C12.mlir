module {
  func.func @last_mod_openacc_host_data(%arg0: memref<f32>, %arg1: memref<f32>) -> memref<f32> {
    %0 = acc.use_device varPtr(%arg1 : memref<f32>) varType(tensor<f32>) -> memref<f32>
    acc.host_data dataOperands(%0 : memref<f32>) {
      acc.terminator
    }
    return %arg0 : memref<f32>
  }
}
