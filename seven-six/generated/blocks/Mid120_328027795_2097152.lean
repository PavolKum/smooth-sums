import Zone120_328027795_2097152_0_67
import Zone120_328027795_2097152_67_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_328027795_2097152
theorem rectangle : Rect 120 328027795 2097152 0 120 := (glue Zone120_328027795_2097152_0_67.covered Zone120_328027795_2097152_67_120.covered)
theorem covered : Span 39363335400 39614993640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_328027795_2097152
