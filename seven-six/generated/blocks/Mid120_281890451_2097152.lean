import Zone120_281890451_2097152_0_61
import Zone120_281890451_2097152_61_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_281890451_2097152
theorem rectangle : Rect 120 281890451 2097152 0 120 := (glue Zone120_281890451_2097152_0_61.covered Zone120_281890451_2097152_61_120.covered)
theorem covered : Span 33826854120 34078512360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_281890451_2097152
