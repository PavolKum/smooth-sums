import InitialDone
import RatioRange
set_option autoImplicit false
namespace FullSeven
open Oct

theorem tighter (n : Nat) : Rep 7 6 n ↔ Rep 729 625 n :=
  Plateau.equalSets Ribbon.initial n

theorem bestTightening (p q : Nat) (hq : 0 < q) (tight : 6*p ≤ 7*q) :
    (∀ n, Rep 7 6 n ↔ Rep p q n) ↔ 729*q ≤ 625*p := by
  constructor
  · exact Plateau.minimal p q hq
  intro l n
  constructor
  · intro hm
    exact Plateau.relax (by decide : 0 < 625)
      (by rw [Nat.mul_comm q 729, Nat.mul_comm p 625]; exact l) ((tighter n).mp hm)
  · intro hm
    exact Plateau.relax hq tight hm

theorem loss (p q : Nat) (hq : 0 < q) (small : 625*p < 729*q) :
    Rep 7 6 1354 ∧ ¬Rep p q 1354 :=
  ⟨(tighter 1354).mpr Plateau.witness, Plateau.forced hq small⟩

#check tighter
#check bestTightening
#check loss
#print axioms tighter
#print axioms bestTightening
#print axioms loss
end FullSeven
