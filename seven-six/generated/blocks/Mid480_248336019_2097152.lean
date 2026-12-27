import Zone480_248336019_2097152_0_101
import Zone480_248336019_2097152_101_193
import Zone480_248336019_2097152_193_289
import Zone480_248336019_2097152_289_389
import Zone480_248336019_2097152_389_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_248336019_2097152
theorem rectangle : Rect 480 248336019 2097152 0 480 := (glue (glue (glue Zone480_248336019_2097152_0_101.covered Zone480_248336019_2097152_101_193.covered) (glue Zone480_248336019_2097152_193_289.covered Zone480_248336019_2097152_289_389.covered)) Zone480_248336019_2097152_389_480.covered)
theorem covered : Span 119201289120 120207922080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_248336019_2097152
