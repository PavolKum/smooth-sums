import Zone120_348999315_2097152_0_101
import Zone120_348999315_2097152_101_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_348999315_2097152
theorem rectangle : Rect 120 348999315 2097152 0 120 := (glue Zone120_348999315_2097152_0_101.covered Zone120_348999315_2097152_101_120.covered)
theorem covered : Span 41879917800 42131576040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_348999315_2097152
