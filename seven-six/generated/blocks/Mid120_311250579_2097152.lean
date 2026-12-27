import Zone120_311250579_2097152_0_41
import Zone120_311250579_2097152_41_77
import Zone120_311250579_2097152_77_113
import Zone120_311250579_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_311250579_2097152
theorem rectangle : Rect 120 311250579 2097152 0 120 := (glue (glue Zone120_311250579_2097152_0_41.covered Zone120_311250579_2097152_41_77.covered) (glue Zone120_311250579_2097152_77_113.covered Zone120_311250579_2097152_113_120.covered))
theorem covered : Span 37350069480 37601727720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_311250579_2097152
