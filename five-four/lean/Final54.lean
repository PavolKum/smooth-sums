import Count54
set_option autoImplicit false
/-! Exact positive exception set, count and maximum for the inclusive ratio 5/4. -/
namespace E54
open E54.Lower54 (E)

/-- Every listed exception is positive (bit 0 of `E` is clear). -/
theorem exceptions_pos (n : Nat) (h : n ∈ exceptions) : 0 < n := by
  apply Nat.pos_of_ne_zero
  intro z
  have t := (mem_exceptions n).mp h
  rw [z, Lower54.E_zero] at t
  exact Bool.noConfusion t

/-- The non-representable positive integers are exactly the members of a duplicate-free list of 72,206 numbers
    whose largest is 4,820,631. -/
theorem final :
    exceptions.Nodup ∧ exceptions.length = 72206 ∧
    (∀ n : Nat, n ∈ exceptions ↔ (0 < n ∧ ¬ Fits n)) ∧
    4820631 ∈ exceptions ∧ ∀ n ∈ exceptions, n ≤ 4820631 := by
  obtain ⟨nd, len, spec, top, le⟩ := count
  refine ⟨nd, len, ?_, top, le⟩
  intro n
  constructor
  · intro h
    exact ⟨exceptions_pos n h, (spec n (exceptions_pos n h)).mp h⟩
  · rintro ⟨pos, nf⟩
    exact (spec n pos).mpr nf

#check @final
#print axioms final
end E54
