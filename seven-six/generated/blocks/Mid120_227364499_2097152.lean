import Zone120_227364499_2097152_0_75
import Zone120_227364499_2097152_75_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_227364499_2097152
theorem rectangle : Rect 120 227364499 2097152 0 120 := (glue Zone120_227364499_2097152_0_75.covered Zone120_227364499_2097152_75_120.covered)
theorem covered : Span 27283739880 27535398120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_227364499_2097152
