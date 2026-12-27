import Zone240_346902163_2097152_0_127
import Zone240_346902163_2097152_127_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_346902163_2097152
theorem rectangle : Rect 240 346902163 2097152 0 240 := (glue Zone240_346902163_2097152_0_127.covered Zone240_346902163_2097152_127_240.covered)
theorem covered : Span 83256519120 83759835600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_346902163_2097152
