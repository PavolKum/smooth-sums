import Zone480_344805011_2097152_0_151
import Zone480_344805011_2097152_151_301
import Zone480_344805011_2097152_301_451
import Zone480_344805011_2097152_451_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_344805011_2097152
theorem rectangle : Rect 480 344805011 2097152 0 480 := (glue (glue Zone480_344805011_2097152_0_151.covered Zone480_344805011_2097152_151_301.covered) (glue Zone480_344805011_2097152_301_451.covered Zone480_344805011_2097152_451_480.covered))
theorem covered : Span 165506405280 166513038240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_344805011_2097152
