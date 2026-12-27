/-! Theorem O (multi-window octave chain) for a general closed ratio P/Q, Lean 4.24 core only.
six/lean lane, 26 December 2026.  Generic: P, Q, the number of anchors A and every sequence are parameters.

Indexing.  The windows of one octave family, sorted by size, are numbered n = 0, 1, 2, ...;
window n + A is window n doubled.  Band n is [X n, Y n] inside the subset sums of window n.
For n < A the bands are certificate premises; above that they are produced by the doubling rule
X (n+A) = 2 X n + p (n+A), Y (n+A) = 2 Y n + q (n+A) with p < q odd members of window n + A.

Main results (no certificate content):
* `step`      one doubling with two odd terms is valid when p + q ≤ 2 (y - x) + 2.
* `bands`     every band of the infinite family lies in its window's sums.
* `cover`     a chain of intervals with X (n+1) ≤ Y n + 1 covers [X j, Y n].
* `theoremO`  every m ≥ X j is representable (closed ratio P/Q).  Only the one-sided meeting
              condition is needed; RESULT.md's condition (D) is not used.
* `wideTail`, `meetTail`, `sharedMeet`  reduce the infinite hypotheses to the supply facts. -/
set_option autoImplicit false
namespace Oct

inductive Smooth : Nat → Prop
  | one : Smooth 1
  | two {n} : Smooth n → Smooth (n+n)
  | three {n} : Smooth n → Smooth (n+n+n)
  | five {n} : Smooth n → Smooth (5*n)

section
variable (P Q : Nat)

/-- `a` is 5-smooth and lies in the closed window [L, (P/Q) L]. -/
def Win (L a : Nat) : Prop := Smooth a ∧ L ≤ a ∧ Q*a ≤ P*L
/-- `m` is a sum of distinct members of window `L` (the empty sum gives 0). -/
def Sums (L m : Nat) : Prop := ∃ xs : List Nat, xs.Nodup ∧ (∀ a ∈ xs, Win P Q L a) ∧ xs.sum = m
def Band (L x y : Nat) : Prop := ∀ m : Nat, x ≤ m → m ≤ y → Sums P Q L m
/-- The conjecture's notion: a nonempty set of distinct 5-smooth numbers, largest ≤ (P/Q)·smallest. -/
def Rep (m : Nat) : Prop := ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = m ∧
  (∀ v ∈ xs, Smooth v) ∧ ∀ u ∈ xs, ∀ v ∈ xs, Q*u ≤ P*v
end

theorem twiceSum (xs : List Nat) : (xs.map (fun v => v+v)).sum = xs.sum+xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sumCat (a b : List Nat) : (a++b).sum = a.sum+b.sum := by
  induction a with
  | nil => simp
  | cons x a ih => simp only [List.cons_append, List.sum_cons, ih, Nat.add_assoc]

/-- A sum from one window is a legal representation. -/
theorem legal {P Q L m : Nat} (h : Sums P Q L m) (pos : 0 < m) : Rep P Q m := by
  obtain ⟨xs, nd, g, s⟩ := h
  refine ⟨xs, ?_, nd, s, fun v hv => (g v hv).1, ?_⟩
  · intro e; subst e; simp at s; omega
  intro u hu v hv
  have h1 := (g u hu).2.2
  have h2 : P*L ≤ P*v := Nat.mul_le_mul_left P (g v hv).2.1
  omega

/-- Doubled sums of window L plus a list of odd members of window 2L. -/
theorem extend {P Q L x y m : Nat} (h : Band P Q L x y) (ys : List Nat) (d : ys.Nodup)
    (odd : ∀ a ∈ ys, Win P Q (2*L) a ∧ a%2=1)
    (par : m%2 = ys.sum%2) (l : 2*x+ys.sum ≤ m) (u : m ≤ 2*y+ys.sum) : Sums P Q (2*L) m := by
  let k := (m-ys.sum)/2
  have e : ys.sum+(k+k) = m := by unfold k; omega
  obtain ⟨xs, nd, g, s⟩ := h k (by omega) (by omega)
  refine ⟨ys ++ xs.map (fun v => v+v), List.nodup_append.mpr ⟨d, ?_, ?_⟩, ?_, ?_⟩
  · apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {a b} h => by omega) nd
  · intro a ha b hb
    obtain ⟨v, _, rfl⟩ := List.mem_map.mp hb
    have := (odd a ha).2
    omega
  · intro a ha
    rcases List.mem_append.mp ha with h | h
    · exact (odd a h).1
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp h
    obtain ⟨hs, lo, hi⟩ := g v hv
    refine ⟨.two hs, by omega, ?_⟩
    rw [Nat.two_mul, Nat.mul_add, Nat.mul_add]
    omega
  · rw [sumCat, twiceSum, s, e]

/-- Step (1) of Theorem O: one doubling with the two odd terms p < q, under p + q ≤ 2(y - x) + 2. -/
theorem step {P Q L x y p q : Nat} (h : Band P Q L x y)
    (pq : p < q) (hp : Win P Q (2*L) p) (hq : Win P Q (2*L) q) (op : p%2=1) (oq : q%2=1)
    (gap : p+q+2*x ≤ 2*y+2) : Band P Q (2*L) (2*x+p) (2*y+q) := by
  intro m lo hi
  by_cases ev : m%2 = 0
  · by_cases s : m ≤ 2*y
    · exact extend h [] (by simp) (by simp) (by simpa) (by simp; omega) (by simpa)
    apply extend h [p, q] (by simp; omega)
    · intro v hv
      simp at hv
      rcases hv with rfl | rfl
      · exact ⟨hp, op⟩
      · exact ⟨hq, oq⟩
    all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega
  by_cases s : m ≤ 2*y+p
  · apply extend h [p] (by simp) (by simpa using ⟨hp, op⟩)
    all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega
  apply extend h [q] (by simp) (by simpa using ⟨hq, oq⟩)
  all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega

/-- The data of an octave family with A anchors: windows L, bands [X, Y], chosen odd ends p, q. -/
structure Family (P Q A : Nat) where
  L : Nat → Nat
  X : Nat → Nat
  Y : Nat → Nat
  p : Nat → Nat
  q : Nat → Nat
  dbl : ∀ n, L (n+A) = 2 * L n
  recX : ∀ n, X (n+A) = 2 * X n + p (n+A)
  recY : ∀ n, Y (n+A) = 2 * Y n + q (n+A)
  lt : ∀ n, p (n+A) < q (n+A)
  winp : ∀ n, Win P Q (L (n+A)) (p (n+A))
  winq : ∀ n, Win P Q (L (n+A)) (q (n+A))
  oddp : ∀ n, p (n+A) % 2 = 1
  oddq : ∀ n, q (n+A) % 2 = 1

variable {P Q A : Nat}

/-- Every band of the family lies in the sums of its window, given the A base bands and the gap rule. -/
theorem bands (F : Family P Q A) (hA : 0 < A)
    (base : ∀ n, n < A → Band P Q (F.L n) (F.X n) (F.Y n))
    (gap : ∀ n, F.p (n+A) + F.q (n+A) + 2 * F.X n ≤ 2 * F.Y n + 2) :
    ∀ n, Band P Q (F.L n) (F.X n) (F.Y n) := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases s : n < A
    · exact base n s
    obtain ⟨j, rfl⟩ : ∃ j, n = j + A := ⟨n - A, by omega⟩
    have hb := ih j (by omega)
    rw [F.recX, F.recY, F.dbl]
    have := step hb (F.lt j) (F.dbl j ▸ F.winp j) (F.dbl j ▸ F.winq j) (F.oddp j) (F.oddq j) (gap j)
    exact this

/-- Interval chain: if each interval reaches the next (X (i+1) ≤ Y i + 1), the chain from j to n covers [X j, Y n]. -/
theorem cover (X Y : Nat → Nat) (meet : ∀ i, X (i+1) ≤ Y i + 1) (j : Nat) :
    ∀ k m, X j ≤ m → m ≤ Y (j+k) → ∃ i, j ≤ i ∧ i ≤ j+k ∧ X i ≤ m ∧ m ≤ Y i := by
  intro k
  induction k with
  | zero => intro m a b; exact ⟨j, by omega, by omega, a, by simpa using b⟩
  | succ k ih =>
    intro m a b
    by_cases c : m ≤ Y (j+k)
    · obtain ⟨i, h1, h2, h3, h4⟩ := ih m a c
      exact ⟨i, h1, by omega, h3, h4⟩
    have := meet (j+k)
    exact ⟨j+k+1, by omega, by omega, by omega, by simpa [Nat.add_assoc] using b⟩

/-- The tops grow without bound: Y (n + k A) ≥ k. -/
theorem grows (F : Family P Q A) (n : Nat) : ∀ k, k ≤ F.Y (n + k*A) := by
  intro k
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    have e : n + (k+1)*A = (n + k*A) + A := by rw [Nat.succ_mul]; omega
    rw [e, F.recY]
    have := F.oddq (n + k*A)
    omega

/-- Theorem O.  Base bands, the gap rule and the one-sided meeting rule give every m ≥ X j. -/
theorem theoremO (F : Family P Q A) (hA : 0 < A)
    (base : ∀ n, n < A → Band P Q (F.L n) (F.X n) (F.Y n))
    (gap : ∀ n, F.p (n+A) + F.q (n+A) + 2 * F.X n ≤ 2 * F.Y n + 2)
    (meet : ∀ n, F.X (n+1) ≤ F.Y n + 1)
    (j m : Nat) (lo : F.X j ≤ m) (pos : 0 < m) : Rep P Q m := by
  have hb := bands F hA base gap
  have g := grows F j m
  have e : j + m*A = j + (m*A) := rfl
  obtain ⟨i, _, _, h3, h4⟩ := cover F.X F.Y meet j (m*A) m lo g
  exact legal (hb i m h3 h4) pos

/-! ### Reducing the infinite hypotheses to finitely many checks -/

/-- Width condition of the tail regime: y - x ≥ 2 (P/Q) L. -/
def Wide (P Q L x y : Nat) : Prop := 2*P*L + Q*x ≤ Q*y

/-- Once band n is wide, the gap rule holds at n and band n + A is wide again. -/
theorem wideStep (F : Family P Q A) (n : Nat) (hQ : 0 < Q) (w : Wide P Q (F.L n) (F.X n) (F.Y n)) :
    F.p (n+A) + F.q (n+A) + 2 * F.X n ≤ 2 * F.Y n + 2 ∧
    Wide P Q (F.L (n+A)) (F.X (n+A)) (F.Y (n+A)) := by
  have hp := (F.winp n).2.2
  have hq := (F.winq n).2.2
  have lt := F.lt n
  rw [F.dbl] at hp hq
  unfold Wide at *
  rw [F.dbl, F.recX, F.recY]
  -- Q*(p+q+2x) ≤ 4 P L + 2 Q x ≤ 2 Q y, then divide by Q
  have h1 : Q*(F.p (n+A) + F.q (n+A) + 2 * F.X n) ≤ Q*(2 * F.Y n + 2) := by
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_add]
    have : P*(2*F.L n) = 2*P*F.L n := by rw [Nat.mul_left_comm, Nat.mul_assoc]
    have e2 : Q*(2*F.X n) = 2*(Q*F.X n) := Nat.mul_left_comm _ _ _
    have e3 : Q*(2*F.Y n) = 2*(Q*F.Y n) := Nat.mul_left_comm _ _ _
    omega
  refine ⟨Nat.le_of_mul_le_mul_left h1 hQ, ?_⟩
  have e1 : 2*P*(2*F.L n) = 2*(2*P*F.L n) := by
    rw [Nat.mul_left_comm (2*P), Nat.mul_comm (2*P) (F.L n)]
  rw [Nat.mul_add, Nat.mul_add, e1]
  have e2 : Q*(2*F.X n) = 2*(Q*F.X n) := Nat.mul_left_comm _ _ _
  have e3 : Q*(2*F.Y n) = 2*(Q*F.Y n) := Nat.mul_left_comm _ _ _
  have : Q*F.p (n+A) ≤ Q*F.q (n+A) := Nat.mul_le_mul_left Q (Nat.le_of_lt lt)
  omega

/-- From a wide band the gap rule holds along its whole doubling line n, n + A, n + 2A, ... -/
theorem wideTail (F : Family P Q A) (hQ : 0 < Q) (n : Nat) (w : Wide P Q (F.L n) (F.X n) (F.Y n)) :
    ∀ k, F.p (n + k*A + A) + F.q (n + k*A + A) + 2 * F.X (n + k*A) ≤ 2 * F.Y (n + k*A) + 2 ∧
      Wide P Q (F.L (n + k*A)) (F.X (n + k*A)) (F.Y (n + k*A)) := by
  intro k
  induction k with
  | zero => simpa using ⟨(wideStep F n hQ w).1, w⟩
  | succ k ih =>
    have e : n + (k+1)*A = (n + k*A) + A := by rw [Nat.succ_mul]; omega
    rw [e]
    have w' := (wideStep F (n + k*A) hQ ih.2).2
    exact ⟨(wideStep F _ hQ w').1, w'⟩

/-- Overlap budget, one level: O' = 2 O + (q_P - p_Q). With a nonnegative increment the meeting persists. -/
theorem meetStep (F : Family P Q A) (n : Nat) (m : F.X (n+1) ≤ F.Y n)
    (d : F.p (n+1+A) ≤ F.q (n+A)) : F.X (n+1+A) ≤ F.Y (n+A) := by
  rw [F.recX, F.recY]; omega

theorem meetTail (F : Family P Q A) (n : Nat) (m : F.X (n+1) ≤ F.Y n)
    (d : ∀ k, F.p (n + k*A + 1 + A) ≤ F.q (n + k*A + A)) :
    ∀ k, F.X (n + k*A + 1) ≤ F.Y (n + k*A) := by
  intro k
  induction k with
  | zero => simpa using m
  | succ k ih =>
    have e : n + (k+1)*A = (n + k*A) + A := by rw [Nat.succ_mul]; omega
    rw [e, Nat.add_right_comm (n + k*A) A 1]
    exact meetStep F (n + k*A) ih (d k)

/-- `p` and `q` are the least and the largest odd members of window L. -/
def Ends (P Q L p q : Nat) : Prop :=
  ∀ c, Win P Q L c → c%2=1 → p ≤ c ∧ c ≤ q

/-- A shared odd member of neighbouring windows makes the budget increment nonnegative. -/
theorem sharedMeet {L L' p q p' q' c : Nat} (e : Ends P Q L p q) (e' : Ends P Q L' p' q')
    (h : Win P Q L c) (h' : Win P Q L' c) (o : c%2=1) : p' ≤ q :=
  Nat.le_trans (e' c h' o).1 (e c h o).2

#print axioms theoremO
#print axioms wideTail
#print axioms meetTail
end Oct
