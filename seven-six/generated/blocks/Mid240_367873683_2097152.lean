import Zone240_367873683_2097152_0_131
import Zone240_367873683_2097152_131_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_367873683_2097152
theorem rectangle : Rect 240 367873683 2097152 0 240 := (glue Zone240_367873683_2097152_0_131.covered Zone240_367873683_2097152_131_240.covered)
theorem covered : Span 88289683920 88793000400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_367873683_2097152
