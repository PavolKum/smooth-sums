import Full54
import Count54P3
set_option autoImplicit false
/-! The count. Joined by the proof lead, 26 December 2026. -/
namespace E54
open E54.Lower54 (E)
open E54.Count

/-- Positions that hold no set bit can be dropped from the end of a count. Stated for variables only: with
    numerals the kernel would try to evaluate a count of millions of steps while comparing two sums. -/
theorem cntTrim {f : Nat → Bool} {a b t : Nat} (h : cnt f (a + b) = t)
    (z : ∀ i, i < b → f (a + i) = false) : cnt f a = t := by
  rw [cntExt, cntZero z, Nat.add_zero] at h
  exact h

/-- the last block again, with its end written as 4820632 + 4456 -/
theorem tEnd : cnt (fun n => E.testBit n) (4820632 + 4456) = 72206 :=
  stepCnt' t587 b588 (by decide) (by decide)

/-- The list of exceptions has exactly 72206 entries. -/
theorem exceptions_length : exceptions.length = 72206 :=
  (lenFilter (fun n => E.testBit n) 4820632).trans
    (cntTrim tEnd (fun i _ => E_above (4820632 + i) (Nat.le_add_right 4820632 i)))

/-- **The 25 December statement in full.** The exceptions form a duplicate-free list of exactly 72206
    positive integers, the largest is 4820631, and a positive integer is on the list exactly when it is not a sum
    of distinct 5-smooth numbers with largest term at most 5/4 of the smallest. -/
theorem count :
    exceptions.Nodup ∧ exceptions.length = 72206 ∧ (∀ n : Nat, 0 < n → (n ∈ exceptions ↔ ¬ Fits n)) ∧
    4820631 ∈ exceptions ∧ ∀ n ∈ exceptions, n ≤ 4820631 := by
  refine ⟨exceptions_spec.1, exceptions_length, exceptions_spec.2, ?_, ?_⟩
  · exact (mem_exceptions 4820631).mpr Lower54.E_top
  · intro n hn
    apply Nat.le_of_not_lt
    intro big
    have h := (mem_exceptions n).mp hn
    rw [E_above n big] at h
    exact Bool.noConfusion h

#check @count
#print axioms exceptions_length
#print axioms count
end E54
