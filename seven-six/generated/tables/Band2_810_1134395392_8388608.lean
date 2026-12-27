import Slab2_810_1134395392_8388608_0_34
import Slab2_810_1134395392_8388608_34_68
import Slab2_810_1134395392_8388608_68_102
import Slab2_810_1134395392_8388608_102_136
import Slab2_810_1134395392_8388608_136_170
import Slab2_810_1134395392_8388608_170_204
import Slab2_810_1134395392_8388608_204_238
import Slab2_810_1134395392_8388608_238_272
import Slab2_810_1134395392_8388608_272_306
import Slab2_810_1134395392_8388608_306_340
import Slab2_810_1134395392_8388608_340_374
import Slab2_810_1134395392_8388608_374_408
import Slab2_810_1134395392_8388608_408_442
import Slab2_810_1134395392_8388608_442_476
import Slab2_810_1134395392_8388608_476_510
import Slab2_810_1134395392_8388608_510_544
import Slab2_810_1134395392_8388608_544_578
import Slab2_810_1134395392_8388608_578_612
import Slab2_810_1134395392_8388608_612_646
import Slab2_810_1134395392_8388608_646_680
import Slab2_810_1134395392_8388608_680_714
import Slab2_810_1134395392_8388608_714_748
import Slab2_810_1134395392_8388608_748_782
import Slab2_810_1134395392_8388608_782_810
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band2_810_1134395392_8388608
theorem rectangle : Rectangle (Four.groups7 2) 810 1134395392 8388608 0 810 :=
  (glue (glue (glue (glue (glue Slab2_810_1134395392_8388608_0_34.covered Slab2_810_1134395392_8388608_34_68.covered) (glue Slab2_810_1134395392_8388608_68_102.covered Slab2_810_1134395392_8388608_102_136.covered)) (glue (glue Slab2_810_1134395392_8388608_136_170.covered Slab2_810_1134395392_8388608_170_204.covered) (glue Slab2_810_1134395392_8388608_204_238.covered Slab2_810_1134395392_8388608_238_272.covered))) (glue (glue (glue Slab2_810_1134395392_8388608_272_306.covered Slab2_810_1134395392_8388608_306_340.covered) (glue Slab2_810_1134395392_8388608_340_374.covered Slab2_810_1134395392_8388608_374_408.covered)) (glue (glue Slab2_810_1134395392_8388608_408_442.covered Slab2_810_1134395392_8388608_442_476.covered) (glue Slab2_810_1134395392_8388608_476_510.covered Slab2_810_1134395392_8388608_510_544.covered)))) (glue (glue (glue Slab2_810_1134395392_8388608_544_578.covered Slab2_810_1134395392_8388608_578_612.covered) (glue Slab2_810_1134395392_8388608_612_646.covered Slab2_810_1134395392_8388608_646_680.covered)) (glue (glue Slab2_810_1134395392_8388608_680_714.covered Slab2_810_1134395392_8388608_714_748.covered) (glue Slab2_810_1134395392_8388608_748_782.covered Slab2_810_1134395392_8388608_782_810.covered))))
theorem complete (m : Nat) (lo : 918860267520 ≤ m) (hi : m ≤ 925655039999) :
    Hit (Four.groups7 2) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 918860267520 ≤ m) (hi : m ≤ 925655039999) :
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
end Oct.Ribbon.Band2_810_1134395392_8388608
