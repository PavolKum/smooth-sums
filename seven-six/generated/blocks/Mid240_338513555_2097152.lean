import Zone240_338513555_2097152_0_143
import Zone240_338513555_2097152_143_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_338513555_2097152
theorem rectangle : Rect 240 338513555 2097152 0 240 := (glue Zone240_338513555_2097152_0_143.covered Zone240_338513555_2097152_143_240.covered)
theorem covered : Span 81243253200 81746569680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_338513555_2097152
