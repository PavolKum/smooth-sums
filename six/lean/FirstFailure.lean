import Join
import Descend
set_option autoImplicit false
namespace Join

def Needed (n m : Nat) : Prop :=
  (m ≤ 2*n ∨ m%2 ≠ 0) ∧ (m ≤ 3*n ∨ m%3 ≠ 0) ∧ (m ≤ 5*n ∨ m%5 ≠ 0)

def ByClass (n m : Nat) : Prop :=
  m ≤ 2*n ∨
  (2*n < m ∧ m ≤ 3*n ∧ m%2 ≠ 0) ∨
  (3*n < m ∧ m ≤ 5*n ∧ m%2 ≠ 0 ∧ m%3 ≠ 0) ∨
  (5*n < m ∧ m%2 ≠ 0 ∧ m%3 ≠ 0 ∧ m%5 ≠ 0)

theorem partition (n m : Nat) : Needed n m ↔ ByClass n m := by
  unfold Needed ByClass
  omega

theorem reduction {n : Nat}
    (h : ∀ m, n < m → m < 365897128500 → ByClass n m → Oct.Rep 7 6 m) : Middle n := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro lo hi
    by_cases two : 2*n < m ∧ m%2=0
    · have a := (fits_iff_rep _ _ _).mpr (ih (m/2) (by omega) (by omega) (by omega))
      have t := Descent.multiply 1 0 0 a
      rw [show Descent.scale 1 0 0=2 by decide,show 2*(m/2)=m by omega] at t
      exact (fits_iff_rep _ _ _).mp t
    by_cases three : 3*n < m ∧ m%3=0
    · have a := (fits_iff_rep _ _ _).mpr (ih (m/3) (by omega) (by omega) (by omega))
      have t := Descent.multiply 0 1 0 a
      rw [show Descent.scale 0 1 0=3 by decide,show 3*(m/3)=m by omega] at t
      exact (fits_iff_rep _ _ _).mp t
    by_cases five : 5*n < m ∧ m%5=0
    · have a := (fits_iff_rep _ _ _).mpr (ih (m/5) (by omega) (by omega) (by omega))
      have t := Descent.multiply 0 0 1 a
      rw [show Descent.scale 0 0 1=5 by decide,show 5*(m/5)=m by omega] at t
      exact (fits_iff_rep _ _ _).mp t
    apply h m lo hi ((partition n m).mp ?_)
    unfold Needed
    omega

-- A multiple of a missed number can still be an essential check.
example : ByClass 11880262287 23760524574 := by unfold ByClass; omega
example : ¬ ByClass 11880262287 23760524576 := by unfold ByClass; omega
#check reduction
#print axioms reduction
end Join
