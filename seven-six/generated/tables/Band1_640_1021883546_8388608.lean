import Slab1_640_1021883546_8388608_0_54
import Slab1_640_1021883546_8388608_54_108
import Slab1_640_1021883546_8388608_108_162
import Slab1_640_1021883546_8388608_162_216
import Slab1_640_1021883546_8388608_216_270
import Slab1_640_1021883546_8388608_270_324
import Slab1_640_1021883546_8388608_324_378
import Slab1_640_1021883546_8388608_378_432
import Slab1_640_1021883546_8388608_432_486
import Slab1_640_1021883546_8388608_486_540
import Slab1_640_1021883546_8388608_540_594
import Slab1_640_1021883546_8388608_594_640
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band1_640_1021883546_8388608
theorem rectangle : Rectangle (Four.groups7 1) 640 1021883546 8388608 0 640 :=
  (glue (glue (glue (glue Slab1_640_1021883546_8388608_0_54.covered Slab1_640_1021883546_8388608_54_108.covered) (glue Slab1_640_1021883546_8388608_108_162.covered Slab1_640_1021883546_8388608_162_216.covered)) (glue (glue Slab1_640_1021883546_8388608_216_270.covered Slab1_640_1021883546_8388608_270_324.covered) (glue Slab1_640_1021883546_8388608_324_378.covered Slab1_640_1021883546_8388608_378_432.covered))) (glue (glue Slab1_640_1021883546_8388608_432_486.covered Slab1_640_1021883546_8388608_486_540.covered) (glue Slab1_640_1021883546_8388608_540_594.covered Slab1_640_1021883546_8388608_594_640.covered)))
theorem complete (m : Nat) (lo : 654005469440 ≤ m) (hi : m ≤ 659374178559) :
    Hit (Four.groups7 1) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 654005469440 ≤ m) (hi : m ≤ 659374178559) :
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
end Oct.Ribbon.Band1_640_1021883546_8388608
