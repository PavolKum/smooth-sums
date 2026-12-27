import Zone120_359485075_2097152_0_119
import Zone120_359485075_2097152_119_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_359485075_2097152
theorem rectangle : Rect 120 359485075 2097152 0 120 := (glue Zone120_359485075_2097152_0_119.covered Zone120_359485075_2097152_119_120.covered)
theorem covered : Span 43138209000 43389867240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_359485075_2097152
