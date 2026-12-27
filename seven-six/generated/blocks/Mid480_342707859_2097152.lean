import Zone480_342707859_2097152_0_143
import Zone480_342707859_2097152_143_287
import Zone480_342707859_2097152_287_431
import Zone480_342707859_2097152_431_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_342707859_2097152
theorem rectangle : Rect 480 342707859 2097152 0 480 := (glue (glue Zone480_342707859_2097152_0_143.covered Zone480_342707859_2097152_143_287.covered) (glue Zone480_342707859_2097152_287_431.covered Zone480_342707859_2097152_431_480.covered))
theorem covered : Span 164499772320 165506405280 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_342707859_2097152
