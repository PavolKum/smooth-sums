import Zone120_267210387_2097152_0_69
import Zone120_267210387_2097152_69_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_267210387_2097152
theorem rectangle : Rect 120 267210387 2097152 0 120 := (glue Zone120_267210387_2097152_0_69.covered Zone120_267210387_2097152_69_120.covered)
theorem covered : Span 32065246440 32316904680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_267210387_2097152
