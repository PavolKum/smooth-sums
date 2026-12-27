import Zone480_323833491_2097152_0_113
import Zone480_323833491_2097152_113_227
import Zone480_323833491_2097152_227_337
import Zone480_323833491_2097152_337_443
import Zone480_323833491_2097152_443_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_323833491_2097152
theorem rectangle : Rect 480 323833491 2097152 0 480 := (glue (glue (glue Zone480_323833491_2097152_0_113.covered Zone480_323833491_2097152_113_227.covered) (glue Zone480_323833491_2097152_227_337.covered Zone480_323833491_2097152_337_443.covered)) Zone480_323833491_2097152_443_480.covered)
theorem covered : Span 155440075680 156446708640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_323833491_2097152
