import Six65
import Half
import Lists65
/-! The 6/5 tail with exactly the engine-checked premises.

`tail65half`: if, for each of the ten CERT v2 anchors a, every integer m with x a ≤ m ≤ ⌊Σ_a / 2⌋ is a sum of
distinct entries of the explicit list `ws a` (all 5-smooth numbers in [w a, 6 w a / 5]), then every integer
m ≥ 100,723,623,954 is a sum of distinct 5-smooth numbers whose largest is at most 6/5 of the smallest.

Proved here (kernel `decide`): each list is duplicate-free and lies in its window, Σ ≤ 2c + 1, Σ - x = y.
Not proved here: the ten premises themselves (that is the certificate content). -/
set_option autoImplicit false
set_option maxRecDepth 8192
namespace Oct.Final65
open Oct Oct.C65 Oct.L65 Oct.Six65

theorem winAll : ∀ a, a < 10 →
    (ws a).all (fun v => mark 80 v && decide (w a ≤ v) && decide (5*v ≤ 6*w a)) = true := by
  decide +kernel

theorem nodupAll : ∀ a, a < 10 → (ws a).Nodup := by decide +kernel
theorem midAll : ∀ a, a < 10 → (ws a).sum ≤ 2 * c a + 1 := by decide +kernel
theorem topAll : ∀ a, a < 10 → (ws a).sum - x a = y a := by decide +kernel

theorem win (a : Nat) (h : a < 10) : ∀ v ∈ ws a, Win 6 5 (w a) v := by
  intro v hv
  have t := List.all_eq_true.mp (winAll a h) v hv
  simp only [Bool.and_eq_true, decide_eq_true_eq] at t
  exact ⟨marked t.1.1, t.1.2, t.2⟩

theorem tail65half (bands : ∀ a, a < 10 → ∀ m, x a ≤ m → m ≤ c a → From (ws a) m)
    (m : Nat) (h : 100723623954 ≤ m) : Fits m := by
  refine tailBand (fun a ha => ?_) m h
  rw [← topAll a ha]
  exact half (ws a) (nodupAll a ha) (win a ha) (bands a ha) (midAll a ha)

#print axioms tail65half
end Oct.Final65
