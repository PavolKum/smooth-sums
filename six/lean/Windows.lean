import Supply
/-!
Several nearby windows can jointly cover an interval even when each
individual window misses integers. Each target still uses one window.
At each doubling the new odd summands must belong to every possible
window in the family. We use the interval [hi, (13/11) lo] for them.
-/
set_option autoImplicit false
namespace Oct.Windows

def Covered (lo hi x y : Nat) : Prop :=
  ∀ m, x ≤ m → m ≤ y → ∃ w, lo ≤ w ∧ w ≤ hi ∧ Sums 13 11 w m

def Common (lo hi c : Nat) : Prop :=
  Smooth c ∧ c%2 = 1 ∧ hi ≤ c ∧ 11*c ≤ 13*lo

theorem inside {lo hi w c : Nat} (h : Common lo hi c) (l : lo ≤ w) (r : w ≤ hi) :
    Win 13 11 w c ∧ c%2 = 1 :=
  ⟨⟨h.1, by have := h.2.2.1; omega, by have := h.2.2.2; omega⟩, h.2.1⟩

theorem addOdds {lo hi x y m : Nat} (h : Covered lo hi x y)
    (ys : List Nat) (d : ys.Nodup) (odd : ∀ a ∈ ys, Common (2*lo) (2*hi) a)
    (par : m%2 = ys.sum%2) (l : 2*x+ys.sum ≤ m) (u : m ≤ 2*y+ys.sum) :
    ∃ w, 2*lo ≤ w ∧ w ≤ 2*hi ∧ Sums 13 11 w m := by
  let k := (m-ys.sum)/2
  obtain ⟨w, lw, wh, s⟩ := h k (by unfold k; omega) (by unfold k; omega)
  have point : Band 13 11 w k k := by
    intro t ht th
    rw [show t = k by omega]
    exact s
  refine ⟨2*w, by omega, by omega, extend point ys d ?_ par ?_ ?_⟩
  · intro a ha
    exact inside (odd a ha) (by omega) (by omega)
  · unfold k; omega
  · unfold k; omega

theorem lift {lo hi x y p q : Nat} (h : Covered lo hi x y)
    (pq : p < q) (hp : Common (2*lo) (2*hi) p) (hq : Common (2*lo) (2*hi) q)
    (gap : p+q+2*x ≤ 2*y+2) :
    Covered (2*lo) (2*hi) (2*x+p) (2*y+q) := by
  intro m l u
  have op := hp.2.1
  have oq := hq.2.1
  by_cases ev : m%2 = 0
  · by_cases s : m ≤ 2*y
    · exact addOdds h [] (by simp) (by simp) (by simpa) (by simp; omega) (by simpa)
    apply addOdds h [p,q] (by simp; omega)
    · intro a ha
      simp at ha
      rcases ha with rfl | rfl
      · exact hp
      · exact hq
    all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega
  by_cases s : m ≤ 2*y+p
  · apply addOdds h [p] (by simp) (by simpa using hp)
    all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega
  apply addOdds h [q] (by simp) (by simpa using hq)
  all_goals simp only [List.sum_cons, List.sum_nil, Nat.add_zero]; omega

structure Ends (lo hi : Nat) where
  p : Nat
  q : Nat
  lt : p < q
  small : Common lo hi p
  big : Common lo hi q
  bounds : ∀ c, Common lo hi c → p ≤ c ∧ c ≤ q

def Pair (lo hi : Nat) : Prop :=
  ∃ a b, a < b ∧ Common lo hi a ∧ Common lo hi b

noncomputable def ends {lo hi : Nat} (pair : Pair lo hi) : Ends lo hi :=
  Classical.choice (by
    obtain ⟨a,b,ab,xa,xb⟩ := pair
    obtain ⟨p,hp,mp⟩ := least (Common lo hi) ⟨a, xa⟩
    obtain ⟨q,hq,mq⟩ := greatest (Common lo hi) (13*lo)
      (fun c h => by have := h.2.2.2; omega) ⟨b,xb⟩
    have := mp a xa
    have := mq b xb
    exact ⟨⟨p,q,by omega,hp,hq,fun c h => ⟨mp c h, mq c h⟩⟩⟩)

def line (A : Nat) (start delta : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => start a
  | k+1 => 2 * line A start delta a k + delta (k*A + a)

noncomputable def rails (A : Nat) (ha : 0 < A) (lo hi x y : Nat → Nat)
    (order : ∀ n, lev A lo n ≤ lev A hi n)
    (pairs : ∀ n, Pair (lev A lo (n+A)) (lev A hi (n+A))) : Family 13 11 A where
  L := lev A lo
  X := fun n => line A x (fun j => (ends (pairs j)).p) (n%A) (n/A)
  Y := fun n => line A y (fun j => (ends (pairs j)).q) (n%A) (n/A)
  p := fun n => (ends (pairs (n-A))).p
  q := fun n => (ends (pairs (n-A))).q
  dbl := levDbl ha lo
  recX := by
    intro n
    obtain ⟨h1,h2,_⟩ := idx ha n
    have e : n/A*A + n%A = n := by rw [Nat.mul_comm]; exact Nat.div_add_mod n A
    simp only [h1,h2,line]
    apply congrArg (Nat.add _)
    exact congrArg (fun j => (ends (pairs j)).p) (show n/A*A + n%A = n+A-A by omega)
  recY := by
    intro n
    obtain ⟨h1,h2,_⟩ := idx ha n
    have e : n/A*A + n%A = n := by rw [Nat.mul_comm]; exact Nat.div_add_mod n A
    simp only [h1,h2,line]
    apply congrArg (Nat.add _)
    exact congrArg (fun j => (ends (pairs j)).q) (show n/A*A + n%A = n+A-A by omega)
  lt := by intro n; rw [Nat.add_sub_cancel]; exact (ends (pairs n)).lt
  winp := by
    intro n
    rw [Nat.add_sub_cancel]
    exact (inside (ends (pairs n)).small (Nat.le_refl _) (order _)).1
  winq := by
    intro n
    rw [Nat.add_sub_cancel]
    exact (inside (ends (pairs n)).big (Nat.le_refl _) (order _)).1
  oddp := by intro n; rw [Nat.add_sub_cancel]; exact (ends (pairs n)).small.2.1
  oddq := by intro n; rw [Nat.add_sub_cancel]; exact (ends (pairs n)).big.2.1

theorem forever (A : Nat) (ha : 0 < A) (lo hi x y : Nat → Nat)
    (base : ∀ a, a < A → Covered (lo a) (hi a) (x a) (y a))
    (ordered : ∀ a, a < A → lo a ≤ hi a)
    (pairs : ∀ n, Pair (lev A lo (n+A)) (lev A hi (n+A)))
    (shared : ∀ n, ∃ c, Common (lev A lo (n+A)) (lev A hi (n+A)) c ∧
                         Common (lev A lo (n+1+A)) (lev A hi (n+1+A)) c)
    (wide : ∀ a, a < A → Wide 13 11 (lo a) (x a) (y a))
    (meet : ∀ a, a+1 < A → x (a+1) ≤ y a)
    (wrap : ∃ c, Common (2*lo 0) (2*hi 0) c ∧ 2*x 0 + c ≤ y (A-1))
    (m : Nat) (l : x 0 ≤ m) (pos : 0 < m) : Rep 13 11 m := by
  have lt : ∀ n, n%A < A := fun n => Nat.mod_lt n ha
  have ord : ∀ n, lev A lo n ≤ lev A hi n :=
    fun n => Nat.mul_le_mul_left _ (ordered _ (lt n))
  let F := rails A ha lo hi x y ord pairs
  have l0 : ∀ (v : Nat → Nat) a, a < A → lev A v a = v a := by
    intro v a h
    unfold lev
    rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
    simp
  have x0 : ∀ a, a < A → F.X a = x a := by
    intro a h
    simp only [F, rails, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h, line]
  have y0 : ∀ a, a < A → F.Y a = y a := by
    intro a h
    simp only [F, rails, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h, line]
  have pp : ∀ n, F.p (n+A) = (ends (pairs n)).p := by
    intro n; exact congrArg (fun j => (ends (pairs j)).p) (Nat.add_sub_cancel n A)
  have qq : ∀ n, F.q (n+A) = (ends (pairs n)).q := by
    intro n; exact congrArg (fun j => (ends (pairs j)).q) (Nat.add_sub_cancel n A)
  have dec : ∀ n, n = n%A + n/A*A := by
    intro n; have := Nat.mod_add_div n A; rw [Nat.mul_comm] at this; omega
  have gap : ∀ n, F.p (n+A) + F.q (n+A) + 2*F.X n ≤ 2*F.Y n + 2 := by
    intro n
    have w : Wide 13 11 (F.L (n%A)) (F.X (n%A)) (F.Y (n%A)) := by
      change Wide 13 11 (lev A lo (n%A)) _ _
      rw [l0 _ _ (lt n), x0 _ (lt n), y0 _ (lt n)]
      exact wide _ (lt n)
    have t := (wideTail F (by decide) (n%A) w (n/A)).1
    rw [← dec n] at t
    exact t
  have allBands : ∀ n, Covered (lev A lo n) (lev A hi n) (F.X n) (F.Y n) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      by_cases h : n < A
      · rw [l0 _ _ h, l0 _ _ h, x0 _ h, y0 _ h]
        exact base n h
      obtain ⟨j,rfl⟩ : ∃ j, n = j+A := ⟨n-A,by omega⟩
      have small := (ends (pairs j)).small
      have big := (ends (pairs j)).big
      rw (occs := .pos [1]) [levDbl ha lo] at small big
      rw (occs := .pos [1]) [levDbl ha hi] at small big
      have g := gap j
      rw [pp j, qq j] at g
      rw [levDbl ha lo, levDbl ha hi, F.recX, F.recY, pp j, qq j]
      exact lift (ih j (by omega)) (ends (pairs j)).lt small big g
  have increment : ∀ n, F.p (n+1+A) ≤ F.q (n+A) := by
    intro n
    obtain ⟨c, hc, hc'⟩ := shared n
    rw [pp, qq]
    exact Nat.le_trans ((ends (pairs (n+1))).bounds c hc').1 ((ends (pairs n)).bounds c hc).2
  have first : ∀ a, a < A → F.X (a+1) ≤ F.Y a := by
    intro a h
    by_cases t : a+1 < A
    · rw [x0 _ t, y0 _ h]; exact meet a t
    obtain ⟨c, hc, u⟩ := wrap
    have cp : Common (lev A lo (0+A)) (lev A hi (0+A)) c := by
      rw [levDbl ha lo, levDbl ha hi, l0 lo _ ha, l0 hi _ ha]
      exact hc
    have := ((ends (pairs 0)).bounds c cp).1
    rw [show A-1 = a by omega] at u
    rw [show a+1 = 0+A by omega, F.recX, pp 0, x0 _ ha, y0 _ h]
    omega
  have touch : ∀ n, F.X (n+1) ≤ F.Y n + 1 := by
    intro n
    have t := meetTail F (n%A) (first _ (lt n)) (fun k => increment _) (n/A)
    rw [← dec n] at t
    omega
  obtain ⟨i,_,_,a,b⟩ := cover F.X F.Y touch 0 (m*A) m (by rw [x0 0 ha]; exact l) (grows F 0 m)
  obtain ⟨_,_,_,s⟩ := allBands i m a b
  exact legal s pos

/- The case split for a pair of neighbouring groups is only needed on a
factor-three interval. The oneAll lemma scales odd numbers by powers of 3. -/
theorem across {u v T : Nat} (hT : 0 < T) (hv : 0 < v)
    (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → OneB (13*u) (11*v) B D)
    {M : Nat} (h : T ≤ M*v) : ∃ c, Common (M*u) (M*v) c := by
  obtain ⟨c,sc,oc,lc,hc⟩ := oneAll (13*u) (11*v) T hT base (M*v) h
  have e1 : 11*v*c = v*(11*c) := by ac_rfl
  have e2 : 13*u*(M*v) = v*(13*(M*u)) := by ac_rfl
  rw [e1,e2] at hc
  exact ⟨c,sc,oc,lc,Nat.le_of_mul_le_mul_left hc hv⟩

#print axioms forever
end Oct.Windows
