import Zone120_332222099_2097152_0_89
import Zone120_332222099_2097152_89_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_332222099_2097152
theorem rectangle : Rect 120 332222099 2097152 0 120 := (glue Zone120_332222099_2097152_0_89.covered Zone120_332222099_2097152_89_120.covered)
theorem covered : Span 39866651880 40118310120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_332222099_2097152
