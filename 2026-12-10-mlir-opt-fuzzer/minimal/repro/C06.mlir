module {
  llvm.func @caller() -> i32 {
    %0 = llvm.mlir.constant(3 : i32) : i32
    %1 = llvm.mlir.constant(2 : i32) : i32
    %2 = llvm.mlir.constant(1 : i32) : i32
    %3 = llvm.call @foo(%2, %1, %0) vararg(!llvm.func<i32 (i32, ...)>) : (i32, i32, i32) -> i32
    llvm.return %3 : i32
  }
  llvm.func @foo(%arg0: i32, ...) -> i32 {
    %0 = llvm.mlir.constant(41 : i32) : i32
    %1 = llvm.mlir.constant(1 : i32) : i32
    %2 = llvm.alloca %1 x !llvm.array<1 x struct<"struct.va_list", (i32, i32, ptr, ptr)>> {alignment = 8 : i64} : (i32) -> !llvm.ptr
    %3 = llvm.getelementptr %2[0, 0, 0] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<1 x struct<"struct.va_list", (i32, i32, ptr, ptr)>>
    %4 = llvm.load %3 : !llvm.ptr -> i32
    %5 = llvm.icmp "ult" %4, %0 : i32
    llvm.cond_br %5, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %6 = llvm.getelementptr %2[0, 0, 3] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<1 x struct<"struct.va_list", (i32, i32, ptr, ptr)>>
    %7 = llvm.load %6 : !llvm.ptr -> !llvm.ptr
    %8 = llvm.zext %4 : i32 to i64
    %9 = llvm.getelementptr %7[%8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    llvm.br ^bb3(%9 : !llvm.ptr)
  ^bb2:  // pred: ^bb0
    %10 = llvm.getelementptr %2[0, 0, 2] : (!llvm.ptr) -> !llvm.ptr, !llvm.array<1 x struct<"struct.va_list", (i32, i32, ptr, ptr)>>
    %11 = llvm.load %10 : !llvm.ptr -> !llvm.ptr
    llvm.br ^bb3(%11 : !llvm.ptr)
  ^bb3(%12: !llvm.ptr):  // 2 preds: ^bb1, ^bb2
    %13 = llvm.load %12 : !llvm.ptr -> i32
    llvm.return %13 : i32
  }
}
