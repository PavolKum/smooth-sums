import Zone240_393039507_2097152_0_163
import Zone240_393039507_2097152_163_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_393039507_2097152
theorem rectangle : Rect 240 393039507 2097152 0 240 := (glue Zone240_393039507_2097152_0_163.covered Zone240_393039507_2097152_163_240.covered)
theorem covered : Span 94329481680 94832798160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_393039507_2097152
