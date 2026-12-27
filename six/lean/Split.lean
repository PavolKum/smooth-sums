import Half
/-! Stride split for `From` (Lean 4.24 core only, no Mathlib, no Std).

A list `ws` (typically the members of one window) is decomposed into
* a base: the multiples `d * b` for `b ∈ bs` (a stride `d`, any natural number), and
* a supplement `es`, disjoint from the base.
If `q` is a sum of distinct members of `bs` and `r` a sum of distinct members of `es`,
then `d * q + r` is a sum of distinct members of `ws`.  No coprimality, no power-of-two
stride, no bound `r < d`, not even `0 < d`, and no `ws.Nodup` is assumed.

Main results
* `split`        the decomposition is sound: `From bs q → From es r → From ws (d*q + r)`.
* `fromQR`       a quotient/remainder witness `d*q + r = m` gives `From ws m`.
* `fromRes`      a remainder witness alone (`r ≤ m`, `m ≡ r mod d`) with `q := (m - r) / d`.
* `window`       a base band `[x, y]` of `bs` plus residue witnesses covers a window of targets.
* `windowCheck`  the same, discharged by one Boolean check per residue class (`classOK`).
* `reach_sound`, `reach_complete`  a kernel-checkable decision procedure for `From`
                 (soundness needs `ws.Nodup`; completeness needs nothing).
* `rangeOK_sound`  a band of `From` facts from one Boolean check.
* `windowChain`  several witnesses per residue class, chained (`classChain`); cost independent
                 of the length of the target window.
* `canon`        the canonical split (multiples of `d` divided by `d`, and the rest) is always a
                 decomposition, so the decomposition need not be supplied.
* `certOK_sound` everything as one Boolean, for small instances.
* `split_iff`    converse: for `0 < d` the canonical split is exact, `From ws m` iff some
                 `d q + r = m` with `q` from the base and `r` from the supplement.
* `scaleSums`, `scaleBand`, `scaleBandChain`  the same split on window sums: a band of window `L`
                 lifts to a band of window `d L` for any 5-smooth stride `d` (d = 2 is `extend`).
Controls at the end (`Oct.Test`): positive cases, failed controls, and a proof that dropping
disjointness makes the statement false.  `SplitMut.lean` holds six mutations that must fail. -/
set_option autoImplicit false
namespace Oct

/-! ### Arithmetic of the base -/

theorem sum_mapMul (d : Nat) (ys : List Nat) : (ys.map (fun b => d*b)).sum = d * ys.sum := by
  induction ys with
  | nil => simp
  | cons a ys ih => simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]

theorem nodup_mapMul {d : Nat} (hd : 0 < d) {ys : List Nat} (h : ys.Nodup) :
    (ys.map (fun b => d*b)).Nodup := by
  apply List.pairwise_map.mpr
  exact List.Pairwise.imp (fun {a b} hab e => hab (Nat.eq_of_mul_eq_mul_left hd e)) h

/-- `ws` contains the base `d • bs` and the supplement `es`, and the two are disjoint. -/
structure Decomp (d : Nat) (ws bs es : List Nat) : Prop where
  base : ∀ b ∈ bs, d*b ∈ ws
  supp : ∀ e ∈ es, e ∈ ws
  disj : ∀ b ∈ bs, d*b ∉ es

theorem from_zero (ws : List Nat) : From ws 0 := ⟨[], List.nodup_nil, by simp, rfl⟩

/-! ### Soundness of the decomposition -/

/-- The stride split is sound, for every stride `d`. -/
theorem split {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {q r : Nat}
    (hq : From bs q) (hr : From es r) : From ws (d*q + r) := by
  obtain ⟨zs, nz, sz, ez⟩ := hr
  rcases Nat.eq_zero_or_pos d with hd | hd
  · -- degenerate stride: d * q = 0, use the supplement alone
    refine ⟨zs, nz, fun a ha => D.supp a (sz a ha), ?_⟩
    rw [hd, Nat.zero_mul, Nat.zero_add, ez]
  obtain ⟨ys, ny, sy, ey⟩ := hq
  refine ⟨ys.map (fun b => d*b) ++ zs,
    List.nodup_append.mpr ⟨nodup_mapMul hd ny, nz, ?_⟩, ?_, ?_⟩
  · intro a ha c hc e
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp ha
    subst e
    exact D.disj b (sy b hb) (sz _ hc)
  · intro a ha
    rcases List.mem_append.mp ha with h | h
    · obtain ⟨b, hb, rfl⟩ := List.mem_map.mp h
      exact D.base b (sy b hb)
    · exact D.supp a (sz a h)
  · rw [sumCat, sum_mapMul, ey, ez]

/-- A quotient and remainder witness gives `From`. -/
theorem fromQR {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {m q r : Nat}
    (e : d*q + r = m) (hq : From bs q) (hr : From es r) : From ws m :=
  e ▸ split D hq hr

/-- The quotient is determined by the remainder: `q = (m - r) / d`. -/
theorem quot_spec {d m r : Nat} (le : r ≤ m) (cong : m % d = r % d) :
    d * ((m - r) / d) + r = m := by
  have z : (m - r) % d = 0 := Nat.sub_mod_eq_zero_of_mod_eq cong
  have h : d * ((m - r) / d) = m - r := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero z)
  omega

/-- A remainder witness alone: `r ≤ m`, `m ≡ r (mod d)`, quotient `(m - r) / d`. -/
theorem fromRes {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {m r : Nat}
    (le : r ≤ m) (cong : m % d = r % d) (hq : From bs ((m - r) / d)) (hr : From es r) :
    From ws m :=
  fromQR D (quot_spec le cong) hq hr

/-! ### Window of targets -/

/-- Coverage of `m` by a residue witness `r ∈ rs` over the base band `[x, y]`. -/
def Covered (d x y : Nat) (rs : List Nat) (m : Nat) : Prop :=
  ∃ r ∈ rs, d*x + r ≤ m ∧ m ≤ d*y + r ∧ m % d = r % d

/-- A base band `[x, y]` of `bs` and residue witnesses from `es` give every covered target. -/
theorem window {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {x y : Nat}
    (base : ∀ q, x ≤ q → q ≤ y → From bs q) {rs : List Nat} (hr : ∀ r ∈ rs, From es r)
    {m : Nat} (cov : Covered d x y rs m) : From ws m := by
  obtain ⟨r, mr, lo, hi, cong⟩ := cov
  have le : r ≤ m := by
    have : 0 ≤ d*x := Nat.zero_le _
    omega
  have e := quot_spec le cong
  apply fromRes D le cong _ (hr r mr)
  rcases Nat.eq_zero_or_pos d with hd | hd
  · -- degenerate stride: the quotient is 0
    rw [hd, Nat.div_zero]; exact from_zero bs
  apply base
  · apply Nat.le_of_mul_le_mul_left _ hd
    omega
  · apply Nat.le_of_mul_le_mul_left _ hd
    omega

/-- One Boolean check per residue class `c < d`: some witness `r ≡ c` covers all of `[lo, hi]`. -/
def classOK (d x y lo hi : Nat) (rs : List Nat) : Bool :=
  decide (0 < d) && (List.range d).all (fun c =>
    rs.any (fun r => decide (r % d = c) && decide (d*x + r ≤ lo) && decide (hi ≤ d*y + r)))

theorem classOK_sound {d x y lo hi : Nat} {rs : List Nat} (h : classOK d x y lo hi rs = true)
    {m : Nat} (l : lo ≤ m) (u : m ≤ hi) : Covered d x y rs m := by
  simp only [classOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range,
    List.any_eq_true] at h
  obtain ⟨hd, h⟩ := h
  obtain ⟨r, mr, ⟨c, lo'⟩, hi'⟩ := h (m % d) (Nat.mod_lt m hd)
  exact ⟨r, mr, by omega, by omega, by rw [c]⟩

/-- One residue class `c`, chained witnesses (order untrusted): witness `r` covers the class-`c`
targets in `[s, d y + r]`, the next witness takes over from `d y + r + 1`, until past `hi`. -/
def chainOK (d x y c hi : Nat) : Nat → List Nat → Bool
  | s, [] => decide (hi < s)
  | s, r :: rest => decide (r % d = c) && decide (d*x + r ≤ s) && chainOK d x y c hi (d*y + r + 1) rest

theorem chainOK_sound {d x y c hi : Nat} : ∀ (rs : List Nat) (s : Nat), chainOK d x y c hi s rs = true →
    ∀ m, s ≤ m → m ≤ hi → m % d = c → Covered d x y rs m
  | [], s, h, m, l, u, _ => by
    simp only [chainOK, decide_eq_true_eq] at h; omega
  | r :: rest, s, h, m, l, u, mc => by
    simp only [chainOK, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨rc, lo⟩, h⟩ := h
    by_cases k : m ≤ d*y + r
    · exact ⟨r, by simp, by omega, k, by rw [mc, rc]⟩
    · obtain ⟨r', mr', a, b, e⟩ := chainOK_sound rest (d*y + r + 1) h m (by omega) u mc
      exact ⟨r', List.mem_cons_of_mem r mr', a, b, e⟩

/-- Residue classes `c, c+1, ...` in turn, one chain each. -/
def chains (d x y lo hi : Nat) : Nat → List (List Nat) → Bool
  | c, [] => decide (d ≤ c)
  | c, g :: hs => chainOK d x y c hi lo g && chains d x y lo hi (c+1) hs

theorem chains_sound {d x y lo hi : Nat} : ∀ (hs : List (List Nat)) (c : Nat),
    chains d x y lo hi c hs = true →
    ∀ m, lo ≤ m → m ≤ hi → c ≤ m % d → m % d < d → Covered d x y hs.flatten m
  | [], c, h, m, _, _, cl, cu => by
    simp only [chains, decide_eq_true_eq] at h; omega
  | g :: hs, c, h, m, l, u, cl, cu => by
    simp only [chains, Bool.and_eq_true] at h
    by_cases e : m % d = c
    · obtain ⟨r, mr, a, b, k⟩ := chainOK_sound g lo h.1 m l u e
      exact ⟨r, by rw [List.flatten_cons]; exact List.mem_append_left _ mr, a, b, k⟩
    · obtain ⟨r, mr, a, b, k⟩ := chains_sound hs (c+1) h.2 m l u (by omega) cu
      exact ⟨r, by rw [List.flatten_cons]; exact List.mem_append_right _ mr, a, b, k⟩

/-- Chained class check: hint `hs` lists, for each residue class `0, 1, ..., d-1` in order,
a chain of witnesses.  Cost `O(d + Σ |chain|)`, independent of the length of `[lo, hi]`. -/
def classChain (d x y lo hi : Nat) (hs : List (List Nat)) : Bool :=
  decide (0 < d) && chains d x y lo hi 0 hs

theorem classChain_sound {d x y lo hi : Nat} {hs : List (List Nat)}
    (h : classChain d x y lo hi hs = true) {m : Nat} (l : lo ≤ m) (u : m ≤ hi) :
    Covered d x y hs.flatten m := by
  simp only [classChain, Bool.and_eq_true, decide_eq_true_eq] at h
  exact chains_sound hs 0 h.2 m l u (Nat.zero_le _) (Nat.mod_lt m h.1)

/-- The finite verification lemma in checkable form. -/
theorem windowCheck {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {x y : Nat}
    (base : ∀ q, x ≤ q → q ≤ y → From bs q) {rs : List Nat} (hr : ∀ r ∈ rs, From es r)
    {lo hi : Nat} (h : classOK d x y lo hi rs = true) :
    ∀ m, lo ≤ m → m ≤ hi → From ws m :=
  fun _ l u => window D base hr (classOK_sound h l u)

/-- Bridge to the window sums of `Oct`. -/
theorem sumsOf {P Q L : Nat} {ws : List Nat} (win : ∀ a ∈ ws, Win P Q L a) {m : Nat}
    (h : From ws m) : Sums P Q L m := by
  obtain ⟨ys, ny, sy, ey⟩ := h
  exact ⟨ys, ny, fun a ha => win a (sy a ha), ey⟩

/-! ### A decision procedure for `From` -/

def reach : List Nat → Nat → Bool
  | [], t => t == 0
  | a::l, t => reach l t || (decide (a ≤ t) && reach l (t - a))

theorem reach_sound : ∀ (ws : List Nat) (t : Nat), ws.Nodup → reach ws t = true → From ws t
  | [], t, _, h => by
    have : t = 0 := by simpa [reach] using h
    rw [this]; exact from_zero []
  | a::l, t, nw, h => by
    obtain ⟨an, nl⟩ := List.nodup_cons.mp nw
    simp only [reach, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with h | ⟨le, h⟩
    · obtain ⟨ys, ny, sy, ey⟩ := reach_sound l t nl h
      exact ⟨ys, ny, fun v hv => List.mem_cons_of_mem a (sy v hv), ey⟩
    · obtain ⟨ys, ny, sy, ey⟩ := reach_sound l (t - a) nl h
      refine ⟨a :: ys, List.nodup_cons.mpr ⟨fun m => an (sy a m), ny⟩, ?_, ?_⟩
      · intro v hv
        rcases List.mem_cons.mp hv with e | hv
        · rw [e]; simp
        · exact List.mem_cons_of_mem a (sy v hv)
      · rw [List.sum_cons, ey]; omega

theorem reach_complete : ∀ (ws ys : List Nat), ys.Nodup → (∀ v ∈ ys, v ∈ ws) →
    reach ws ys.sum = true
  | [], ys, _, sub => by
    cases ys with
    | nil => rfl
    | cons v t => exact absurd (sub v (by simp)) (by simp)
  | a::l, ys, ny, sub => by
    simp only [reach, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    by_cases ha : a ∈ ys
    · right
      have e := sum_erase a ys ha
      have sub' : ∀ v ∈ ys.erase a, v ∈ l := by
        intro v hv
        obtain ⟨ne, hv'⟩ := (List.Nodup.mem_erase_iff ny).mp hv
        rcases List.mem_cons.mp (sub v hv') with h | h
        · exact absurd h ne
        · exact h
      refine ⟨by omega, ?_⟩
      rw [show ys.sum - a = (ys.erase a).sum by omega]
      exact reach_complete l (ys.erase a) (ny.erase a) sub'
    · left
      apply reach_complete l ys ny
      intro v hv
      rcases List.mem_cons.mp (sub v hv) with h | h
      · exact absurd (h ▸ hv) ha
      · exact h

theorem from_iff {ws : List Nat} (nw : ws.Nodup) (t : Nat) : From ws t ↔ reach ws t = true := by
  constructor
  · intro h
    obtain ⟨ys, ny, sy, ey⟩ := h
    rw [← ey]; exact reach_complete ws ys ny sy
  · exact reach_sound ws t nw

/-- A miss certificate: `reach` false refutes `From` (no `Nodup` needed). -/
theorem not_from {ws : List Nat} {t : Nat} (h : reach ws t = false) : ¬ From ws t := by
  intro f
  obtain ⟨ys, ny, sy, ey⟩ := f
  have := reach_complete ws ys ny sy
  rw [ey, h] at this
  exact Bool.false_ne_true this

/-- A band of `From` facts from one Boolean check. -/
def rangeOK (ws : List Nat) (x y : Nat) : Bool :=
  (List.range (y + 1 - x)).all (fun i => reach ws (x + i))

theorem rangeOK_sound {ws : List Nat} {x y : Nat} (nw : ws.Nodup) (h : rangeOK ws x y = true) :
    ∀ q, x ≤ q → q ≤ y → From ws q := by
  intro q l u
  simp only [rangeOK, List.all_eq_true, List.mem_range] at h
  have t := h (q - x) (by omega)
  rw [show x + (q - x) = q by omega] at t
  exact reach_sound ws q nw t

/-! ### The stride split on window sums (disjointness from residues) -/

theorem smooth_pos {n : Nat} (h : Smooth n) : 0 < n := by
  induction h with
  | one => decide
  | two _ ih => omega
  | three _ ih => omega
  | five _ ih => omega

theorem smooth_mul {d : Nat} (hd : Smooth d) : ∀ {a : Nat}, Smooth a → Smooth (d*a) := by
  induction hd with
  | one => intro a ha; rw [Nat.one_mul]; exact ha
  | two _ ih => intro a ha; rw [Nat.add_mul]; exact Smooth.two (ih ha)
  | three _ ih => intro a ha; rw [Nat.add_mul, Nat.add_mul]; exact Smooth.three (ih ha)
  | five _ ih => intro a ha; rw [Nat.mul_assoc]; exact Smooth.five (ih ha)

theorem win_scale {P Q L d a : Nat} (sd : Smooth d) (h : Win P Q L a) : Win P Q (d*L) (d*a) := by
  obtain ⟨s, lo, hi⟩ := h
  refine ⟨smooth_mul sd s, Nat.mul_le_mul_left d lo, ?_⟩
  have e1 : Q*(d*a) = d*(Q*a) := Nat.mul_left_comm Q d a
  have e2 : P*(d*L) = d*(P*L) := Nat.mul_left_comm P d L
  rw [e1, e2]
  exact Nat.mul_le_mul_left d hi

/-- Stride split on window sums, any 5-smooth stride `d`: a sum `q` of window `L` and a sum `r`
of distinct members of window `d L` that are not multiples of `d` give the sum `d q + r` of
window `d L`.  For `d = 2` this is the doubling step of `Oct.extend`. -/
theorem scaleSums {P Q L d q r : Nat} (sd : Smooth d) (hq : Sums P Q L q) (es : List Nat)
    (hes : ∀ e ∈ es, Win P Q (d*L) e ∧ e % d ≠ 0) (hr : From es r) :
    Sums P Q (d*L) (d*q + r) := by
  obtain ⟨xs, nx, wx, ex⟩ := hq
  have D : Decomp d (xs.map (fun b => d*b) ++ es) xs es :=
    ⟨fun b hb => List.mem_append_left _ (List.mem_map.mpr ⟨b, hb, rfl⟩),
     fun e he => List.mem_append_right _ he,
     fun b _ hb => (hes _ hb).2 (Nat.mul_mod_right d b)⟩
  have f := split D ⟨xs, nx, fun a ha => ha, ex⟩ hr
  apply sumsOf _ f
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · obtain ⟨b, hb, rfl⟩ := List.mem_map.mp h
    exact win_scale sd (wx b hb)
  · exact (hes a h).1

/-- A band of window `L` and covering residue witnesses give a band of window `d L`. -/
theorem scaleBandCov {P Q L d x y : Nat} (sd : Smooth d) (hb : Band P Q L x y) (es : List Nat)
    (hes : ∀ e ∈ es, Win P Q (d*L) e ∧ e % d ≠ 0) {rs : List Nat} (hr : ∀ r ∈ rs, From es r)
    {lo hi : Nat} (cov : ∀ m, lo ≤ m → m ≤ hi → Covered d x y rs m) : Band P Q (d*L) lo hi := by
  intro m l u
  obtain ⟨r, mr, a, b, cong⟩ := cov m l u
  have le : r ≤ m := by omega
  have hd := smooth_pos sd
  have e := quot_spec le cong
  rw [← e]
  apply scaleSums sd _ es hes (hr r mr)
  apply hb
  · apply Nat.le_of_mul_le_mul_left _ hd; omega
  · apply Nat.le_of_mul_le_mul_left _ hd; omega

/-- One witness per class (`classOK`). -/
theorem scaleBand {P Q L d x y : Nat} (sd : Smooth d) (hb : Band P Q L x y) (es : List Nat)
    (hes : ∀ e ∈ es, Win P Q (d*L) e ∧ e % d ≠ 0) {rs : List Nat} (hr : ∀ r ∈ rs, From es r)
    {lo hi : Nat} (h : classOK d x y lo hi rs = true) : Band P Q (d*L) lo hi :=
  scaleBandCov sd hb es hes hr (fun _ l u => classOK_sound h l u)

/-- Chained witnesses per class (`classChain`). -/
theorem scaleBandChain {P Q L d x y : Nat} (sd : Smooth d) (hb : Band P Q L x y) (es : List Nat)
    (hes : ∀ e ∈ es, Win P Q (d*L) e ∧ e % d ≠ 0) {hs : List (List Nat)}
    (hr : ∀ r ∈ hs.flatten, From es r) {lo hi : Nat} (h : classChain d x y lo hi hs = true) :
    Band P Q (d*L) lo hi :=
  scaleBandCov sd hb es hes hr (fun _ l u => classChain_sound h l u)

/-- `windowCheck` with chained witnesses. -/
theorem windowChain {d : Nat} {ws bs es : List Nat} (D : Decomp d ws bs es) {x y : Nat}
    (base : ∀ q, x ≤ q → q ≤ y → From bs q) {hs : List (List Nat)}
    (hr : ∀ r ∈ hs.flatten, From es r) {lo hi : Nat} (h : classChain d x y lo hi hs = true) :
    ∀ m, lo ≤ m → m ≤ hi → From ws m :=
  fun _ l u => window D base hr (classChain_sound h l u)

/-! ### Canonical decomposition and a one-shot Boolean certificate -/

/-- Base of `ws` for stride `d`: its multiples of `d`, divided by `d`. -/
def baseOf (d : Nat) (ws : List Nat) : List Nat :=
  (ws.filter (fun a => a % d == 0)).map (fun a => a / d)
/-- Supplement of `ws` for stride `d`: its members that are not multiples of `d`. -/
def suppOf (d : Nat) (ws : List Nat) : List Nat := ws.filter (fun a => a % d != 0)

/-- The canonical split is a decomposition, for every list and every stride (even `d = 0`). -/
theorem canon {d : Nat} (ws : List Nat) : Decomp d ws (baseOf d ws) (suppOf d ws) := by
  refine ⟨?_, ?_, ?_⟩
  · intro b hb
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hb
    obtain ⟨m, z⟩ := List.mem_filter.mp ha
    have z' : a % d = 0 := by simpa using z
    rw [Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero z')]
    exact m
  · intro e he
    exact (List.mem_filter.mp he).1
  · intro b _ hb
    have := (List.mem_filter.mp hb).2
    simp [Nat.mul_mod_right] at this

theorem splitAux {d : Nat} (hd : 0 < d) : ∀ ys : List Nat, ys.Nodup →
    ((ys.filter (fun a => a % d == 0)).map (fun a => a / d)).Nodup ∧
    d * ((ys.filter (fun a => a % d == 0)).map (fun a => a / d)).sum
      + (ys.filter (fun a => a % d != 0)).sum = ys.sum
  | [], _ => by simp
  | a :: ys, nd => by
    obtain ⟨an, nys⟩ := List.nodup_cons.mp nd
    obtain ⟨n1, e⟩ := splitAux hd ys nys
    by_cases h : a % d = 0
    · have h1 : (a % d == 0) = true := by simp [h]
      have h2 : ¬ ((a % d != 0) = true) := by simp [h]
      have f1 : (a :: ys).filter (fun a => a % d == 0) = a :: ys.filter (fun a => a % d == 0) :=
        List.filter_cons_of_pos h1
      have f2 : (a :: ys).filter (fun a => a % d != 0) = ys.filter (fun a => a % d != 0) :=
        List.filter_cons_of_neg h2
      rw [f1, f2, List.map_cons, List.sum_cons, List.sum_cons]
      have ca : d * (a / d) = a := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h)
      refine ⟨List.nodup_cons.mpr ⟨?_, n1⟩, by rw [Nat.mul_add, ca]; omega⟩
      intro hm
      obtain ⟨b, hb, eb⟩ := List.mem_map.mp hm
      obtain ⟨bm, bz⟩ := List.mem_filter.mp hb
      have bz' : b % d = 0 := by simpa using bz
      have cb : d * (b / d) = b := Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero bz')
      apply an
      have : b = a := by rw [← cb, ← ca, eb]
      exact this ▸ bm
    · have h1 : ¬ ((a % d == 0) = true) := by simp [h]
      have h2 : (a % d != 0) = true := by simp [h]
      have f1 : (a :: ys).filter (fun a => a % d == 0) = ys.filter (fun a => a % d == 0) :=
        List.filter_cons_of_neg h1
      have f2 : (a :: ys).filter (fun a => a % d != 0) = a :: ys.filter (fun a => a % d != 0) :=
        List.filter_cons_of_pos h2
      rw [f1, f2, List.sum_cons, List.sum_cons]
      exact ⟨n1, by omega⟩

/-- The canonical split loses nothing (positive stride): every sum of distinct members of `ws`
is `d q + r` with `q` from the base and `r` from the supplement. -/
theorem split_complete {d : Nat} (hd : 0 < d) {ws : List Nat} {m : Nat} (h : From ws m) :
    ∃ q r, From (baseOf d ws) q ∧ From (suppOf d ws) r ∧ d*q + r = m := by
  obtain ⟨ys, ny, sy, ey⟩ := h
  obtain ⟨n1, e⟩ := splitAux hd ys ny
  refine ⟨_, _, ⟨_, n1, ?_, rfl⟩, ⟨_, ny.filter _, ?_, rfl⟩, by rw [e, ey]⟩
  · intro b hb
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hb
    obtain ⟨m', z⟩ := List.mem_filter.mp ha
    exact List.mem_map.mpr ⟨a, List.mem_filter.mpr ⟨sy a m', z⟩, rfl⟩
  · intro b hb
    obtain ⟨m', z⟩ := List.mem_filter.mp hb
    exact List.mem_filter.mpr ⟨sy b m', z⟩

/-- Exact characterisation (positive stride): `From ws m` iff some quotient/remainder witness. -/
theorem split_iff {d : Nat} (hd : 0 < d) (ws : List Nat) (m : Nat) :
    From ws m ↔ ∃ q r, From (baseOf d ws) q ∧ From (suppOf d ws) r ∧ d*q + r = m :=
  ⟨split_complete hd, fun ⟨_, _, hq, hr, e⟩ => fromQR (canon ws) e hq hr⟩

/-- Everything in one Boolean: nodup of the two parts, the base band `[x, y]` by search,
every residue witness by search, and the chained class check.  Only for small instances:
`rangeOK` enumerates the base band. -/
def certOK (d x y lo hi : Nat) (ws : List Nat) (hs : List (List Nat)) : Bool :=
  decide (baseOf d ws).Nodup && decide (suppOf d ws).Nodup && rangeOK (baseOf d ws) x y &&
    hs.flatten.all (reach (suppOf d ws)) && classChain d x y lo hi hs

theorem certOK_sound {d x y lo hi : Nat} {ws : List Nat} {hs : List (List Nat)}
    (h : certOK d x y lo hi ws hs = true) : ∀ m, lo ≤ m → m ≤ hi → From ws m := by
  simp only [certOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨n1, n2⟩, hb⟩, hr⟩, hc⟩ := h
  refine windowChain (canon ws) (rangeOK_sound n1 hb) ?_ hc
  intro r mr
  exact reach_sound _ r n2 (List.all_eq_true.mp hr r mr)

/-! ### Controls (tiny, explicit) -/

namespace Test
/-- Stride 3 (odd, not a power of two).  Base quotients 1..4, so base multiples 3, 6, 9, 12;
supplement 1, 2 gives the residues 1, 2 (and 0 from the empty sum). -/
def ws : List Nat := [1, 2, 3, 6, 9, 12]
def bs : List Nat := [1, 2, 3, 4]
def es : List Nat := [1, 2]

theorem D : Decomp 3 ws bs es := ⟨by decide, by decide, by decide⟩

theorem baseBand : ∀ q, 0 ≤ q → q ≤ 10 → From bs q :=
  rangeOK_sound (by decide) (by rfl)

theorem wits : ∀ r ∈ [0, 1, 2], From es r := by
  intro r hr
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl
  · exact from_zero es
  · exact reach_sound es 1 (by decide) (by rfl)
  · exact reach_sound es 2 (by decide) (by rfl)

/-- Positive control: every m in [2, 30] is a sum of distinct members of ws. -/
theorem positive : ∀ m, 2 ≤ m → m ≤ 30 → From ws m :=
  windowCheck D baseBand wits (by rfl)

/-- Independent cross-check of the same window by direct search. -/
theorem positive' : rangeOK ws 2 30 = true := by rfl

/-- One concrete quotient/remainder witness: 29 = 3 * 9 + 2. -/
theorem qr29 : From ws 29 :=
  fromQR D (q := 9) (r := 2) rfl (reach_sound bs 9 (by decide) (by rfl))
    (reach_sound es 2 (by decide) (by rfl))

/-- Failed control 1: without the residue-2 supplement the class check rejects, and
the window really has a miss (2 is not a sum of distinct members of [1, 3, 6, 9, 12]). -/
theorem failCheck : classOK 3 0 10 2 30 [0, 1] = false := by rfl
theorem failMiss : ¬ From [1, 3, 6, 9, 12] 2 := not_from (by rfl)

/-- Failed control 2: a base overlapping the supplement is not a decomposition. -/
theorem failDecomp : ¬ Decomp 2 [2] [1] [2] := fun h => h.disj 1 (by decide) (by decide)

/-- Disjointness cannot be dropped: base {2·1} and supplement {2} share the term 2,
q = 1 and r = 2 are fine, but 2·1 + 2 = 4 is not a sum of distinct members of [2]. -/
theorem disj_needed : ¬ ∀ (d : Nat) (ws bs es : List Nat) (q r : Nat),
    (∀ b ∈ bs, d*b ∈ ws) → (∀ e ∈ es, e ∈ ws) → From bs q → From es r → From ws (d*q + r) := by
  intro h
  have t := h 2 [2] [1] [2] 1 2 (by decide) (by decide)
    (reach_sound [1] 1 (by decide) (by rfl)) (reach_sound [2] 2 (by decide) (by rfl))
  exact not_from (ws := [2]) (t := 4) (by rfl) t

/-! Window-sum control, closed ratio 2/1: window [1, 2] = {1, 2} has band [0, 3];
stride 3 lands in window [3, 6] = {3, 4, 5, 6}, base {3, 6}, supplement {4, 5} (residues 1, 2). -/
theorem win1 : ∀ a ∈ [1, 2], Win 2 1 1 a := by
  intro a ha
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl
  · exact ⟨Smooth.one, by decide, by decide⟩
  · exact ⟨Smooth.two Smooth.one, by decide, by decide⟩

theorem band1 : Band 2 1 1 0 3 :=
  fun m l u => sumsOf win1 (rangeOK_sound (by decide) (by rfl) m l u)

theorem es3 : ∀ e ∈ [4, 5], Win 2 1 (3*1) e ∧ e % 3 ≠ 0 := by
  intro e he
  simp only [List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl
  · exact ⟨⟨Smooth.two (Smooth.two Smooth.one), by decide, by decide⟩, by decide⟩
  · exact ⟨⟨Smooth.five Smooth.one, by decide, by decide⟩, by decide⟩

theorem wits3 : ∀ r ∈ [0, 4, 5], From [4, 5] r := by
  intro r hr
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl
  · exact from_zero _
  · exact reach_sound _ 4 (by decide) (by rfl)
  · exact reach_sound _ 5 (by decide) (by rfl)

/-- Positive control on window sums: [5, 9] is a band of window 3. -/
theorem scaled : Band 2 1 (3*1) 5 9 :=
  scaleBand (Smooth.three Smooth.one) band1 [4, 5] es3 wits3 (by rfl)

/-- The class check is sufficient, not necessary: it rejects [5, 10] (class 0 tops out at
3·3 + 0 = 9), although 10 = 4 + 6 is a sum of window 3.  Only soundness is claimed. -/
theorem conservative : classOK 3 0 3 5 10 [0, 4, 5] = false ∧ rangeOK [3, 4, 5, 6] 5 10 = true :=
  ⟨by rfl, by rfl⟩

/-- Chained witnesses recover part of that loss: class 0 uses 0 then 9 = 4 + 5, giving [5, 13]. -/
theorem wits3' : ∀ r ∈ [[0, 9], [4], [5]].flatten, From [4, 5] r := by
  intro r hr
  simp only [List.flatten_cons, List.flatten_nil, List.cons_append, List.nil_append,
    List.append_nil, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · exact from_zero _
  · exact reach_sound _ 9 (by decide) (by rfl)
  · exact reach_sound _ 4 (by decide) (by rfl)
  · exact reach_sound _ 5 (by decide) (by rfl)

theorem scaledChain : Band 2 1 (3*1) 5 13 :=
  scaleBandChain (Smooth.three Smooth.one) band1 [4, 5] es3 wits3' (by rfl)

/-- Failed controls for the chain: one past the reach (14, class 2 needs 5 + 9 + 1 > 14, but
class 1 stops at 13), and a chain given in the wrong order. -/
theorem chainFail : classChain 3 0 3 5 14 [[0, 9], [4], [5]] = false ∧
    classChain 3 0 3 5 13 [[9, 0], [4], [5]] = false ∧
    classChain 3 0 3 5 13 [[0, 9], [4]] = false := ⟨by rfl, by rfl, by rfl⟩

/-- One-shot certificate, positive: the canonical stride-3 split of ws certifies [2, 30]. -/
theorem certPos : ∀ m, 2 ≤ m → m ≤ 30 → From ws m :=
  certOK_sound (d := 3) (x := 0) (y := 10) (hs := [[0], [1], [2]]) (by rfl)

/-- One-shot certificate, failed control: drop 2 from ws; witness 2 is no longer reachable
from the supplement [1], and the certificate is rejected (the window does miss 2). -/
theorem certFail : certOK 3 0 10 2 30 [1, 3, 6, 9, 12] [[0], [1], [2]] = false := by rfl
end Test

#print axioms split
#print axioms fromQR
#print axioms fromRes
#print axioms windowCheck
#print axioms from_iff
#print axioms not_from
#print axioms rangeOK_sound
#print axioms Test.positive
#print axioms Test.positive'
#print axioms Test.qr29
#print axioms Test.failCheck
#print axioms Test.failMiss
#print axioms Test.failDecomp
#print axioms Test.disj_needed
#print axioms scaleSums
#print axioms scaleBand
#print axioms Test.scaled
#print axioms Test.conservative
#print axioms windowChain
#print axioms scaleBandChain
#print axioms Test.scaledChain
#print axioms Test.chainFail
#print axioms canon
#print axioms split_iff
#print axioms certOK_sound
#print axioms Test.certPos
#print axioms Test.certFail
end Oct
