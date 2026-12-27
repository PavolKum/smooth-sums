import Zone120_283987603_2097152_0_71
import Zone120_283987603_2097152_71_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_283987603_2097152
theorem rectangle : Rect 120 283987603 2097152 0 120 := (glue Zone120_283987603_2097152_0_71.covered Zone120_283987603_2097152_71_120.covered)
theorem covered : Span 34078512360 34330170600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_283987603_2097152
