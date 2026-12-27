import Zone240_300764819_2097152_0_101
import Zone240_300764819_2097152_101_197
import Zone240_300764819_2097152_197_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_300764819_2097152
theorem rectangle : Rect 240 300764819 2097152 0 240 := (glue (glue Zone240_300764819_2097152_0_101.covered Zone240_300764819_2097152_101_197.covered) Zone240_300764819_2097152_197_240.covered)
theorem covered : Span 72183556560 72686873040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_300764819_2097152
