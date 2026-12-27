import Zone480_273501843_2097152_0_163
import Zone480_273501843_2097152_163_323
import Zone480_273501843_2097152_323_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_273501843_2097152
theorem rectangle : Rect 480 273501843 2097152 0 480 := (glue (glue Zone480_273501843_2097152_0_163.covered Zone480_273501843_2097152_163_323.covered) Zone480_273501843_2097152_323_480.covered)
theorem covered : Span 131280884640 132287517600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_273501843_2097152
