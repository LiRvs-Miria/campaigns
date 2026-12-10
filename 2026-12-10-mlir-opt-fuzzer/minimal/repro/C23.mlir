module {
  llvm.func @map_name_from_attr(%arg0: !llvm.ptr) {
    %0 = omp.map.info var_ptr(%arg0 : !llvm.ptr, i32) map_clauses(tofrom) capture(ByRef) name("x") -> !llvm.ptr
    omp.target_data map_entries(%0 : !llvm.ptr) {
      omp.terminator
    }
    llvm.return
  }
}
