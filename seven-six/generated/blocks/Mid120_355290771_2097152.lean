import Zone120_355290771_2097152_0_79
import Zone120_355290771_2097152_79_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_355290771_2097152
theorem rectangle : Rect 120 355290771 2097152 0 120 := (glue Zone120_355290771_2097152_0_79.covered Zone120_355290771_2097152_79_120.covered)
theorem covered : Span 42634892520 42886550760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_355290771_2097152
