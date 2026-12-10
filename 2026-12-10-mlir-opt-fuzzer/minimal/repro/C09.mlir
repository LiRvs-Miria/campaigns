module {
  llvm.func @printf(!llvm.ptr, ...) -> i32
  llvm.mlir.global internal constant @str0("WG size of kernel = %d X %d\0A\00") {addr_space = 0 : i32}
  llvm.func @main(%arg0: i32, %arg1: !llvm.ptr) -> i32 {
    omp.parallel {
      %1 = llvm.mlir.constant(1 : i64) : i64
      %2 = llvm.mlir.constant(10 : i64) : i64
      %3 = llvm.mlir.constant(0 : i64) : i64
      %4 = llvm.mlir.constant(0 : i32) : i32
      %5 = llvm.alloca %1 x i64 : (i64) -> !llvm.ptr
      omp.wsloop {
        omp.loop_nest (%arg2) : i64 = (%3) to (%2) step (%1) {
          %6 = llvm.load %5 : !llvm.ptr -> i64
          omp.yield
        }
      }
      omp.terminator
    }
    %0 = llvm.mlir.constant(0 : i32) : i32
    llvm.return %0 : i32
  }
}
