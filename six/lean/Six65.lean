import Cases65
/-! The 6/5 tail from CERT_octave_6_5_v2: if the ten certificate bands hold, every integer ≥ 100,723,623,954
is a sum of distinct 5-smooth numbers whose largest is at most 6/5 of the smallest.
The ten bands are the only premises; supply facts and level-0 checks are proved here. -/
set_option autoImplicit false
set_option maxRecDepth 8192
namespace Oct.Six65
open Oct Oct.C65

/-- The 6/5 problem in direct form (closed ratio, one term allowed). -/
def Fits (n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, 5*u ≤ 6*v)

/-- A certificate band in plain words: every integer of [x, y] is a sum of distinct 5-smooth numbers,
    all in the one window [L, 6L/5]. -/
def PlainBand (L x y : Nat) : Prop :=
  ∀ m : Nat, x ≤ m → m ≤ y → ∃ xs : List Nat, xs.Nodup ∧ xs.sum = m ∧
    ∀ a ∈ xs, (∃ i j k : Nat, a = 2^i * 3^j * 5^k) ∧ L ≤ a ∧ 5*a ≤ 6*L

theorem powers (n : Nat) : Smooth n ↔ ∃ i j k : Nat, n = 2^i * 3^j * 5^k := by
  constructor
  · intro hn
    induction hn with
    | one => exact ⟨0,0,0,rfl⟩
    | two _ ih =>
      obtain ⟨i,j,k,rfl⟩ := ih
      exact ⟨i+1,j,k,by rw [Nat.pow_succ,Nat.mul_two,Nat.add_mul,Nat.add_mul]⟩
    | three _ ih =>
      obtain ⟨i,j,k,rfl⟩ := ih
      refine ⟨i,j+1,k,?_⟩
      rw [Nat.pow_succ,← Nat.mul_assoc,Nat.mul_comm _ 3,Nat.mul_assoc 3]
      omega
    | five _ ih =>
      obtain ⟨i,j,k,rfl⟩ := ih
      exact ⟨i,j,k+1,by rw [Nat.pow_succ,← Nat.mul_assoc _ (5^k) 5,Nat.mul_comm 5]⟩
  · rintro ⟨i,j,k,rfl⟩
    have a : Smooth (2^i) := by
      induction i with
      | zero => exact .one
      | succ i ih => rw [Nat.pow_succ,Nat.mul_two]; exact .two ih
    have b : Smooth (2^i*3^j) := by
      induction j with
      | zero => simpa
      | succ j ih =>
        rw [Nat.pow_succ,← Nat.mul_assoc]
        have e := Smooth.three ih
        rwa [show 2^i*3^j*3=2^i*3^j+2^i*3^j+2^i*3^j by omega]
    induction k with
    | zero => simpa
    | succ k ih => rw [Nat.pow_succ,← Nat.mul_assoc,Nat.mul_comm _ 5]; exact .five ih

theorem plain {L x y : Nat} (h : PlainBand L x y) : Band 6 5 L x y := by
  intro m lo hi
  obtain ⟨xs, nd, s, g⟩ := h m lo hi
  exact ⟨xs, nd, fun a ha => ⟨(powers a).mpr (g a ha).1, (g a ha).2.1, (g a ha).2.2⟩, s⟩

theorem fits {m : Nat} (h : Rep 6 5 m) : Fits m := by
  obtain ⟨xs, ne, nd, s, sm, r⟩ := h
  exact ⟨xs, ne, nd, s, fun v hv => (powers v).mp (sm v hv), r⟩

theorem pow2 (l : Nat) (h : 1 ≤ l) : 2 ≤ 2^l := by
  have := Nat.pow_le_pow_right (n:=2) (by decide) h
  simpa using this

/-- Shared odd member for the nine inner pairs at every level l ≥ 1. -/
theorem inner (r : Nat) (hr : r < 9) (l : Nat) (hl : 1 ≤ l) :
    ∃ c, Win 6 5 (2^l * w r) c ∧ Win 6 5 (2^l * w (r+1)) c ∧ c%2=1 := by
  have p := pow2 l hl
  have big : ∀ v T : Nat, T ≤ 2*v → T ≤ 2^l*v := fun v T h =>
    Nat.le_trans h (Nat.mul_le_mul_right v p)
  have r9 : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 ∨ r = 6 ∨ r = 7 ∨ r = 8 := by omega
  rcases r9 with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact sharedWin (by decide) (by decide) (by decide) one0 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one1 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one2 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one3 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one4 (2^l) (big _ _ (by decide))
  · by_cases e : l < 29
    · exact low5 l hl e
    have p29 : 2^29 ≤ 2^l := Nat.pow_le_pow_right (by decide) (by omega)
    exact sharedWin (by decide) (by decide) (by decide) one5 (2^l)
      (Nat.le_trans (by decide) (Nat.mul_le_mul_right 6834375000 p29))
  · exact sharedWin (by decide) (by decide) (by decide) one6 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one7 (2^l) (big _ _ (by decide))
  · exact sharedWin (by decide) (by decide) (by decide) one8 (2^l) (big _ _ (by decide))

/-- The wrap pair (w 9, 2 w 0) at every level l ≥ 1. -/
theorem wrapPair (l : Nat) (hl : 1 ≤ l) :
    ∃ c, Win 6 5 (2^l * w 9) c ∧ Win 6 5 (2^(l+1) * w 0) c ∧ c%2=1 := by
  have p := pow2 l hl
  have e : 2^(l+1) * w 0 = 2^l * 8542968750 := by
    rw [Nat.pow_succ]; show 2^l*2*4271484375 = 2^l*8542968750; omega
  rw [e]
  exact sharedWin (by decide) (by decide) (by decide) one9 (2^l)
    (Nat.le_trans (by decide) (Nat.mul_le_mul_right 8542968750 p))

theorem levEq (q r : Nat) (hr : r < 10) : lev 10 w (10*q+r+10) = 2^(q+1) * w r := by
  unfold lev
  rw [show (10*q+r+10)/10 = q+1 by omega, show (10*q+r+10)%10 = r by omega]

theorem decomp (n : Nat) : ∃ q r, r < 10 ∧ n = 10*q+r := ⟨n/10, n%10, by omega, by omega⟩

/-- Core form: the ten bands as `Band` premises. -/
theorem tailBand (bands : ∀ a, a < 10 → Band 6 5 (w a) (x a) (y a))
    (m : Nat) (h : 100723623954 ≤ m) : Fits m := by
  apply fits
  refine octave 6 5 10 (by decide) (by decide) w x y bands ?two ?shared
    ?wide ?meet0 ?wrap m h (by omega)
  case two =>
    intro n
    obtain ⟨q, r, hr, rfl⟩ := decomp n
    rw [levEq q r hr]
    apply twoWin (T := T2) (by decide) two
    have wl : ∀ a, a < 10 → 4271484375 ≤ w a := by decide
    have p := pow2 (q+1) (by omega)
    have := Nat.mul_le_mul p (wl r hr)
    exact Nat.le_trans (by decide) this
  case shared =>
    intro n
    obtain ⟨q, r, hr, rfl⟩ := decomp n
    unfold Shared
    rw [levEq q r hr]
    by_cases e : r < 9
    · rw [show 10*q+r+1+10 = 10*q+(r+1)+10 by omega, levEq q (r+1) (by omega)]
      exact inner r e (q+1) (by omega)
    · have r9 : r = 9 := by omega
      subst r9
      rw [show 10*q+9+1+10 = 10*(q+1)+0+10 by omega, levEq (q+1) 0 (by decide)]
      exact wrapPair (q+1) (by omega)
  case wide =>
    have t : ∀ a, a < 10 → 2*6*w a + 5*x a ≤ 5*y a := by decide
    exact t
  case meet0 =>
    have t : ∀ a, a < 9 → x (a+1) ≤ y a := by decide
    exact fun a h => t a (by omega)
  case wrap =>
    exact ⟨cw, ⟨marked (k:=80) (by decide +kernel), by decide, by decide⟩, by decide, by decide⟩

/-- The ten bands in plain words imply the 6/5 tail. -/
theorem tail65 (bands : ∀ a, a < 10 → PlainBand (w a) (x a) (y a))
    (m : Nat) (h : 100723623954 ≤ m) : Fits m :=
  tailBand (fun a ha => plain (bands a ha)) m h

#print axioms tail65
end Oct.Six65
