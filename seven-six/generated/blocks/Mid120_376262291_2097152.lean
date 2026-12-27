import Zone120_376262291_2097152_0_83
import Zone120_376262291_2097152_83_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_376262291_2097152
theorem rectangle : Rect 120 376262291 2097152 0 120 := (glue Zone120_376262291_2097152_0_83.covered Zone120_376262291_2097152_83_120.covered)
theorem covered : Span 45151474920 45403133160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_376262291_2097152
