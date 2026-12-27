import Reject
set_option autoImplicit false
namespace Reject.Neighbors

theorem closedLeft : Fits 6 5 0 261669008 := by
  refine ⟨[13996800, 14155776, 14171760, 14745600, 14762250, 15116544, 15187500, 15360000, 15552000, 15625000, 15728640, 15925248, 15943230, 16000000, 16200000, 16402500, 16796160], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨8, 7, 2, by decide +kernel⟩
  · exact ⟨19, 3, 0, by decide +kernel⟩
  · exact ⟨4, 11, 1, by decide +kernel⟩
  · exact ⟨16, 2, 2, by decide +kernel⟩
  · exact ⟨1, 10, 3, by decide +kernel⟩
  · exact ⟨8, 10, 0, by decide +kernel⟩
  · exact ⟨2, 5, 6, by decide +kernel⟩
  · exact ⟨13, 1, 4, by decide +kernel⟩
  · exact ⟨9, 5, 3, by decide +kernel⟩
  · exact ⟨3, 0, 9, by decide +kernel⟩
  · exact ⟨20, 1, 1, by decide +kernel⟩
  · exact ⟨16, 5, 0, by decide +kernel⟩
  · exact ⟨1, 13, 1, by decide +kernel⟩
  · exact ⟨10, 0, 6, by decide +kernel⟩
  · exact ⟨6, 4, 5, by decide +kernel⟩
  · exact ⟨2, 8, 4, by decide +kernel⟩
  · exact ⟨9, 8, 1, by decide +kernel⟩
#print axioms closedLeft

theorem closedRight : Fits 6 5 0 261669010 := by
  refine ⟨[14929920, 15000000, 15187500, 15360000, 15552000, 15925248, 15943230, 16402500, 16588800, 16777216, 16796160, 16875000, 17006112, 17694720, 17714700, 17915904], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨12, 6, 1, by decide +kernel⟩
  · exact ⟨6, 1, 7, by decide +kernel⟩
  · exact ⟨2, 5, 6, by decide +kernel⟩
  · exact ⟨13, 1, 4, by decide +kernel⟩
  · exact ⟨9, 5, 3, by decide +kernel⟩
  · exact ⟨16, 5, 0, by decide +kernel⟩
  · exact ⟨1, 13, 1, by decide +kernel⟩
  · exact ⟨2, 8, 4, by decide +kernel⟩
  · exact ⟨13, 4, 2, by decide +kernel⟩
  · exact ⟨24, 0, 0, by decide +kernel⟩
  · exact ⟨9, 8, 1, by decide +kernel⟩
  · exact ⟨3, 3, 7, by decide +kernel⟩
  · exact ⟨5, 12, 0, by decide +kernel⟩
  · exact ⟨17, 3, 1, by decide +kernel⟩
  · exact ⟨2, 11, 2, by decide +kernel⟩
  · exact ⟨13, 7, 0, by decide +kernel⟩
#print axioms closedRight

theorem strictLeft : Fits 6 5 1 456252875 := by
  refine ⟨[22118400, 22143375, 22394880, 22500000, 22674816, 23328000, 23437500, 23619600, 23887872, 24000000, 24300000, 24576000, 24883200, 25000000, 25165824, 25194240, 25509168, 25600000, 25920000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨15, 3, 2, by decide +kernel⟩
  · exact ⟨0, 11, 3, by decide +kernel⟩
  · exact ⟨11, 7, 1, by decide +kernel⟩
  · exact ⟨5, 2, 7, by decide +kernel⟩
  · exact ⟨7, 11, 0, by decide +kernel⟩
  · exact ⟨8, 6, 3, by decide +kernel⟩
  · exact ⟨2, 1, 9, by decide +kernel⟩
  · exact ⟨4, 10, 2, by decide +kernel⟩
  · exact ⟨15, 6, 0, by decide +kernel⟩
  · exact ⟨9, 1, 6, by decide +kernel⟩
  · exact ⟨5, 5, 5, by decide +kernel⟩
  · exact ⟨16, 1, 3, by decide +kernel⟩
  · exact ⟨12, 5, 2, by decide +kernel⟩
  · exact ⟨6, 0, 8, by decide +kernel⟩
  · exact ⟨23, 1, 0, by decide +kernel⟩
  · exact ⟨8, 9, 1, by decide +kernel⟩
  · exact ⟨4, 13, 0, by decide +kernel⟩
  · exact ⟨13, 0, 5, by decide +kernel⟩
  · exact ⟨9, 4, 4, by decide +kernel⟩
#print axioms strictLeft

theorem strictRight : Fits 6 5 1 456252877 := by
  refine ⟨[27993600, 28311552, 28343520, 28697814, 29296875, 29524500, 29859840, 30375000, 31104000, 31457280, 31492800, 31850496, 32000000, 32768000, 33177600], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨9, 7, 2, by decide +kernel⟩
  · exact ⟨20, 3, 0, by decide +kernel⟩
  · exact ⟨5, 11, 1, by decide +kernel⟩
  · exact ⟨1, 15, 0, by decide +kernel⟩
  · exact ⟨0, 1, 10, by decide +kernel⟩
  · exact ⟨2, 10, 3, by decide +kernel⟩
  · exact ⟨13, 6, 1, by decide +kernel⟩
  · exact ⟨3, 5, 6, by decide +kernel⟩
  · exact ⟨10, 5, 3, by decide +kernel⟩
  · exact ⟨21, 1, 1, by decide +kernel⟩
  · exact ⟨6, 9, 2, by decide +kernel⟩
  · exact ⟨17, 5, 0, by decide +kernel⟩
  · exact ⟨11, 0, 6, by decide +kernel⟩
  · exact ⟨18, 0, 3, by decide +kernel⟩
  · exact ⟨14, 4, 2, by decide +kernel⟩
#print axioms strictRight

theorem probeLeft : Fits 19 16 0 1022636150 := by
  refine ⟨[52428800, 52734375, 53084160, 53747712, 54000000, 54675000, 55987200, 56623104, 56687040, 56953125, 57395628, 57600000, 58593750, 58982400, 59719680, 60466176, 60750000, 62208000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨21, 0, 2, by decide +kernel⟩
  · exact ⟨0, 3, 9, by decide +kernel⟩
  · exact ⟨17, 4, 1, by decide +kernel⟩
  · exact ⟨13, 8, 0, by decide +kernel⟩
  · exact ⟨7, 3, 6, by decide +kernel⟩
  · exact ⟨3, 7, 5, by decide +kernel⟩
  · exact ⟨10, 7, 2, by decide +kernel⟩
  · exact ⟨21, 3, 0, by decide +kernel⟩
  · exact ⟨6, 11, 1, by decide +kernel⟩
  · exact ⟨0, 6, 7, by decide +kernel⟩
  · exact ⟨2, 15, 0, by decide +kernel⟩
  · exact ⟨11, 2, 5, by decide +kernel⟩
  · exact ⟨1, 1, 10, by decide +kernel⟩
  · exact ⟨18, 2, 2, by decide +kernel⟩
  · exact ⟨14, 6, 1, by decide +kernel⟩
  · exact ⟨10, 10, 0, by decide +kernel⟩
  · exact ⟨4, 5, 6, by decide +kernel⟩
  · exact ⟨11, 5, 3, by decide +kernel⟩
#print axioms probeLeft

theorem probeRight : Fits 19 16 0 1022636152 := by
  refine ⟨[55296000, 56623104, 56687040, 56953125, 57395628, 58320000, 58593750, 58982400, 59049000, 61440000, 61509375, 62208000, 62914560, 63281250, 63772920, 64000000, 65610000], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨14, 3, 3, by decide +kernel⟩
  · exact ⟨21, 3, 0, by decide +kernel⟩
  · exact ⟨6, 11, 1, by decide +kernel⟩
  · exact ⟨0, 6, 7, by decide +kernel⟩
  · exact ⟨2, 15, 0, by decide +kernel⟩
  · exact ⟨7, 6, 4, by decide +kernel⟩
  · exact ⟨1, 1, 10, by decide +kernel⟩
  · exact ⟨18, 2, 2, by decide +kernel⟩
  · exact ⟨3, 10, 3, by decide +kernel⟩
  · exact ⟨15, 1, 4, by decide +kernel⟩
  · exact ⟨0, 9, 5, by decide +kernel⟩
  · exact ⟨11, 5, 3, by decide +kernel⟩
  · exact ⟨22, 1, 1, by decide +kernel⟩
  · exact ⟨1, 4, 8, by decide +kernel⟩
  · exact ⟨3, 13, 1, by decide +kernel⟩
  · exact ⟨12, 0, 6, by decide +kernel⟩
  · exact ⟨4, 8, 4, by decide +kernel⟩
#print axioms probeRight

theorem rescuedByEquality : Fits 6 5 0 456252876 := by
  refine ⟨[26214400, 26244000, 26542080, 26572050, 27000000, 27648000, 28125000, 28311552, 28697814, 28800000, 29491200, 29524500, 30000000, 30375000, 31250000, 31457280], by decide +kernel, by decide +kernel, by decide +kernel, ?_, by decide +kernel⟩
  intro v hv
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨20, 0, 2, by decide +kernel⟩
  · exact ⟨5, 8, 3, by decide +kernel⟩
  · exact ⟨16, 4, 1, by decide +kernel⟩
  · exact ⟨1, 12, 2, by decide +kernel⟩
  · exact ⟨6, 3, 6, by decide +kernel⟩
  · exact ⟨13, 3, 3, by decide +kernel⟩
  · exact ⟨3, 2, 8, by decide +kernel⟩
  · exact ⟨20, 3, 0, by decide +kernel⟩
  · exact ⟨1, 15, 0, by decide +kernel⟩
  · exact ⟨10, 2, 5, by decide +kernel⟩
  · exact ⟨17, 2, 2, by decide +kernel⟩
  · exact ⟨2, 10, 3, by decide +kernel⟩
  · exact ⟨7, 1, 7, by decide +kernel⟩
  · exact ⟨3, 5, 6, by decide +kernel⟩
  · exact ⟨4, 0, 9, by decide +kernel⟩
  · exact ⟨21, 1, 1, by decide +kernel⟩
#print axioms rescuedByEquality

end Reject.Neighbors
