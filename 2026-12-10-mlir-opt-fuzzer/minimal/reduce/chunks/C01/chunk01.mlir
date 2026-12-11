

// CHECK-LABEL: func @mask_out_of_place(
//  CHECK-SAME:     %[[t0:.*]]: memref<?xf32, strided<[?], offset: ?>>
func.func @mask_out_of_place(%t0: tensor<?xf32>, %val: vector<16xf32>, %idx: index, %m0: vector<16xi1>) -> (tensor<?xf32>, tensor<?xf32>) {
  //     CHECK: %[[alloc:.*]] = memref.alloc
  //     CHECK: memref.copy %[[t0]], %[[alloc]]
  //     CHECK: vector.mask %{{.*}} { vector.transfer_write %{{.*}}, %[[alloc]][%{{.*}}] : vector<16xf32>, memref<?xf32> } : vector<16xi1>
  %0 = vector.mask %m0 { vector.transfer_write %val, %t0[%idx] : vector<16xf32>, tensor<?xf32> } : vector<16xi1> -> tensor<?xf32>
  //     CHECK: return %[[alloc]], %[[t0]]
  return %0, %t0 : tensor<?xf32>, tensor<?xf32>
}

