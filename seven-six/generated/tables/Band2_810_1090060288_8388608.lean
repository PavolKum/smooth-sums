import Slab2_810_1090060288_8388608_0_68
import Slab2_810_1090060288_8388608_68_136
import Slab2_810_1090060288_8388608_136_204
import Slab2_810_1090060288_8388608_204_272
import Slab2_810_1090060288_8388608_272_340
import Slab2_810_1090060288_8388608_340_408
import Slab2_810_1090060288_8388608_408_476
import Slab2_810_1090060288_8388608_476_544
import Slab2_810_1090060288_8388608_544_612
import Slab2_810_1090060288_8388608_612_680
import Slab2_810_1090060288_8388608_680_748
import Slab2_810_1090060288_8388608_748_810
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band2_810_1090060288_8388608
theorem rectangle : Rectangle (Four.groups7 2) 810 1090060288 8388608 0 810 :=
  (glue (glue (glue (glue Slab2_810_1090060288_8388608_0_68.covered Slab2_810_1090060288_8388608_68_136.covered) (glue Slab2_810_1090060288_8388608_136_204.covered Slab2_810_1090060288_8388608_204_272.covered)) (glue (glue Slab2_810_1090060288_8388608_272_340.covered Slab2_810_1090060288_8388608_340_408.covered) (glue Slab2_810_1090060288_8388608_408_476.covered Slab2_810_1090060288_8388608_476_544.covered))) (glue (glue Slab2_810_1090060288_8388608_544_612.covered Slab2_810_1090060288_8388608_612_680.covered) (glue Slab2_810_1090060288_8388608_680_748.covered Slab2_810_1090060288_8388608_748_810.covered)))
theorem complete (m : Nat) (lo : 882948833280 ≤ m) (hi : m ≤ 889743605759) :
    Hit (Four.groups7 2) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 882948833280 ≤ m) (hi : m ≤ 889743605759) :
    Rep 7 6 m := by
  obtain ⟨g,hg,xs,nd,sub,s⟩ := complete m lo hi
  have ok := List.all_eq_true.mp (Four.listCheck 2 (by decide)) g hg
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
end Oct.Ribbon.Band2_810_1090060288_8388608
