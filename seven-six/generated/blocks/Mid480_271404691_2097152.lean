import Zone480_271404691_2097152_0_97
import Zone480_271404691_2097152_97_187
import Zone480_271404691_2097152_187_281
import Zone480_271404691_2097152_281_373
import Zone480_271404691_2097152_373_463
import Zone480_271404691_2097152_463_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_271404691_2097152
theorem rectangle : Rect 480 271404691 2097152 0 480 := (glue (glue (glue Zone480_271404691_2097152_0_97.covered Zone480_271404691_2097152_97_187.covered) (glue Zone480_271404691_2097152_187_281.covered Zone480_271404691_2097152_281_373.covered)) (glue Zone480_271404691_2097152_373_463.covered Zone480_271404691_2097152_463_480.covered))
theorem covered : Span 130274251680 131280884640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_271404691_2097152
