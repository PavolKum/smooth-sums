import StrictCases
import Six65
set_option autoImplicit false
set_option maxRecDepth 8192

namespace Oct.StrictSix
open Oct Oct.StrictCases

def Fits (n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, 5*u < 6*v)

theorem fits {m : Nat} (h : Rep 11999999 10000000 m) : Fits m := by
  obtain ⟨xs, ne, nd, s, sm, r⟩ := h
  refine ⟨xs, ne, nd, s, fun v hv => (Six65.powers v).mp (sm v hv), ?_⟩
  intro u hu v hv
  have hr := r u hu v hv
  have hp : 0 < v := by
    obtain ⟨i,j,k,hv'⟩ := (Six65.powers v).mp (sm v hv)
    rw [hv']
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  omega
theorem pow2 (l : Nat) (h : 1 ≤ l) : 2 ≤ 2^l := by
  have := Nat.pow_le_pow_right (n:=2) (by decide) h
  simpa using this

theorem inner (r : Nat) (hr : r < 8) (l : Nat) (hl : 1 ≤ l) :
    ∃ c, Win 11999999 10000000 (2^l * w r) c ∧ Win 11999999 10000000 (2^l * w (r+1)) c ∧ c%2=1 := by
  have p := pow2 l hl
  have big : ∀ v T : Nat, T ≤ 2*v → T ≤ 2^l*v := fun v T h =>
    Nat.le_trans h (Nat.mul_le_mul_right v p)
  have r9 : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 ∨ r = 6 ∨ r = 7 := by omega
  rcases r9 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one0 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one1 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one2 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one3 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one4 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one5 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one6 (2^l) (big _ _ (by decide))
  · exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one7 (2^l) (big _ _ (by decide))

theorem wrapPair (l : Nat) (hl : 1 ≤ l) :
    ∃ c, Win 11999999 10000000 (2^l * w 8) c ∧ Win 11999999 10000000 (2^(l+1) * w 0) c ∧ c%2=1 := by
  have p := pow2 l hl
  have e : 2^(l+1) * w 0 = 2^l * 13947137604 := by
    rw [Nat.pow_succ]; show 2^l*2*6973568802 = 2^l*13947137604; omega
  rw [e]
  exact Oct.Strict.sharedWin (by decide) (by decide) (by decide) one8 (2^l)
    (Nat.le_trans (by decide) (Nat.mul_le_mul_right 13947137604 p))

theorem levEq (q r : Nat) (hr : r < 9) : lev 9 w (9*q+r+9) = 2^(q+1) * w r := by
  unfold lev
  rw [show (9*q+r+9)/9 = q+1 by omega, show (9*q+r+9)%9 = r by omega]

theorem decomp (n : Nat) : ∃ q r, r < 9 ∧ n = 9*q+r := ⟨n/9, n%9, by omega, by omega⟩

/-- Core form: the bands as `Band` premises. -/
theorem tailBand (bands : ∀ a, a < 9 → Band 11999999 10000000 (w a) (x a) (y a))
    (m : Nat) (h : 163543946657 ≤ m) : Fits m := by
  apply fits
  refine octave 11999999 10000000 9 (by decide) (by decide) w x y bands ?two ?shared
    ?wide ?meet0 ?wrap m h (by omega)
  case two =>
    intro n
    obtain ⟨q, r, hr, rfl⟩ := decomp n
    rw [levEq q r hr]
    apply Oct.Strict.twoWin (T := T2) (by decide) two
    have wl : ∀ a, a < 9 → 6973568802 ≤ w a := by decide
    have p := pow2 (q+1) (by omega)
    have := Nat.mul_le_mul p (wl r hr)
    exact Nat.le_trans (by decide) this
  case shared =>
    intro n
    obtain ⟨q, r, hr, rfl⟩ := decomp n
    unfold Shared
    rw [levEq q r hr]
    by_cases e : r < 8
    · rw [show 9*q+r+1+9 = 9*q+(r+1)+9 by omega, levEq q (r+1) (by omega)]
      exact inner r e (q+1) (by omega)
    · have r9 : r = 8 := by omega
      subst r9
      rw [show 9*q+8+1+9 = 9*(q+1)+0+9 by omega, levEq (q+1) 0 (by decide)]
      exact wrapPair (q+1) (by omega)
  case wide =>
    have t : ∀ a, a < 9 → 2*11999999*w a + 10000000*x a ≤ 10000000*y a := by decide
    exact t
  case meet0 =>
    have t : ∀ a, a < 8 → x (a+1) ≤ y a := by decide
    exact fun a h => t a (by omega)
  case wrap =>
    exact ⟨cw, ⟨marked (k:=80) (by decide +kernel), by decide, by decide⟩, by decide, by decide⟩

#print axioms tailBand
end Oct.StrictSix
