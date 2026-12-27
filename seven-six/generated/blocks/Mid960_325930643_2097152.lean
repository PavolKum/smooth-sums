import Zone960_325930643_2097152_0_179
import Zone960_325930643_2097152_179_349
import Zone960_325930643_2097152_349_527
import Zone960_325930643_2097152_527_703
import Zone960_325930643_2097152_703_877
import Zone960_325930643_2097152_877_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_325930643_2097152
theorem rectangle : Rect 960 325930643 2097152 0 960 := (glue (glue (glue Zone960_325930643_2097152_0_179.covered Zone960_325930643_2097152_179_349.covered) (glue Zone960_325930643_2097152_349_527.covered Zone960_325930643_2097152_527_703.covered)) (glue Zone960_325930643_2097152_703_877.covered Zone960_325930643_2097152_877_960.covered))
theorem covered : Span 312893417280 314906683200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_325930643_2097152
