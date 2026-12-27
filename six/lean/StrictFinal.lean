import StrictSix
import Half
import StrictLists
set_option autoImplicit false
set_option maxRecDepth 8192
namespace Oct.StrictFinal
open Oct Oct.StrictCases Oct.StrictLists Oct.StrictSix

theorem winAll : ∀ a, a < 9 →
    (ws a).all (fun v => mark 80 v && decide (w a ≤ v) && decide (10000000*v ≤ 11999999*w a)) = true := by
  decide +kernel

theorem nodupAll : ∀ a, a < 9 → (ws a).Nodup := by decide +kernel
theorem midAll : ∀ a, a < 9 → (ws a).sum ≤ 2 * c a + 1 := by decide +kernel
theorem topAll : ∀ a, a < 9 → (ws a).sum - x a = y a := by decide +kernel

theorem win (a : Nat) (h : a < 9) : ∀ v ∈ ws a, Win 11999999 10000000 (w a) v := by
  intro v hv
  have t := List.all_eq_true.mp (winAll a h) v hv
  simp only [Bool.and_eq_true, decide_eq_true_eq] at t
  exact ⟨marked t.1.1, t.1.2, t.2⟩

theorem tail65half (bands : ∀ a, a < 9 → ∀ m, x a ≤ m → m ≤ c a → From (ws a) m)
    (m : Nat) (h : 163543946657 ≤ m) : Fits m := by
  refine tailBand (fun a ha => ?_) m h
  rw [← topAll a ha]
  exact half (ws a) (nodupAll a ha) (win a ha) (bands a ha) (midAll a ha)

#print axioms tail65half
end Oct.StrictFinal
