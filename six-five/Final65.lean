import Gaps65
import Cover65_0
import Cover65_1
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace SixFifths
open Oct.Six

theorem strictGapProved : StrictGap := toStrict Cover65_1.covered

theorem closedGapProved : ClosedGap := toClosed Cover65_0.covered

theorem cutoffs :
    (¬ Reject.Fits 6 5 1 456252876 ∧ ∀ n : Nat, 456252876 < n → Reject.Fits 6 5 1 n) ∧
    (¬ Reject.Fits 6 5 0 261669009 ∧ ∀ n : Nat, 261669009 < n → Reject.Fits 6 5 0 n) :=
  reduce strictGapProved closedGapProved

#check cutoffs
#print axioms strictGapProved
#print axioms closedGapProved
#print axioms cutoffs
end SixFifths
