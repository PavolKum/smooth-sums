import Oct
/-! Construction of an octave family from supply facts, and Theorem O in checkable form.
Generic in P, Q and the anchors.  Uses classical choice (least / largest odd member of a window). -/
set_option autoImplicit false
namespace Oct

theorem least (S : Nat → Prop) (h : ∃ n, S n) : ∃ n, S n ∧ ∀ m, S m → n ≤ m := by
  apply Classical.byContradiction
  intro hc
  have key : ∀ n, ∀ m, m ≤ n → ¬ S m := by
    intro n
    induction n with
    | zero =>
      intro m hm hs
      exact hc ⟨m, hs, fun k _ => by omega⟩
    | succ n ih =>
      intro m hm hs
      by_cases e : m ≤ n
      · exact ih m e hs
      apply hc
      refine ⟨m, hs, fun k hk => ?_⟩
      apply Classical.byContradiction
      intro lt
      exact ih k (by omega) hk
  obtain ⟨n, hn⟩ := h
  exact key n n (Nat.le_refl _) hn

theorem greatest (S : Nat → Prop) (M : Nat) (bd : ∀ c, S c → c ≤ M) (h : ∃ n, S n) :
    ∃ n, S n ∧ ∀ m, S m → m ≤ n := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨k, ⟨hk, km⟩, hmin⟩ := least (fun k => S (M - k) ∧ k ≤ M) ⟨M - n, by
    have := bd n hn
    exact ⟨by rw [show M - (M - n) = n by omega]; exact hn, by omega⟩⟩
  refine ⟨M - k, hk, fun m hm => ?_⟩
  have := bd m hm
  have := hmin (M - m) ⟨by rw [show M - (M - m) = m by omega]; exact hm, by omega⟩
  omega

/-- Window L has two distinct odd members. -/
def Two (P Q L : Nat) : Prop := ∃ a b, a < b ∧ Win P Q L a ∧ a%2=1 ∧ Win P Q L b ∧ b%2=1

/-- p, q are the least and largest odd members, and they differ. -/
def Good (P Q L : Nat) (e : Nat × Nat) : Prop :=
  e.1 < e.2 ∧ Win P Q L e.1 ∧ e.1%2=1 ∧ Win P Q L e.2 ∧ e.2%2=1 ∧ Ends P Q L e.1 e.2

theorem goodOf {P Q L : Nat} (hQ : 0 < Q) (h : Two P Q L) : ∃ e, Good P Q L e := by
  obtain ⟨a, b, ab, ha, oa, hb, ob⟩ := h
  let S := fun c => Win P Q L c ∧ c%2=1
  obtain ⟨p, ⟨hp, op⟩, pmin⟩ := least S ⟨a, ha, oa⟩
  obtain ⟨q, ⟨hq, oq⟩, qmax⟩ := greatest S (P*L) (fun c hc => by
    have h1 := hc.1.2.2
    have : c ≤ Q*c := Nat.le_mul_of_pos_left c hQ
    omega) ⟨b, hb, ob⟩
  have := pmin a ⟨ha, oa⟩
  have := qmax b ⟨hb, ob⟩
  exact ⟨(p, q), by omega, hp, op, hq, oq, fun c hc oc => ⟨pmin c ⟨hc, oc⟩, qmax c ⟨hc, oc⟩⟩⟩

open Classical in
noncomputable def pick (P Q L : Nat) : Nat × Nat :=
  if h : ∃ e, Good P Q L e then Classical.choose h else (0, 0)

theorem pick_good {P Q L : Nat} (hQ : 0 < Q) (h : Two P Q L) : Good P Q L (pick P Q L) := by
  have g := goodOf hQ h
  unfold pick
  rw [dif_pos g]
  exact Classical.choose_spec g

/-- Window of index n: anchor n % A at level n / A. -/
def lev (A : Nat) (w : Nat → Nat) (n : Nat) : Nat := 2^(n / A) * w (n % A)

/-- Band endpoints along anchor a: level 0 from the certificate, then the doubling rule with extremal ends. -/
noncomputable def lineX (P Q A : Nat) (w x : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => x a
  | k+1 => 2 * lineX P Q A w x a k + (pick P Q (lev A w ((k+1)*A + a))).1
noncomputable def lineY (P Q A : Nat) (w y : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => y a
  | k+1 => 2 * lineY P Q A w y a k + (pick P Q (lev A w ((k+1)*A + a))).2

theorem idx {A : Nat} (hA : 0 < A) (n : Nat) : (n + A) / A = n / A + 1 ∧ (n + A) % A = n % A ∧
    (n / A + 1) * A + n % A = n + A := by
  refine ⟨Nat.add_div_right n hA, Nat.add_mod_right n A, ?_⟩
  have := Nat.div_add_mod n A
  rw [Nat.succ_mul]
  rw [Nat.mul_comm] at this
  omega

theorem levDbl {A : Nat} (hA : 0 < A) (w : Nat → Nat) (n : Nat) : lev A w (n+A) = 2 * lev A w n := by
  unfold lev
  obtain ⟨h1, h2, _⟩ := idx hA n
  rw [h1, h2, Nat.pow_succ, Nat.mul_comm (2^(n/A)) 2, Nat.mul_assoc]

/-- The family built from anchors w and level-0 bands [x a, y a], a < A. -/
noncomputable def family (P Q A : Nat) (hA : 0 < A) (hQ : 0 < Q) (w x y : Nat → Nat)
    (two : ∀ n, Two P Q (lev A w (n+A))) : Family P Q A where
  L := lev A w
  X := fun n => lineX P Q A w x (n % A) (n / A)
  Y := fun n => lineY P Q A w y (n % A) (n / A)
  p := fun n => (pick P Q (lev A w n)).1
  q := fun n => (pick P Q (lev A w n)).2
  dbl := levDbl hA w
  recX := by
    intro n
    obtain ⟨h1, h2, h3⟩ := idx hA n
    simp only [h1, h2, lineX, h3]
  recY := by
    intro n
    obtain ⟨h1, h2, h3⟩ := idx hA n
    simp only [h1, h2, lineY, h3]
  lt := fun n => (pick_good hQ (two n)).1
  winp := fun n => (pick_good hQ (two n)).2.1
  winq := fun n => (pick_good hQ (two n)).2.2.2.1
  oddp := fun n => (pick_good hQ (two n)).2.2.1
  oddq := fun n => (pick_good hQ (two n)).2.2.2.2.1

/-- A shared odd member of the windows n + A and n + 1 + A. -/
def Shared (P Q : Nat) (L : Nat → Nat) (A n : Nat) : Prop :=
  ∃ c, Win P Q (L (n+A)) c ∧ Win P Q (L (n+1+A)) c ∧ c%2=1

/-- Theorem O in checkable form.  Premises:
  `base`   the A certificate bands (the only certificate content);
  `two`    every window above level 0 has two odd members (supply);
  `shared` neighbouring windows above level 0 share an odd member (supply);
  `wide`   each level-0 band is wide: y - x ≥ 2 (P/Q) w (finite check);
  `meet0`  x (a+1) ≤ y a for a + 1 < A (finite check);
  `wrap`   2 x 0 + c ≤ y (A-1) for some odd member c of window 2 w 0 (finite check).
  Conclusion: every m ≥ x 0, m > 0, is a sum of distinct 5-smooth numbers with largest ≤ (P/Q) smallest. -/
theorem octave (P Q A : Nat) (hA : 0 < A) (hQ : 0 < Q) (w x y : Nat → Nat)
    (base : ∀ a, a < A → Band P Q (w a) (x a) (y a))
    (two : ∀ n, Two P Q (lev A w (n+A)))
    (shared : ∀ n, Shared P Q (lev A w) A n)
    (wide : ∀ a, a < A → Wide P Q (w a) (x a) (y a))
    (meet0 : ∀ a, a + 1 < A → x (a+1) ≤ y a)
    (wrap : ∃ c, Win P Q (2 * w 0) c ∧ c%2=1 ∧ 2 * x 0 + c ≤ y (A-1))
    (m : Nat) (lo : x 0 ≤ m) (pos : 0 < m) : Rep P Q m := by
  let F := family P Q A hA hQ w x y two
  have mod_lt : ∀ n, n % A < A := fun n => Nat.mod_lt n hA
  have L0 : ∀ a, a < A → F.L a = w a := by
    intro a h; show 2^(a/A) * w (a%A) = w a
    rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]; simp
  have X0 : ∀ a, a < A → F.X a = x a := by
    intro a h; show lineX P Q A w x (a%A) (a/A) = x a
    rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]; rfl
  have Y0 : ∀ a, a < A → F.Y a = y a := by
    intro a h; show lineY P Q A w y (a%A) (a/A) = y a
    rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]; rfl
  have dec : ∀ n, n = n % A + (n / A) * A := by
    intro n; have := Nat.mod_add_div n A; rw [Nat.mul_comm] at this; omega
  -- gap rule everywhere
  have gap : ∀ n, F.p (n+A) + F.q (n+A) + 2 * F.X n ≤ 2 * F.Y n + 2 := by
    intro n
    have wa := wide (n % A) (mod_lt n)
    rw [← L0 _ (mod_lt n), ← X0 _ (mod_lt n), ← Y0 _ (mod_lt n)] at wa
    have := (wideTail F hQ (n % A) wa (n / A)).1
    rw [← dec n] at this
    exact this
  -- the bands themselves
  have hbase : ∀ n, n < A → Band P Q (F.L n) (F.X n) (F.Y n) := by
    intro n h; rw [L0 n h, X0 n h, Y0 n h]; exact base n h
  -- the budget increment is nonnegative at every level above 0
  have incr : ∀ n, F.p (n+1+A) ≤ F.q (n+A) := by
    intro n
    obtain ⟨c, h1, h2, oc⟩ := shared n
    have g1 := pick_good hQ (two n)
    have g2 := pick_good hQ (two (n+1))
    exact sharedMeet g1.2.2.2.2.2 g2.2.2.2.2.2 h1 h2 oc
  -- meeting at level 0
  have meetBase : ∀ a, a < A → F.X (a+1) ≤ F.Y a := by
    intro a h
    by_cases e : a + 1 < A
    · rw [X0 _ e, Y0 _ h]; exact meet0 a e
    have ea : a + 1 = 0 + A := by omega
    obtain ⟨c, hc, oc, le⟩ := wrap
    rw [ea, F.recX, Y0 _ h, X0 0 hA]
    have g := pick_good hQ (two 0)
    have hc' : Win P Q (F.L (0+A)) c := by rw [F.dbl, L0 0 hA]; exact hc
    have := (g.2.2.2.2.2 c hc' oc).1
    have ea' : A - 1 = a := by omega
    rw [ea'] at le
    show 2 * x 0 + (pick P Q (lev A w (0+A))).1 ≤ y a
    omega
  have meet : ∀ n, F.X (n+1) ≤ F.Y n + 1 := by
    intro n
    have t := meetTail F (n % A) (meetBase _ (mod_lt n)) (fun k => incr _) (n / A)
    rw [← dec n] at t
    omega
  have := theoremO F hA hbase gap meet 0 m (by rw [X0 0 hA]; exact lo) pos
  exact this

#print axioms octave
end Oct
