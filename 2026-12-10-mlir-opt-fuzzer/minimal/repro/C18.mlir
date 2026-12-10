module {
  func.func @inconsistent_memory_space() -> tensor<5xf32> {
    %0 = bufferization.alloc_tensor() <{memory_space = 0 : ui64}> : tensor<5xf32>
    cf.br ^bb1(%0 : tensor<5xf32>)
  ^bb1(%1: tensor<5xf32>):  // 2 preds: ^bb0, ^bb2
    return %1 : tensor<5xf32>
  ^bb2:  // no predecessors
    %2 = bufferization.alloc_tensor() <{memory_space = 1 : ui64}> : tensor<5xf32>
    cf.br ^bb1(%2 : tensor<5xf32>)
  }
}
