import Zone120_273501843_2097152_0_39
import Zone120_273501843_2097152_39_77
import Zone120_273501843_2097152_77_113
import Zone120_273501843_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_273501843_2097152
theorem rectangle : Rect 120 273501843 2097152 0 120 := (glue (glue Zone120_273501843_2097152_0_39.covered Zone120_273501843_2097152_39_77.covered) (glue Zone120_273501843_2097152_77_113.covered Zone120_273501843_2097152_113_120.covered))
theorem covered : Span 32820221160 33071879400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_273501843_2097152
