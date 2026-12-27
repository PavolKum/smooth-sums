import Reject
set_option autoImplicit false
namespace Reject.SevenNeighbors

theorem sevenLeft : Fits 7 6 0 11880262286 := by
  refine ⟨[583200000, 585937500, 589824000, 590490000, 597196800, 600000000, 603979776, 607500000, 614400000, 622080000, 625000000, 629856000, 637009920, 648000000, 663552000, 664301250, 671088640, 671846400, 675000000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨8, 6, 5, by decide +kernel⟩
  · exact ⟨2, 1, 11, by decide +kernel⟩
  · exact ⟨19, 2, 3, by decide +kernel⟩
  · exact ⟨4, 10, 4, by decide +kernel⟩
  · exact ⟨15, 6, 2, by decide +kernel⟩
  · exact ⟨9, 1, 8, by decide +kernel⟩
  · exact ⟨26, 2, 0, by decide +kernel⟩
  · exact ⟨5, 5, 7, by decide +kernel⟩
  · exact ⟨16, 1, 5, by decide +kernel⟩
  · exact ⟨12, 5, 4, by decide +kernel⟩
  · exact ⟨6, 0, 10, by decide +kernel⟩
  · exact ⟨8, 9, 3, by decide +kernel⟩
  · exact ⟨19, 5, 1, by decide +kernel⟩
  · exact ⟨9, 4, 6, by decide +kernel⟩
  · exact ⟨16, 4, 3, by decide +kernel⟩
  · exact ⟨1, 12, 4, by decide +kernel⟩
  · exact ⟨27, 0, 1, by decide +kernel⟩
  · exact ⟨12, 8, 2, by decide +kernel⟩
  · exact ⟨6, 3, 8, by decide +kernel⟩
#print axioms sevenLeft

theorem sevenRight : Fits 7 6 0 11880262288 := by
  refine ⟨[455625000, 459165024, 460800000, 471859200, 474609375, 477757440, 478296900, 480000000, 483729408, 486000000, 488281250, 491520000, 492075000, 503316480, 503884800, 506250000, 509607936, 512000000, 512578125, 518400000, 524880000, 527343750, 530841600, 531441000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨3, 6, 7, by decide +kernel⟩
  · exact ⟨5, 15, 0, by decide +kernel⟩
  · exact ⟨14, 2, 5, by decide +kernel⟩
  · exact ⟨21, 2, 2, by decide +kernel⟩
  · exact ⟨0, 5, 9, by decide +kernel⟩
  · exact ⟨17, 6, 1, by decide +kernel⟩
  · exact ⟨2, 14, 2, by decide +kernel⟩
  · exact ⟨11, 1, 7, by decide +kernel⟩
  · exact ⟨13, 10, 0, by decide +kernel⟩
  · exact ⟨7, 5, 6, by decide +kernel⟩
  · exact ⟨1, 0, 12, by decide +kernel⟩
  · exact ⟨18, 1, 4, by decide +kernel⟩
  · exact ⟨3, 9, 5, by decide +kernel⟩
  · exact ⟨25, 1, 1, by decide +kernel⟩
  · exact ⟨10, 9, 2, by decide +kernel⟩
  · exact ⟨4, 4, 8, by decide +kernel⟩
  · exact ⟨21, 5, 0, by decide +kernel⟩
  · exact ⟨15, 0, 6, by decide +kernel⟩
  · exact ⟨0, 8, 7, by decide +kernel⟩
  · exact ⟨11, 4, 5, by decide +kernel⟩
  · exact ⟨7, 8, 4, by decide +kernel⟩
  · exact ⟨1, 3, 10, by decide +kernel⟩
  · exact ⟨18, 4, 2, by decide +kernel⟩
  · exact ⟨3, 12, 3, by decide +kernel⟩
#print axioms sevenRight

end Reject.SevenNeighbors
