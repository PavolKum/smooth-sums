import Zone120_353193619_2097152_0_49
import Zone120_353193619_2097152_49_101
import Zone120_353193619_2097152_101_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_353193619_2097152
theorem rectangle : Rect 120 353193619 2097152 0 120 := (glue (glue Zone120_353193619_2097152_0_49.covered Zone120_353193619_2097152_49_101.covered) Zone120_353193619_2097152_101_120.covered)
theorem covered : Span 42383234280 42634892520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_353193619_2097152
