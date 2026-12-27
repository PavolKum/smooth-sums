import Zone240_260918931_2097152_0_139
import Zone240_260918931_2097152_139_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_260918931_2097152
theorem rectangle : Rect 240 260918931 2097152 0 240 := (glue Zone240_260918931_2097152_0_139.covered Zone240_260918931_2097152_139_240.covered)
theorem covered : Span 62620543440 63123859920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_260918931_2097152
