import Zone240_353193619_2097152_0_161
import Zone240_353193619_2097152_161_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_353193619_2097152
theorem rectangle : Rect 240 353193619 2097152 0 240 := (glue Zone240_353193619_2097152_0_161.covered Zone240_353193619_2097152_161_240.covered)
theorem covered : Span 84766468560 85269785040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_353193619_2097152
