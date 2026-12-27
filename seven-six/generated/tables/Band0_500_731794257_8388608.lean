import Slab0_500_731794257_8388608_0_45
import Slab0_500_731794257_8388608_45_90
import Slab0_500_731794257_8388608_90_135
import Slab0_500_731794257_8388608_135_180
import Slab0_500_731794257_8388608_180_225
import Slab0_500_731794257_8388608_225_270
import Slab0_500_731794257_8388608_270_315
import Slab0_500_731794257_8388608_315_360
import Slab0_500_731794257_8388608_360_405
import Slab0_500_731794257_8388608_405_450
import Slab0_500_731794257_8388608_450_495
import Slab0_500_731794257_8388608_495_500
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band0_500_731794257_8388608
theorem rectangle : Rectangle (Four.groups7 0) 500 731794257 8388608 0 500 :=
  (glue (glue (glue (glue Slab0_500_731794257_8388608_0_45.covered Slab0_500_731794257_8388608_45_90.covered) (glue Slab0_500_731794257_8388608_90_135.covered Slab0_500_731794257_8388608_135_180.covered)) (glue (glue Slab0_500_731794257_8388608_180_225.covered Slab0_500_731794257_8388608_225_270.covered) (glue Slab0_500_731794257_8388608_270_315.covered Slab0_500_731794257_8388608_315_360.covered))) (glue (glue Slab0_500_731794257_8388608_360_405.covered Slab0_500_731794257_8388608_405_450.covered) (glue Slab0_500_731794257_8388608_450_495.covered Slab0_500_731794257_8388608_495_500.covered)))
theorem complete (m : Nat) (lo : 365897128500 ≤ m) (hi : m ≤ 370091432499) :
    Hit (Four.groups7 0) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 365897128500 ≤ m) (hi : m ≤ 370091432499) :
    Rep 7 6 m := by
  obtain ⟨g,hg,xs,nd,sub,s⟩ := complete m lo hi
  have ok := List.all_eq_true.mp (Four.listCheck 0 (by decide)) g hg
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
end Oct.Ribbon.Band0_500_731794257_8388608
