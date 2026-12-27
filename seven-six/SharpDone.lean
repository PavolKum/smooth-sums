import LastDone
import SharpLower
set_option autoImplicit false
namespace FullSeven
open Oct

theorem exactInterval (p q : Nat) (hq : 0 < q) :
    (∀ n, Rep 7 6 n ↔ Rep p q n) ↔ 729*q ≤ 625*p ∧ 4096000*p < 4782969*q :=
  Plateau.exactInterval Ribbon.initial Bridge.middle p q hq

theorem lastAtLower : Join.LastMiss 729 625 11880262287 := by
  exact ⟨fun h => maximum.1 ((tighter _).mpr h), fun m h => (tighter _).mp (maximum.2 m h)⟩

#check exactInterval
#check lastAtLower
#print axioms exactInterval
#print axioms lastAtLower
end FullSeven
