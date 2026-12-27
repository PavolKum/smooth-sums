import Zone120_250433171_2097152_0_47
import Zone120_250433171_2097152_47_93
import Zone120_250433171_2097152_93_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_250433171_2097152
theorem rectangle : Rect 120 250433171 2097152 0 120 := (glue (glue Zone120_250433171_2097152_0_47.covered Zone120_250433171_2097152_47_93.covered) Zone120_250433171_2097152_93_120.covered)
theorem covered : Span 30051980520 30303638760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_250433171_2097152
