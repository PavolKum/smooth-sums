import InitialDone
import MiddleDone
import JointSeven
set_option autoImplicit false

namespace FullSeven
theorem result (strict : Nat) (hs : strict ≤ 1) :
    ¬ Reject.Fits 7 6 strict 11880262287 ∧
    ∀ m, 11880262287 < m → Reject.Fits 7 6 strict m :=
  Join.bothConventions Oct.Ribbon.initial Oct.Bridge.middle strict hs

theorem maximum : Join.LastMiss 7 6 11880262287 :=
  Join.last7 Oct.Ribbon.initial Oct.Bridge.middle

theorem unique (n : Nat) : Join.LastMiss 7 6 n ↔ n = 11880262287 :=
  Join.exactly7 Oct.Ribbon.initial Oct.Bridge.middle n

#check result
#check maximum
#check unique
#print axioms result
#print axioms maximum
#print axioms unique
end FullSeven
