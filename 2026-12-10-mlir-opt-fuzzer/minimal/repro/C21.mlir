module {
  module attributes {test.name = "Normal function call"} {
    llvm.func @foo(%arg0: i32) -> i32 {
      %0 = llvm.mlir.constant(2 : i32) : i32
      %1 = llvm.sub %arg0, %0 : i32
      %2 = llvm.call @bar(%arg0, %1) : (i32, i32) -> i32
      llvm.return %2 : i32
    }
    llvm.func @bar(%arg0: i32, %arg1: i32) -> i32 {
      %0 = llvm.add %arg0, %arg1 : i32
      %1 = llvm.call @foo(%0) : (i32) -> i32
      llvm.return %1 : i32
    }
    llvm.func @entry(%arg0: i32) -> i32 {
      %0 = llvm.mlir.constant(2 : i32) : i32
      %1 = llvm.mlir.constant(0 : i32) : i32
      %2 = llvm.icmp "sgt" %arg0, %1 : i32
      llvm.cond_br %2, ^bb1, ^bb2
    ^bb1:  // pred: ^bb0
      %3 = llvm.call @foo(%arg0) : (i32) -> i32
      llvm.br ^bb3(%3 : i32)
    ^bb2:  // pred: ^bb0
      %4 = llvm.add %arg0, %0 : i32
      %5 = llvm.call @bar(%arg0, %4) : (i32, i32) -> i32
      llvm.br ^bb3(%5 : i32)
    ^bb3(%6: i32):  // 2 preds: ^bb1, ^bb2
      llvm.return %6 : i32
    }
  }
}
