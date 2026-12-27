import Slab0_500_990295320_8388608_0_42
import Slab0_500_990295320_8388608_42_84
import Slab0_500_990295320_8388608_84_126
import Slab0_500_990295320_8388608_126_168
import Slab0_500_990295320_8388608_168_210
import Slab0_500_990295320_8388608_210_252
import Slab0_500_990295320_8388608_252_294
import Slab0_500_990295320_8388608_294_336
import Slab0_500_990295320_8388608_336_378
import Slab0_500_990295320_8388608_378_420
import Slab0_500_990295320_8388608_420_462
import Slab0_500_990295320_8388608_462_500
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band0_500_990295320_8388608
theorem rectangle : Rectangle (Four.groups7 0) 500 990295320 8388608 0 500 :=
  (glue (glue (glue (glue Slab0_500_990295320_8388608_0_42.covered Slab0_500_990295320_8388608_42_84.covered) (glue Slab0_500_990295320_8388608_84_126.covered Slab0_500_990295320_8388608_126_168.covered)) (glue (glue Slab0_500_990295320_8388608_168_210.covered Slab0_500_990295320_8388608_210_252.covered) (glue Slab0_500_990295320_8388608_252_294.covered Slab0_500_990295320_8388608_294_336.covered))) (glue (glue Slab0_500_990295320_8388608_336_378.covered Slab0_500_990295320_8388608_378_420.covered) (glue Slab0_500_990295320_8388608_420_462.covered Slab0_500_990295320_8388608_462_500.covered)))
theorem complete (m : Nat) (lo : 495147660000 ≤ m) (hi : m ≤ 499341963999) :
    Hit (Four.groups7 0) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 495147660000 ≤ m) (hi : m ≤ 499341963999) :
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
end Oct.Ribbon.Band0_500_990295320_8388608
