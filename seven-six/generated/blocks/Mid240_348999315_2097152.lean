import Zone240_348999315_2097152_0_121
import Zone240_348999315_2097152_121_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_348999315_2097152
theorem rectangle : Rect 240 348999315 2097152 0 240 := (glue Zone240_348999315_2097152_0_121.covered Zone240_348999315_2097152_121_240.covered)
theorem covered : Span 83759835600 84263152080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_348999315_2097152
