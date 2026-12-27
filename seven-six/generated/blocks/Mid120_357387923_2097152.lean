import Zone120_357387923_2097152_0_101
import Zone120_357387923_2097152_101_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_357387923_2097152
theorem rectangle : Rect 120 357387923 2097152 0 120 := (glue Zone120_357387923_2097152_0_101.covered Zone120_357387923_2097152_101_120.covered)
theorem covered : Span 42886550760 43138209000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_357387923_2097152
