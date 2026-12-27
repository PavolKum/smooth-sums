import Zone120_369970835_2097152_0_95
import Zone120_369970835_2097152_95_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_369970835_2097152
theorem rectangle : Rect 120 369970835 2097152 0 120 := (glue Zone120_369970835_2097152_0_95.covered Zone120_369970835_2097152_95_120.covered)
theorem covered : Span 44396500200 44648158440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_369970835_2097152
