import Zone240_351096467_2097152_0_121
import Zone240_351096467_2097152_121_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_351096467_2097152
theorem rectangle : Rect 240 351096467 2097152 0 240 := (glue Zone240_351096467_2097152_0_121.covered Zone240_351096467_2097152_121_240.covered)
theorem covered : Span 84263152080 84766468560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_351096467_2097152
