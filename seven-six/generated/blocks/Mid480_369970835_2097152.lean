import Zone480_369970835_2097152_0_127
import Zone480_369970835_2097152_127_251
import Zone480_369970835_2097152_251_373
import Zone480_369970835_2097152_373_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_369970835_2097152
theorem rectangle : Rect 480 369970835 2097152 0 480 := (glue (glue Zone480_369970835_2097152_0_127.covered Zone480_369970835_2097152_127_251.covered) (glue Zone480_369970835_2097152_251_373.covered Zone480_369970835_2097152_373_480.covered))
theorem covered : Span 177586000800 178592633760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_369970835_2097152
