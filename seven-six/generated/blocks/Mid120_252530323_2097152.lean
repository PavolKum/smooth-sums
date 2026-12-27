import Zone120_252530323_2097152_0_73
import Zone120_252530323_2097152_73_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_252530323_2097152
theorem rectangle : Rect 120 252530323 2097152 0 120 := (glue Zone120_252530323_2097152_0_73.covered Zone120_252530323_2097152_73_120.covered)
theorem covered : Span 30303638760 30555297000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_252530323_2097152
