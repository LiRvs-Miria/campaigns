module {
  acc.firstprivate.recipe @firstprivatization_memref_i32 : memref<i32> init {
  ^bb0(%arg0: memref<i32>):
    %alloca = memref.alloca() : memref<i32>
    acc.yield %alloca : memref<i32>
  } copy {
  ^bb0(%arg0: memref<i32>, %arg1: memref<i32>):
    acc.terminator
  } destroy {
  ^bb0(%arg0: memref<i32>, %arg1: memref<i32>):
    acc.terminator
  }
  func.func @firstpriv() {
    %alloca = memref.alloca() : memref<i32>
    %0 = acc.firstprivate varPtr(%alloca : memref<i32>) recipe(@firstprivatization_memref_i32) implicit(true) name("t") -> memref<i32>
    acc.parallel firstprivate(%0 : memref<i32>) {
      acc.yield
    }
    return
  }
}
