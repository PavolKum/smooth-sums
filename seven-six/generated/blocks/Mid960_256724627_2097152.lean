import Zone960_256724627_2097152_0_179
import Zone960_256724627_2097152_179_359
import Zone960_256724627_2097152_359_539
import Zone960_256724627_2097152_539_713
import Zone960_256724627_2097152_713_893
import Zone960_256724627_2097152_893_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_256724627_2097152
theorem rectangle : Rect 960 256724627 2097152 0 960 := (glue (glue (glue Zone960_256724627_2097152_0_179.covered Zone960_256724627_2097152_179_359.covered) (glue Zone960_256724627_2097152_359_539.covered Zone960_256724627_2097152_539_713.covered)) (glue Zone960_256724627_2097152_713_893.covered Zone960_256724627_2097152_893_960.covered))
theorem covered : Span 246455641920 248468907840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_256724627_2097152
