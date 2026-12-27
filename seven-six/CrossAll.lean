import Cross0
import Cross1
import Cross2
import Cross3
import Cross4
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.CrossAll
theorem covered : Span 11880262260 365897129280 :=
  (merge (by decide) (merge (by decide) (merge (by decide) Cross0.covered Cross1.covered) (merge (by decide) Cross2.covered Cross3.covered)) Cross4.covered)
#check covered
#print axioms covered
end Oct.Bridge.CrossAll
