import Zone120_208490131_2097152_0_27
import Zone120_208490131_2097152_27_53
import Zone120_208490131_2097152_53_77
import Zone120_208490131_2097152_77_101
import Zone120_208490131_2097152_101_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_208490131_2097152
theorem rectangle : Rect 120 208490131 2097152 0 120 := (glue (glue (glue Zone120_208490131_2097152_0_27.covered Zone120_208490131_2097152_27_53.covered) (glue Zone120_208490131_2097152_53_77.covered Zone120_208490131_2097152_77_101.covered)) Zone120_208490131_2097152_101_120.covered)
theorem covered : Span 25018815720 25270473960 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_208490131_2097152
