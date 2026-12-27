import Zone960_340610707_2097152_0_180
import Zone960_340610707_2097152_180_360
import Zone960_340610707_2097152_360_540
import Zone960_340610707_2097152_540_720
import Zone960_340610707_2097152_720_900
import Zone960_340610707_2097152_900_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_340610707_2097152
theorem rectangle : Rect 960 340610707 2097152 0 960 := (glue (glue (glue Zone960_340610707_2097152_0_180.covered Zone960_340610707_2097152_180_360.covered) (glue Zone960_340610707_2097152_360_540.covered Zone960_340610707_2097152_540_720.covered)) (glue Zone960_340610707_2097152_720_900.covered Zone960_340610707_2097152_900_960.covered))
theorem covered : Span 326986278720 328999544640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_340610707_2097152
