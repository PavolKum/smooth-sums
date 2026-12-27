import Slab0_500_898092096_8388608_0_84
import Slab0_500_898092096_8388608_84_168
import Slab0_500_898092096_8388608_168_252
import Slab0_500_898092096_8388608_252_336
import Slab0_500_898092096_8388608_336_420
import Slab0_500_898092096_8388608_420_500
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band0_500_898092096_8388608
theorem rectangle : Rectangle (Four.groups7 0) 500 898092096 8388608 0 500 :=
  (glue (glue (glue Slab0_500_898092096_8388608_0_84.covered Slab0_500_898092096_8388608_84_168.covered) (glue Slab0_500_898092096_8388608_168_252.covered Slab0_500_898092096_8388608_252_336.covered)) (glue Slab0_500_898092096_8388608_336_420.covered Slab0_500_898092096_8388608_420_500.covered))
theorem complete (m : Nat) (lo : 449046048000 ≤ m) (hi : m ≤ 453240351999) :
    Hit (Four.groups7 0) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 449046048000 ≤ m) (hi : m ≤ 453240351999) :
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
end Oct.Ribbon.Band0_500_898092096_8388608
