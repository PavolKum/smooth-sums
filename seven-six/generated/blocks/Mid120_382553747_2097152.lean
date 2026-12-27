import Zone120_382553747_2097152_0_35
import Zone120_382553747_2097152_35_67
import Zone120_382553747_2097152_67_101
import Zone120_382553747_2097152_101_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_382553747_2097152
theorem rectangle : Rect 120 382553747 2097152 0 120 := (glue (glue Zone120_382553747_2097152_0_35.covered Zone120_382553747_2097152_35_67.covered) (glue Zone120_382553747_2097152_67_101.covered Zone120_382553747_2097152_101_120.covered))
theorem covered : Span 45906449640 46158107880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_382553747_2097152
