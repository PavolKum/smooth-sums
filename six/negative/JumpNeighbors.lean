import Reject
set_option autoImplicit false
namespace Reject.JumpNeighbors

theorem open32Left : Fits 32 27 1 2006911698 := by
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
#print axioms open32Left

theorem open32Right : Fits 32 27 1 2006911700 := by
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
#print axioms open32Right

theorem closed32Left : Fits 32 27 0 1286450486 := by
  refine ⟨[62985600, 63281250, 63700992, 63772920, 64000000, 65536000, 65610000, 66355200, 66430125, 67500000, 68024448, 68343750, 69120000, 69984000, 70858800, 71663616, 71744535, 73728000, 73811250], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨7, 9, 2, by decide +kernel⟩
  · exact ⟨1, 4, 8, by decide +kernel⟩
  · exact ⟨18, 5, 0, by decide +kernel⟩
  · exact ⟨3, 13, 1, by decide +kernel⟩
  · exact ⟨12, 0, 6, by decide +kernel⟩
  · exact ⟨19, 0, 3, by decide +kernel⟩
  · exact ⟨4, 8, 4, by decide +kernel⟩
  · exact ⟨15, 4, 2, by decide +kernel⟩
  · exact ⟨0, 12, 3, by decide +kernel⟩
  · exact ⟨5, 3, 7, by decide +kernel⟩
  · exact ⟨7, 12, 0, by decide +kernel⟩
  · exact ⟨1, 7, 6, by decide +kernel⟩
  · exact ⟨12, 3, 4, by decide +kernel⟩
  · exact ⟨8, 7, 3, by decide +kernel⟩
  · exact ⟨4, 11, 2, by decide +kernel⟩
  · exact ⟨15, 7, 0, by decide +kernel⟩
  · exact ⟨0, 15, 1, by decide +kernel⟩
  · exact ⟨16, 2, 3, by decide +kernel⟩
  · exact ⟨1, 10, 4, by decide +kernel⟩
#print axioms closed32Left

theorem closed32Right : Fits 32 27 0 1286450488 := by
  refine ⟨[62208000, 62914560, 62985600, 63281250, 63772920, 65610000, 66430125, 67108864, 67184640, 67500000, 68024448, 68343750, 70312500, 70778880, 70858800, 71663616, 71744535, 72000000, 73728000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨11, 5, 3, by decide +kernel⟩
  · exact ⟨22, 1, 1, by decide +kernel⟩
  · exact ⟨7, 9, 2, by decide +kernel⟩
  · exact ⟨1, 4, 8, by decide +kernel⟩
  · exact ⟨3, 13, 1, by decide +kernel⟩
  · exact ⟨4, 8, 4, by decide +kernel⟩
  · exact ⟨0, 12, 3, by decide +kernel⟩
  · exact ⟨26, 0, 0, by decide +kernel⟩
  · exact ⟨11, 8, 1, by decide +kernel⟩
  · exact ⟨5, 3, 7, by decide +kernel⟩
  · exact ⟨7, 12, 0, by decide +kernel⟩
  · exact ⟨1, 7, 6, by decide +kernel⟩
  · exact ⟨2, 2, 9, by decide +kernel⟩
  · exact ⟨19, 3, 1, by decide +kernel⟩
  · exact ⟨4, 11, 2, by decide +kernel⟩
  · exact ⟨15, 7, 0, by decide +kernel⟩
  · exact ⟨0, 15, 1, by decide +kernel⟩
  · exact ⟨9, 2, 6, by decide +kernel⟩
  · exact ⟨16, 2, 3, by decide +kernel⟩
#print axioms closed32Right

theorem rescuedAt32 : Fits 32 27 0 2006911699 := by
  refine ⟨[97200000, 97656250, 100000000, 101250000, 102036672, 102400000, 102515625, 103680000, 104857600, 104976000, 105468750, 106168320, 106288200, 107495424, 110592000, 111974400, 113246208, 113906250, 115200000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨7, 5, 5, by decide +kernel⟩
  · exact ⟨1, 0, 11, by decide +kernel⟩
  · exact ⟨8, 0, 8, by decide +kernel⟩
  · exact ⟨4, 4, 7, by decide +kernel⟩
  · exact ⟨6, 13, 0, by decide +kernel⟩
  · exact ⟨15, 0, 5, by decide +kernel⟩
  · exact ⟨0, 8, 6, by decide +kernel⟩
  · exact ⟨11, 4, 4, by decide +kernel⟩
  · exact ⟨22, 0, 2, by decide +kernel⟩
  · exact ⟨7, 8, 3, by decide +kernel⟩
  · exact ⟨1, 3, 9, by decide +kernel⟩
  · exact ⟨18, 4, 1, by decide +kernel⟩
  · exact ⟨3, 12, 2, by decide +kernel⟩
  · exact ⟨14, 8, 0, by decide +kernel⟩
  · exact ⟨15, 3, 3, by decide +kernel⟩
  · exact ⟨11, 7, 2, by decide +kernel⟩
  · exact ⟨22, 3, 0, by decide +kernel⟩
  · exact ⟨1, 6, 7, by decide +kernel⟩
  · exact ⟨12, 2, 5, by decide +kernel⟩
#print axioms rescuedAt32

end Reject.JumpNeighbors
