import Zone480_208490131_2097152_0_103
import Zone480_208490131_2097152_103_203
import Zone480_208490131_2097152_203_307
import Zone480_208490131_2097152_307_407
import Zone480_208490131_2097152_407_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_208490131_2097152
theorem rectangle : Rect 480 208490131 2097152 0 480 := (glue (glue (glue Zone480_208490131_2097152_0_103.covered Zone480_208490131_2097152_103_203.covered) (glue Zone480_208490131_2097152_203_307.covered Zone480_208490131_2097152_307_407.covered)) Zone480_208490131_2097152_407_480.covered)
theorem covered : Span 100075262880 101081895840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_208490131_2097152
