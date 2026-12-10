module {
  llvm.func @compare_capture_prefix(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr) {
    %0 = llvm.load %arg1 : !llvm.ptr -> i32
    %1 = llvm.load %arg2 : !llvm.ptr -> i32
    omp.atomic.capture memory_order(relaxed) {
      omp.atomic.read %arg3 = %arg0 : !llvm.ptr, !llvm.ptr, i32
      omp.atomic.compare %arg0 : !llvm.ptr {
      ^bb0(%arg4: i32):
        %2 = llvm.icmp "eq" %arg4, %0 : i32
        %3 = llvm.select %2, %1, %arg4 : i1, i32
        omp.yield(%3 : i32)
      }
    }
    llvm.return
  }
}
