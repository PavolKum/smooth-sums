import Zone120_216878739_2097152_0_43
import Zone120_216878739_2097152_43_85
import Zone120_216878739_2097152_85_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_216878739_2097152
theorem rectangle : Rect 120 216878739 2097152 0 120 := (glue (glue Zone120_216878739_2097152_0_43.covered Zone120_216878739_2097152_43_85.covered) Zone120_216878739_2097152_85_120.covered)
theorem covered : Span 26025448680 26277106920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_216878739_2097152
