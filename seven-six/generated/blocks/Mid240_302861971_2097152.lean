import Zone240_302861971_2097152_0_97
import Zone240_302861971_2097152_97_191
import Zone240_302861971_2097152_191_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_302861971_2097152
theorem rectangle : Rect 240 302861971 2097152 0 240 := (glue (glue Zone240_302861971_2097152_0_97.covered Zone240_302861971_2097152_97_191.covered) Zone240_302861971_2097152_191_240.covered)
theorem covered : Span 72686873040 73190189520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_302861971_2097152
