module {
  llvm.func @test(%arg0: !llvm.ptr) {
    %0 = acc.create varPtr(%arg0 : !llvm.ptr) varType(f32) -> !llvm.ptr
    acc.parallel dataOperands(%0 : !llvm.ptr) {
      acc.yield
    }
    llvm.return
  }
}
