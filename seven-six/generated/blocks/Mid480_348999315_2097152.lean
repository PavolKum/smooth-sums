import Zone480_348999315_2097152_0_119
import Zone480_348999315_2097152_119_233
import Zone480_348999315_2097152_233_349
import Zone480_348999315_2097152_349_467
import Zone480_348999315_2097152_467_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_348999315_2097152
theorem rectangle : Rect 480 348999315 2097152 0 480 := (glue (glue (glue Zone480_348999315_2097152_0_119.covered Zone480_348999315_2097152_119_233.covered) (glue Zone480_348999315_2097152_233_349.covered Zone480_348999315_2097152_349_467.covered)) Zone480_348999315_2097152_467_480.covered)
theorem covered : Span 167519671200 168526304160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_348999315_2097152
