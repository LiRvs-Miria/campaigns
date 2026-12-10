func.func @mask_out_of_place_undefined_dest(%val: vector<16xf32>, %idx: index, %m0: vector<16xi1>) -> (tensor<?xf32>, tensor<?xf32>) {
  %0 = tensor.empty() : tensor<32xf32>
  %1 = tensor.cast %0 : tensor<32xf32> to tensor<?xf32>
  %2 = vector.mask %m0 { vector.transfer_write %val, %1[%idx] : vector<16xf32>, tensor<?xf32> } : vector<16xi1> -> tensor<?xf32>
  %3 = vector.mask %m0 { vector.transfer_write %val, %1[%idx] : vector<16xf32>, tensor<?xf32> } : vector<16xi1> -> tensor<?xf32>
  return %2, %3 : tensor<?xf32>, tensor<?xf32>
}
