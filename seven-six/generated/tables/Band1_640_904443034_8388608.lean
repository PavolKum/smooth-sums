import Slab1_640_904443034_8388608_0_107
import Slab1_640_904443034_8388608_107_214
import Slab1_640_904443034_8388608_214_321
import Slab1_640_904443034_8388608_321_428
import Slab1_640_904443034_8388608_428_535
import Slab1_640_904443034_8388608_535_640
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band1_640_904443034_8388608
theorem rectangle : Rectangle (Four.groups7 1) 640 904443034 8388608 0 640 :=
  (glue (glue (glue Slab1_640_904443034_8388608_0_107.covered Slab1_640_904443034_8388608_107_214.covered) (glue Slab1_640_904443034_8388608_214_321.covered Slab1_640_904443034_8388608_321_428.covered)) (glue Slab1_640_904443034_8388608_428_535.covered Slab1_640_904443034_8388608_535_640.covered))
theorem complete (m : Nat) (lo : 578843541760 ≤ m) (hi : m ≤ 584212250879) :
    Hit (Four.groups7 1) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 578843541760 ≤ m) (hi : m ≤ 584212250879) :
    Rep 7 6 m := by
  obtain ⟨g,hg,xs,nd,sub,s⟩ := complete m lo hi
  have ok := List.all_eq_true.mp (Four.listCheck 1 (by decide)) g hg
  simp only [Four.valid7,Bool.and_eq_true,decide_eq_true_eq] at ok
  apply legal (L:=g.1) _ (by omega)
  refine ⟨xs,nd,?_,s⟩
  intro a ha
  have good := List.all_eq_true.mp ok.2 a (sub a ha)
  simp only [Bool.and_eq_true,decide_eq_true_eq] at good
  exact ⟨marked good.1.1,good.1.2,good.2⟩
#check complete
#check representable
#print axioms complete
#print axioms representable
end Oct.Ribbon.Band1_640_904443034_8388608
