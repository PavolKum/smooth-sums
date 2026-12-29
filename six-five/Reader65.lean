import Final65

/- Explicit statements for readers. Neither predicate imports a search result. -/
set_option autoImplicit false
namespace SixFifths

def Inclusive (n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, 5*u ≤ 6*v)

def Exclusive (n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, 5*u < 6*v)

theorem inclusiveCutoff :
    ¬ Inclusive 261669009 ∧ ∀ n : Nat, 261669010 ≤ n → Inclusive n :=
  SixFifths.cutoffs.2

theorem strictCutoff :
    ¬ Exclusive 456252876 ∧ ∀ n : Nat, 456252877 ≤ n → Exclusive n :=
  SixFifths.cutoffs.1

#check inclusiveCutoff
#check strictCutoff
#print axioms inclusiveCutoff
#print axioms strictCutoff
end SixFifths
