import Zone240_254627475_2097152_0_167
import Zone240_254627475_2097152_167_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_254627475_2097152
theorem rectangle : Rect 240 254627475 2097152 0 240 := (glue Zone240_254627475_2097152_0_167.covered Zone240_254627475_2097152_167_240.covered)
theorem covered : Span 61110594000 61613910480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_254627475_2097152
