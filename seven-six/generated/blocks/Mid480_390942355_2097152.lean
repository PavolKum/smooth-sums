import Zone480_390942355_2097152_0_173
import Zone480_390942355_2097152_173_349
import Zone480_390942355_2097152_349_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_390942355_2097152
theorem rectangle : Rect 480 390942355 2097152 0 480 := (glue (glue Zone480_390942355_2097152_0_173.covered Zone480_390942355_2097152_173_349.covered) Zone480_390942355_2097152_349_480.covered)
theorem covered : Span 187652330400 188658963360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_390942355_2097152
