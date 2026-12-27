import Zone240_290279059_2097152_0_49
import Zone240_290279059_2097152_49_101
import Zone240_290279059_2097152_101_149
import Zone240_290279059_2097152_149_197
import Zone240_290279059_2097152_197_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_290279059_2097152
theorem rectangle : Rect 240 290279059 2097152 0 240 := (glue (glue (glue Zone240_290279059_2097152_0_49.covered Zone240_290279059_2097152_49_101.covered) (glue Zone240_290279059_2097152_101_149.covered Zone240_290279059_2097152_149_197.covered)) Zone240_290279059_2097152_197_240.covered)
theorem covered : Span 69666974160 70170290640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_290279059_2097152
