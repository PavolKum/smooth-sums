import Zone480_346902163_2097152_0_151
import Zone480_346902163_2097152_151_299
import Zone480_346902163_2097152_299_443
import Zone480_346902163_2097152_443_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_346902163_2097152
theorem rectangle : Rect 480 346902163 2097152 0 480 := (glue (glue Zone480_346902163_2097152_0_151.covered Zone480_346902163_2097152_151_299.covered) (glue Zone480_346902163_2097152_299_443.covered Zone480_346902163_2097152_443_480.covered))
theorem covered : Span 166513038240 167519671200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_346902163_2097152
