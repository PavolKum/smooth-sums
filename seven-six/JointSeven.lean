import Join
import PartSevenP28
set_option autoImplicit false
namespace Join

/-- Only the two positive, finite premises remain. The rejection is imported. -/
theorem last7 (groups : Oct.Four.Initial) (bridge : Middle 11880262287) :
    LastMiss 7 6 11880262287 :=
  lastMiss7 Reject.Seven.lastFails groups bridge

theorem exactly7 (groups : Oct.Four.Initial) (bridge : Middle 11880262287) (n : Nat) :
    LastMiss 7 6 n ↔ n = 11880262287 :=
  lastMiss7_exactly Reject.Seven.lastFails groups bridge n

theorem bothConventions (groups : Oct.Four.Initial) (bridge : Middle 11880262287)
    (strict : Nat) (hs : strict ≤ 1) :
    ¬ Reject.Fits 7 6 strict 11880262287 ∧
      ∀ m, 11880262287 < m → Reject.Fits 7 6 strict m := by
  have eq : ∀ n, Reject.Fits 7 6 strict n ↔ Oct.Rep 7 6 n := by
    intro n
    have t : strict = 0 ∨ strict = 1 := by omega
    rcases t with h|h
    · rw [h]; exact fits_iff_rep 7 6 n
    · rw [h]; exact (strict_iff_closed n).trans (fits_iff_rep 7 6 n)
  have result := last7 groups bridge
  exact ⟨fun h => result.1 ((eq _).mp h), fun m h => (eq m).mpr (result.2 m h)⟩

#check last7
#check bothConventions
#print axioms last7
#print axioms exactly7
#print axioms bothConventions
end Join
