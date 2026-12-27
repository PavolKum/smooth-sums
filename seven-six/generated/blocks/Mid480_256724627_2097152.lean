import Zone480_256724627_2097152_0_89
import Zone480_256724627_2097152_89_179
import Zone480_256724627_2097152_179_263
import Zone480_256724627_2097152_263_349
import Zone480_256724627_2097152_349_439
import Zone480_256724627_2097152_439_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_256724627_2097152
theorem rectangle : Rect 480 256724627 2097152 0 480 := (glue (glue (glue Zone480_256724627_2097152_0_89.covered Zone480_256724627_2097152_89_179.covered) (glue Zone480_256724627_2097152_179_263.covered Zone480_256724627_2097152_263_349.covered)) (glue Zone480_256724627_2097152_349_439.covered Zone480_256724627_2097152_439_480.covered))
theorem covered : Span 123227820960 124234453920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_256724627_2097152
