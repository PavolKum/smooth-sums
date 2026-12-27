import Slab0_500_931646528_8388608_0_28
import Slab0_500_931646528_8388608_28_56
import Slab0_500_931646528_8388608_56_84
import Slab0_500_931646528_8388608_84_112
import Slab0_500_931646528_8388608_112_140
import Slab0_500_931646528_8388608_140_168
import Slab0_500_931646528_8388608_168_196
import Slab0_500_931646528_8388608_196_224
import Slab0_500_931646528_8388608_224_252
import Slab0_500_931646528_8388608_252_280
import Slab0_500_931646528_8388608_280_308
import Slab0_500_931646528_8388608_308_336
import Slab0_500_931646528_8388608_336_364
import Slab0_500_931646528_8388608_364_392
import Slab0_500_931646528_8388608_392_420
import Slab0_500_931646528_8388608_420_448
import Slab0_500_931646528_8388608_448_476
import Slab0_500_931646528_8388608_476_500
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band0_500_931646528_8388608
theorem rectangle : Rectangle (Four.groups7 0) 500 931646528 8388608 0 500 :=
  (glue (glue (glue (glue (glue Slab0_500_931646528_8388608_0_28.covered Slab0_500_931646528_8388608_28_56.covered) (glue Slab0_500_931646528_8388608_56_84.covered Slab0_500_931646528_8388608_84_112.covered)) (glue (glue Slab0_500_931646528_8388608_112_140.covered Slab0_500_931646528_8388608_140_168.covered) (glue Slab0_500_931646528_8388608_168_196.covered Slab0_500_931646528_8388608_196_224.covered))) (glue (glue (glue Slab0_500_931646528_8388608_224_252.covered Slab0_500_931646528_8388608_252_280.covered) (glue Slab0_500_931646528_8388608_280_308.covered Slab0_500_931646528_8388608_308_336.covered)) (glue (glue Slab0_500_931646528_8388608_336_364.covered Slab0_500_931646528_8388608_364_392.covered) (glue Slab0_500_931646528_8388608_392_420.covered Slab0_500_931646528_8388608_420_448.covered)))) (glue Slab0_500_931646528_8388608_448_476.covered Slab0_500_931646528_8388608_476_500.covered))
theorem complete (m : Nat) (lo : 465823264000 ≤ m) (hi : m ≤ 470017567999) :
    Hit (Four.groups7 0) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 465823264000 ≤ m) (hi : m ≤ 470017567999) :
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
end Oct.Ribbon.Band0_500_931646528_8388608
