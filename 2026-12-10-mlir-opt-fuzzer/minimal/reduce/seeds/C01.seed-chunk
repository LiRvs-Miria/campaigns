

// CHECK-LABEL: func @mask_out_of_place_undefined_dest(
func.func @mask_out_of_place_undefined_dest(%val: vector<16xf32>, %idx: index, %m0: vector<16xi1>) -> (tensor<?xf32>, tensor<?xf32>) {
  //     CHECK: %[[cast:.*]] = memref.cast
  //     CHECK: %[[dim:.*]] = memref.dim %[[cast]]
  //     CHECK: %[[alloc:.*]] = memref.alloc(%[[dim]])
  //     CHECK: vector.mask %{{.*}} { vector.transfer_write %{{.*}}, %[[alloc]][%{{.*}}] : vector<16xf32>, memref<?xf32> } : vector<16xi1>
  //     CHECK: vector.mask %{{.*}} { vector.transfer_write %{{.*}}, %[[cast]][%{{.*}}] : vector<16xf32>, memref<?xf32> } : vector<16xi1>
  %0 = tensor.empty() : tensor<32xf32>
  %1 = tensor.cast %0 : tensor<32xf32> to tensor<?xf32>
  %2 = vector.mask %m0 { vector.transfer_write %val, %1[%idx] : vector<16xf32>, tensor<?xf32> } : vector<16xi1> -> tensor<?xf32>
  %3 = vector.mask %m0 { vector.transfer_write %val, %1[%idx] : vector<16xf32>, tensor<?xf32> } : vector<16xi1> -> tensor<?xf32>
  //     CHECK: return %[[alloc]], %[[cast]]
  return %2, %3 : tensor<?xf32>, tensor<?xf32>
}

