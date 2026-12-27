import Slab1_640_1013494938_8388608_0_36
import Slab1_640_1013494938_8388608_36_72
import Slab1_640_1013494938_8388608_72_108
import Slab1_640_1013494938_8388608_108_144
import Slab1_640_1013494938_8388608_144_180
import Slab1_640_1013494938_8388608_180_216
import Slab1_640_1013494938_8388608_216_252
import Slab1_640_1013494938_8388608_252_288
import Slab1_640_1013494938_8388608_288_324
import Slab1_640_1013494938_8388608_324_360
import Slab1_640_1013494938_8388608_360_396
import Slab1_640_1013494938_8388608_396_432
import Slab1_640_1013494938_8388608_432_468
import Slab1_640_1013494938_8388608_468_504
import Slab1_640_1013494938_8388608_504_540
import Slab1_640_1013494938_8388608_540_576
import Slab1_640_1013494938_8388608_576_612
import Slab1_640_1013494938_8388608_612_640
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band1_640_1013494938_8388608
theorem rectangle : Rectangle (Four.groups7 1) 640 1013494938 8388608 0 640 :=
  (glue (glue (glue (glue (glue Slab1_640_1013494938_8388608_0_36.covered Slab1_640_1013494938_8388608_36_72.covered) (glue Slab1_640_1013494938_8388608_72_108.covered Slab1_640_1013494938_8388608_108_144.covered)) (glue (glue Slab1_640_1013494938_8388608_144_180.covered Slab1_640_1013494938_8388608_180_216.covered) (glue Slab1_640_1013494938_8388608_216_252.covered Slab1_640_1013494938_8388608_252_288.covered))) (glue (glue (glue Slab1_640_1013494938_8388608_288_324.covered Slab1_640_1013494938_8388608_324_360.covered) (glue Slab1_640_1013494938_8388608_360_396.covered Slab1_640_1013494938_8388608_396_432.covered)) (glue (glue Slab1_640_1013494938_8388608_432_468.covered Slab1_640_1013494938_8388608_468_504.covered) (glue Slab1_640_1013494938_8388608_504_540.covered Slab1_640_1013494938_8388608_540_576.covered)))) (glue Slab1_640_1013494938_8388608_576_612.covered Slab1_640_1013494938_8388608_612_640.covered))
theorem complete (m : Nat) (lo : 648636760320 ≤ m) (hi : m ≤ 654005469439) :
    Hit (Four.groups7 1) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 648636760320 ≤ m) (hi : m ≤ 654005469439) :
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
end Oct.Ribbon.Band1_640_1013494938_8388608
