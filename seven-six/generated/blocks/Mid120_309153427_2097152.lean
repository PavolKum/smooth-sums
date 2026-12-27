import Zone120_309153427_2097152_0_47
import Zone120_309153427_2097152_47_89
import Zone120_309153427_2097152_89_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_309153427_2097152
theorem rectangle : Rect 120 309153427 2097152 0 120 := (glue (glue Zone120_309153427_2097152_0_47.covered Zone120_309153427_2097152_47_89.covered) Zone120_309153427_2097152_89_120.covered)
theorem covered : Span 37098411240 37350069480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_309153427_2097152
