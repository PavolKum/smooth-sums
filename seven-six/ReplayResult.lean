import SharpDone
set_option autoImplicit false

/- A reader can inspect both statements here without unfolding the internal checkers.
   A list is nonempty and contains no duplicates. Each term is a product of
   nonnegative powers of 2, 3 and 5. The ratio applies to every ordered pair. -/
namespace SmoothSums

def Fits (p q n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, q*u ≤ p*v)

def Strict (p q n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, q*u < p*v)

theorem cutoff :
    ¬ Fits 7 6 11880262287 ∧
    ∀ n : Nat, 11880262288 ≤ n → Fits 7 6 n :=
  FullSeven.result 0 (by decide)

theorem strictCutoff :
    ¬ Strict 7 6 11880262287 ∧
    ∀ n : Nat, 11880262288 ≤ n → Strict 7 6 n :=
  FullSeven.result 1 (by decide)

theorem sameTotals (p q : Nat) (hq : 0 < q) :
    (∀ n, Fits 7 6 n ↔ Fits p q n) ↔
      729*q ≤ 625*p ∧ 4096000*p < 4782969*q := by
  rw [← FullSeven.exactInterval p q hq]
  have changeDef (a b n : Nat) : Fits a b n ↔ Oct.Rep a b n :=
    Join.fits_iff_rep a b n
  simp only [changeDef]

theorem cutoffAtLower :
    ¬ Fits 729 625 11880262287 ∧
    ∀ n : Nat, 11880262288 ≤ n → Fits 729 625 n := by
  have eq := (sameTotals 729 625 (by decide)).mpr (by decide)
  exact ⟨fun h => cutoff.1 ((eq _).mpr h), fun n h => (eq n).mp (cutoff.2 n h)⟩

#print Fits
#print Strict
#check cutoff
#check strictCutoff
#check sameTotals
#check cutoffAtLower
#print axioms cutoff
#print axioms strictCutoff
#print axioms sameTotals
#print axioms cutoffAtLower
end SmoothSums
