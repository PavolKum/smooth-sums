import RatioLeft
import PartRightRejP7
set_option autoImplicit false
namespace Plateau
open Oct

theorem relax {p q a b n : Nat} (hq : 0 < q) (h : b*p ≤ a*q) (r : Rep p q n) :
    Rep a b n := by
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := r
  refine ⟨xs,ne,d,s,sm,?_⟩
  intro u hu v hv
  apply Nat.le_of_mul_le_mul_left _ hq
  calc
    _ = b*(q*u) := by ac_rfl
    _ ≤ b*(p*v) := Nat.mul_le_mul_left b (ratio u hu v hv)
    _ = b*p*v := by ac_rfl
    _ ≤ a*q*v := Nat.mul_le_mul_right v h
    _ = _ := by ac_rfl

theorem rightWitness : Rep 4782969 4096000 8878969 := by
  apply (Join.fits_iff_rep _ _ _).mp
  refine ⟨[4096000,4782969], by decide, by decide, by decide, ?_, by decide +kernel⟩
  intro n hn
  simp at hn
  rcases hn with rfl|rfl
  · exact ⟨15,0,3,by decide⟩
  · exact ⟨0,14,0,by decide⟩

theorem noLarger {p q : Nat} (same : ∀ n, Rep 7 6 n ↔ Rep p q n) :
    4096000*p < 4782969*q := by
  apply Nat.lt_of_not_ge
  intro h
  have hl : q*4782969 ≤ p*4096000 := by
    rw [Nat.mul_comm q 4782969, Nat.mul_comm p 4096000]
    exact h
  have hit : Rep p q 8878969 := relax (by decide) hl rightWitness
  exact Reject.RightRej.lastFails ((Join.fits_iff_rep 7 6 8878969).mpr ((same _).mpr hit))

/-- Every closed rational spread with exactly the same representable set as 7/6. -/
theorem exactInterval (init : Four.Initial) (cover : Join.Middle 11880262287)
    (p q : Nat) (hq : 0 < q) :
    (∀ n, Rep 7 6 n ↔ Rep p q n) ↔ (729*q ≤ 625*p ∧ 4096000*p < 4782969*q) := by
  constructor
  · intro same
    exact ⟨minimal p q hq same, noLarger same⟩
  rintro ⟨l,r⟩ n
  constructor
  · intro h
    have t : q*729 ≤ p*625 := by rw [Nat.mul_comm q 729, Nat.mul_comm p 625]; exact l
    exact relax (by decide) t ((equalSets init n).mp h)
  intro h
  by_cases large : 365897128500 ≤ n
  · exact Four.tail init n large
  by_cases later : 11880262287 < n
  · exact cover n later (by omega)
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := h
  refine ⟨xs,ne,d,s,sm,?_⟩
  intro u hu v hv
  have lu := member_le_sum hu
  have lv := member_le_sum hv
  have vp : 0 < v := by
    obtain ⟨i,j,k,hv'⟩ := (Join.smooth_iff v).mp (sm v hv)
    rw [hv']
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  have bound : q*(4096000*u) < q*(4782969*v) := by
    calc
      _ = 4096000*(q*u) := by ac_rfl
      _ ≤ 4096000*(p*v) := Nat.mul_le_mul_left 4096000 (ratio u hu v hv)
      _ = 4096000*p*v := by ac_rfl
      _ < 4782969*q*v := Nat.mul_lt_mul_of_pos_right r vp
      _ = _ := by ac_rfl
  exact (gap (sm u hu) (sm v hv) (by omega) (by omega)).2 (by omega) (by omega)
    (Nat.lt_of_mul_lt_mul_left bound)

#check exactInterval
#print axioms exactInterval
#print axioms noLarger
end Plateau
