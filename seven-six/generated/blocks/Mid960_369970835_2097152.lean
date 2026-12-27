import Zone960_369970835_2097152_0_167
import Zone960_369970835_2097152_167_331
import Zone960_369970835_2097152_331_493
import Zone960_369970835_2097152_493_659
import Zone960_369970835_2097152_659_823
import Zone960_369970835_2097152_823_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_369970835_2097152
theorem rectangle : Rect 960 369970835 2097152 0 960 := (glue (glue (glue Zone960_369970835_2097152_0_167.covered Zone960_369970835_2097152_167_331.covered) (glue Zone960_369970835_2097152_331_493.covered Zone960_369970835_2097152_493_659.covered)) (glue Zone960_369970835_2097152_659_823.covered Zone960_369970835_2097152_823_960.covered))
theorem covered : Span 355172001600 357185267520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_369970835_2097152
