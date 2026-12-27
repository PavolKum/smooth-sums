import Zone120_269307539_2097152_0_53
import Zone120_269307539_2097152_53_105
import Zone120_269307539_2097152_105_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_269307539_2097152
theorem rectangle : Rect 120 269307539 2097152 0 120 := (glue (glue Zone120_269307539_2097152_0_53.covered Zone120_269307539_2097152_53_105.covered) Zone120_269307539_2097152_105_120.covered)
theorem covered : Span 32316904680 32568562920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_269307539_2097152
