import Zone240_369970835_2097152_0_71
import Zone240_369970835_2097152_71_139
import Zone240_369970835_2097152_139_209
import Zone240_369970835_2097152_209_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_369970835_2097152
theorem rectangle : Rect 240 369970835 2097152 0 240 := (glue (glue Zone240_369970835_2097152_0_71.covered Zone240_369970835_2097152_71_139.covered) (glue Zone240_369970835_2097152_139_209.covered Zone240_369970835_2097152_209_240.covered))
theorem covered : Span 88793000400 89296316880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_369970835_2097152
