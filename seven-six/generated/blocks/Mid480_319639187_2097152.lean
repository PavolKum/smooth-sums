import Zone480_319639187_2097152_0_107
import Zone480_319639187_2097152_107_217
import Zone480_319639187_2097152_217_319
import Zone480_319639187_2097152_319_427
import Zone480_319639187_2097152_427_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_319639187_2097152
theorem rectangle : Rect 480 319639187 2097152 0 480 := (glue (glue (glue Zone480_319639187_2097152_0_107.covered Zone480_319639187_2097152_107_217.covered) (glue Zone480_319639187_2097152_217_319.covered Zone480_319639187_2097152_319_427.covered)) Zone480_319639187_2097152_427_480.covered)
theorem covered : Span 153426809760 154433442720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_319639187_2097152
