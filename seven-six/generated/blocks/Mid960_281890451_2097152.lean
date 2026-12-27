import Zone960_281890451_2097152_0_163
import Zone960_281890451_2097152_163_323
import Zone960_281890451_2097152_323_487
import Zone960_281890451_2097152_487_647
import Zone960_281890451_2097152_647_809
import Zone960_281890451_2097152_809_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_281890451_2097152
theorem rectangle : Rect 960 281890451 2097152 0 960 := (glue (glue (glue Zone960_281890451_2097152_0_163.covered Zone960_281890451_2097152_163_323.covered) (glue Zone960_281890451_2097152_323_487.covered Zone960_281890451_2097152_487_647.covered)) (glue Zone960_281890451_2097152_647_809.covered Zone960_281890451_2097152_809_960.covered))
theorem covered : Span 270614832960 272628098880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_281890451_2097152
