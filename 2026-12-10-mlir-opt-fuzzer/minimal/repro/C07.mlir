module {
  llvm.func @test_parallel_do_simd() {
    %0 = llvm.mlir.constant(1000 : i32) : i32
    %1 = llvm.mlir.constant(1 : i32) : i32
    omp.parallel {
      %2 = llvm.mlir.constant(1 : i64) : i64
      %3 = llvm.alloca %2 x i32 {bindc_name = "i", pinned} : (i64) -> !llvm.ptr
      omp.wsloop {
        omp.simd {
          omp.loop_nest (%arg0) : i32 = (%1) to (%0) inclusive step (%1) {
            llvm.store %arg0, %3 : i32, !llvm.ptr
            omp.yield
          }
        } {omp.composite}
      } {omp.composite}
      omp.terminator
    }
    llvm.return
  }
}
