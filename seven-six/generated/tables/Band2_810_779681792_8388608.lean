import Slab2_810_779681792_8388608_0_27
import Slab2_810_779681792_8388608_27_54
import Slab2_810_779681792_8388608_54_81
import Slab2_810_779681792_8388608_81_108
import Slab2_810_779681792_8388608_108_135
import Slab2_810_779681792_8388608_135_162
import Slab2_810_779681792_8388608_162_189
import Slab2_810_779681792_8388608_189_216
import Slab2_810_779681792_8388608_216_243
import Slab2_810_779681792_8388608_243_270
import Slab2_810_779681792_8388608_270_297
import Slab2_810_779681792_8388608_297_324
import Slab2_810_779681792_8388608_324_351
import Slab2_810_779681792_8388608_351_378
import Slab2_810_779681792_8388608_378_405
import Slab2_810_779681792_8388608_405_432
import Slab2_810_779681792_8388608_432_459
import Slab2_810_779681792_8388608_459_486
import Slab2_810_779681792_8388608_486_513
import Slab2_810_779681792_8388608_513_540
import Slab2_810_779681792_8388608_540_567
import Slab2_810_779681792_8388608_567_594
import Slab2_810_779681792_8388608_594_621
import Slab2_810_779681792_8388608_621_648
import Slab2_810_779681792_8388608_648_675
import Slab2_810_779681792_8388608_675_702
import Slab2_810_779681792_8388608_702_729
import Slab2_810_779681792_8388608_729_756
import Slab2_810_779681792_8388608_756_783
import Slab2_810_779681792_8388608_783_810
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Ribbon.Band2_810_779681792_8388608
theorem rectangle : Rectangle (Four.groups7 2) 810 779681792 8388608 0 810 :=
  (glue (glue (glue (glue (glue Slab2_810_779681792_8388608_0_27.covered Slab2_810_779681792_8388608_27_54.covered) (glue Slab2_810_779681792_8388608_54_81.covered Slab2_810_779681792_8388608_81_108.covered)) (glue (glue Slab2_810_779681792_8388608_108_135.covered Slab2_810_779681792_8388608_135_162.covered) (glue Slab2_810_779681792_8388608_162_189.covered Slab2_810_779681792_8388608_189_216.covered))) (glue (glue (glue Slab2_810_779681792_8388608_216_243.covered Slab2_810_779681792_8388608_243_270.covered) (glue Slab2_810_779681792_8388608_270_297.covered Slab2_810_779681792_8388608_297_324.covered)) (glue (glue Slab2_810_779681792_8388608_324_351.covered Slab2_810_779681792_8388608_351_378.covered) (glue Slab2_810_779681792_8388608_378_405.covered Slab2_810_779681792_8388608_405_432.covered)))) (glue (glue (glue (glue Slab2_810_779681792_8388608_432_459.covered Slab2_810_779681792_8388608_459_486.covered) (glue Slab2_810_779681792_8388608_486_513.covered Slab2_810_779681792_8388608_513_540.covered)) (glue (glue Slab2_810_779681792_8388608_540_567.covered Slab2_810_779681792_8388608_567_594.covered) (glue Slab2_810_779681792_8388608_594_621.covered Slab2_810_779681792_8388608_621_648.covered))) (glue (glue (glue Slab2_810_779681792_8388608_648_675.covered Slab2_810_779681792_8388608_675_702.covered) (glue Slab2_810_779681792_8388608_702_729.covered Slab2_810_779681792_8388608_729_756.covered)) (glue Slab2_810_779681792_8388608_756_783.covered Slab2_810_779681792_8388608_783_810.covered))))
theorem complete (m : Nat) (lo : 631542251520 ≤ m) (hi : m ≤ 638337023999) :
    Hit (Four.groups7 2) m :=
  consecutive (by decide) rectangle m lo (by omega)
theorem representable (m : Nat) (lo : 631542251520 ≤ m) (hi : m ≤ 638337023999) :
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
end Oct.Ribbon.Band2_810_779681792_8388608
