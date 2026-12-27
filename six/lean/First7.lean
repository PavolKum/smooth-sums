import Break7
import First7Sum
/- The exact critical spread for the single target 11880262287.
   No finite interval or computational coverage is assumed here. -/
set_option autoImplicit false
namespace First7
open Reject

theorem pos {v : Nat} (h : ∃ i j k : Nat, v = 2^i * 3^j * 5^k) : 0 < v := by
  obtain ⟨i,j,k,rfl⟩ := h
  exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))

theorem closedRule (p q : Nat) (_hq : 0 < q) :
    Fits p q 0 11880262287 ↔ 2560*q ≤ 2187*p := by
  constructor
  · intro h
    by_cases ok : 2560*q ≤ 2187*p
    · exact ok
    exfalso
    apply Break7.lastFails
    obtain ⟨xs,ne,d,s,sm,ratio⟩ := h
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have t : q*(2187*u) < q*(2560*v) := by
      calc
        _ = 2187*(q*u) := by ac_rfl
        _ ≤ 2187*(p*v) := Nat.mul_le_mul_left 2187 (ratio u hu v hv)
        _ = 2187*p*v := by ac_rfl
        _ < 2560*q*v := Nat.mul_lt_mul_of_pos_right (by omega) (pos (sm v hv))
        _ = _ := by ac_rfl
    have := Nat.lt_of_mul_lt_mul_left t
    omega
  · intro h
    obtain ⟨xs,ne,d,s,sm,ratio⟩ := First7Sum.atLimit
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    rw [Nat.add_zero]
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2187 by decide)
    calc
      _ = q*(2187*u) := by ac_rfl
      _ ≤ q*(2560*v) := Nat.mul_le_mul_left q (ratio u hu v hv)
      _ = 2560*q*v := by ac_rfl
      _ ≤ 2187*p*v := Nat.mul_le_mul_right v h
      _ = _ := by ac_rfl

theorem openRule (p q : Nat) (_hq : 0 < q) :
    Fits p q 1 11880262287 ↔ 2560*q < 2187*p := by
  constructor
  · intro h
    by_cases ok : 2560*q < 2187*p
    · exact ok
    exfalso
    apply Break7.lastFails
    obtain ⟨xs,ne,d,s,sm,ratio⟩ := h
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have t : q*(2187*u) < q*(2560*v) := by
      calc
        _ = 2187*(q*u) := by ac_rfl
        _ < 2187*(p*v) := Nat.mul_lt_mul_of_pos_left (ratio u hu v hv) (by decide)
        _ = 2187*p*v := by ac_rfl
        _ ≤ 2560*q*v := Nat.mul_le_mul_right v (by omega)
        _ = _ := by ac_rfl
    have := Nat.lt_of_mul_lt_mul_left t
    omega
  · intro h
    obtain ⟨xs,ne,d,s,sm,ratio⟩ := First7Sum.atLimit
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have t : 2187*(q*u) < 2187*(p*v) := by
      calc
        _ = q*(2187*u) := by ac_rfl
        _ ≤ q*(2560*v) := Nat.mul_le_mul_left q (ratio u hu v hv)
        _ = 2560*q*v := by ac_rfl
        _ < 2187*p*v := Nat.mul_lt_mul_of_pos_right h (pos (sm v hv))
        _ = _ := by ac_rfl
    have := Nat.lt_of_mul_lt_mul_left t
    omega

#check closedRule
#check openRule
#print axioms closedRule
#print axioms openRule
end First7
