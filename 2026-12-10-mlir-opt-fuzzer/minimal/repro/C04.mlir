module {
  acc.private.recipe @privatization_memref_dyn : memref<?xi32> init {
  ^bb0(%arg0: memref<?xi32>):
    %c0 = arith.constant 0 : index
    %dim = memref.dim %arg0, %c0 : memref<?xi32>
    %alloca = memref.alloca(%dim) : memref<?xi32>
    acc.yield %alloca : memref<?xi32>
  } destroy {
  ^bb0(%arg0: memref<?xi32>, %arg1: memref<?xi32>):
    acc.terminator
  }
  func.func @private_dyn(%arg0: memref<?xi32>) {
    %c0 = arith.constant 0 : index
    %c1336_i32 = arith.constant 1336 : i32
    %0 = acc.private varPtr(%arg0 : memref<?xi32>) recipe(@privatization_memref_dyn) implicit(true) name("t") -> memref<?xi32>
    acc.parallel private(%0 : memref<?xi32>) {
      acc.yield
    }
    return
  }
}
