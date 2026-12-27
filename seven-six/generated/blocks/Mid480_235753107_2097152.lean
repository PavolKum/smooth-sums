import Zone480_235753107_2097152_0_157
import Zone480_235753107_2097152_157_311
import Zone480_235753107_2097152_311_463
import Zone480_235753107_2097152_463_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_235753107_2097152
theorem rectangle : Rect 480 235753107 2097152 0 480 := (glue (glue Zone480_235753107_2097152_0_157.covered Zone480_235753107_2097152_157_311.covered) (glue Zone480_235753107_2097152_311_463.covered Zone480_235753107_2097152_463_480.covered))
theorem covered : Span 113161491360 114168124320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_235753107_2097152
