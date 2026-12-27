import Zone480_200101523_2097152_0_119
import Zone480_200101523_2097152_119_229
import Zone480_200101523_2097152_229_347
import Zone480_200101523_2097152_347_461
import Zone480_200101523_2097152_461_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_200101523_2097152
theorem rectangle : Rect 480 200101523 2097152 0 480 := (glue (glue (glue Zone480_200101523_2097152_0_119.covered Zone480_200101523_2097152_119_229.covered) (glue Zone480_200101523_2097152_229_347.covered Zone480_200101523_2097152_347_461.covered)) Zone480_200101523_2097152_461_480.covered)
theorem covered : Span 96048731040 97055364000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_200101523_2097152
