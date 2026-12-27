import Reject
set_option autoImplicit false
namespace Reject.First7Sum

theorem atLimit : Fits 2560 2187 0 11880262287 := by
  refine ⟨[680244480, 691200000, 699840000, 703125000, 716636160, 720000000, 738112500, 746496000, 755827200, 759375000, 764411904, 765275040, 774840978, 777600000, 791015625, 796262400], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨8, 12, 1, by decide +kernel⟩
  · exact ⟨13, 3, 5, by decide +kernel⟩
  · exact ⟨9, 7, 4, by decide +kernel⟩
  · exact ⟨3, 2, 10, by decide +kernel⟩
  · exact ⟨16, 7, 1, by decide +kernel⟩
  · exact ⟨10, 2, 7, by decide +kernel⟩
  · exact ⟨2, 10, 5, by decide +kernel⟩
  · exact ⟨13, 6, 3, by decide +kernel⟩
  · exact ⟨9, 10, 2, by decide +kernel⟩
  · exact ⟨3, 5, 8, by decide +kernel⟩
  · exact ⟨20, 6, 0, by decide +kernel⟩
  · exact ⟨5, 14, 1, by decide +kernel⟩
  · exact ⟨1, 18, 0, by decide +kernel⟩
  · exact ⟨10, 5, 5, by decide +kernel⟩
  · exact ⟨0, 4, 10, by decide +kernel⟩
  · exact ⟨17, 5, 2, by decide +kernel⟩
#print axioms atLimit
end Reject.First7Sum
