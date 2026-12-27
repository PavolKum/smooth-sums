import Reject
set_option autoImplicit false
namespace Reject.NextNeighbors

theorem nextLeft : Fits 13 11 0 2006911698 := by
  refine ⟨[93750000, 94371840, 94478400, 94921875, 95551488, 95659380, 96000000, 97200000, 97656250, 98304000, 100000000, 100663296, 102515625, 103680000, 104857600, 106168320, 106288200, 107495424, 108000000, 109350000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨4, 1, 9, by decide +kernel⟩
  · exact ⟨21, 2, 1, by decide +kernel⟩
  · exact ⟨6, 10, 2, by decide +kernel⟩
  · exact ⟨0, 5, 8, by decide +kernel⟩
  · exact ⟨17, 6, 0, by decide +kernel⟩
  · exact ⟨2, 14, 1, by decide +kernel⟩
  · exact ⟨11, 1, 6, by decide +kernel⟩
  · exact ⟨7, 5, 5, by decide +kernel⟩
  · exact ⟨1, 0, 11, by decide +kernel⟩
  · exact ⟨18, 1, 3, by decide +kernel⟩
  · exact ⟨8, 0, 8, by decide +kernel⟩
  · exact ⟨25, 1, 0, by decide +kernel⟩
  · exact ⟨0, 8, 6, by decide +kernel⟩
  · exact ⟨11, 4, 4, by decide +kernel⟩
  · exact ⟨22, 0, 2, by decide +kernel⟩
  · exact ⟨18, 4, 1, by decide +kernel⟩
  · exact ⟨3, 12, 2, by decide +kernel⟩
  · exact ⟨14, 8, 0, by decide +kernel⟩
  · exact ⟨8, 3, 6, by decide +kernel⟩
  · exact ⟨4, 7, 5, by decide +kernel⟩
#print axioms nextLeft

theorem nextRight : Fits 13 11 0 2006911700 := by
  refine ⟨[93312000, 93750000, 94478400, 94921875, 95551488, 96000000, 97200000, 97656250, 98415000, 99532800, 100663296, 101250000, 102036672, 102515625, 104857600, 105468750, 106168320, 106288200, 107495424, 109350000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨10, 6, 3, by decide +kernel⟩
  · exact ⟨4, 1, 9, by decide +kernel⟩
  · exact ⟨6, 10, 2, by decide +kernel⟩
  · exact ⟨0, 5, 8, by decide +kernel⟩
  · exact ⟨17, 6, 0, by decide +kernel⟩
  · exact ⟨11, 1, 6, by decide +kernel⟩
  · exact ⟨7, 5, 5, by decide +kernel⟩
  · exact ⟨1, 0, 11, by decide +kernel⟩
  · exact ⟨3, 9, 4, by decide +kernel⟩
  · exact ⟨14, 5, 2, by decide +kernel⟩
  · exact ⟨25, 1, 0, by decide +kernel⟩
  · exact ⟨4, 4, 7, by decide +kernel⟩
  · exact ⟨6, 13, 0, by decide +kernel⟩
  · exact ⟨0, 8, 6, by decide +kernel⟩
  · exact ⟨22, 0, 2, by decide +kernel⟩
  · exact ⟨1, 3, 9, by decide +kernel⟩
  · exact ⟨18, 4, 1, by decide +kernel⟩
  · exact ⟨3, 12, 2, by decide +kernel⟩
  · exact ⟨14, 8, 0, by decide +kernel⟩
  · exact ⟨4, 7, 5, by decide +kernel⟩
#print axioms nextRight

end Reject.NextNeighbors
