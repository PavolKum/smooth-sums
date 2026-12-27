import Seg
import Base54
set_option autoImplicit false
/-! Union of windows using the residue classes in Seg.lean. -/
namespace Seg
open Close (Smooth Weak mark marked)

/-- smallest term, base list after j halvings, odd terms per level (`levels`) -/
abbrev Win := Nat × List Nat × List (List Nat)

def orW (r : Nat) : List Win → Nat
 | [] => 0
 | p::ps => cls p.2.1 p.2.2 r ||| orW r ps

theorem orW_bit {r q : Nat} : ∀ {ws : List Win}, (orW r ws).testBit q = true →
    ∃ p ∈ ws, (cls p.2.1 p.2.2 r).testBit q = true
  | [], h => by simp [orW] at h
  | p :: ps, h => by
    rw [orW, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨p, by simp, h⟩
    · obtain ⟨u, hu, t⟩ := orW_bit h
      exact ⟨u, List.mem_cons_of_mem p hu, t⟩

/-- class r of the slab: every q with lo ≤ 2^j q + r ≤ hi is present in some window -/
def ClassU (j : Nat) (ws : List Win) (lo hi r : Nat) : Prop :=
  fills (orW r ws) ((lo+(2^j-1)-r)/2^j) ((hi-r)/2^j)
instance (j ws l h r) : Decidable (ClassU j ws l h r) := by unfold ClassU; infer_instance

/-- one window is legal: `good`, depth j, and every term 5-smooth inside [a, 5a/4] -/
def okW (j : Nat) (p : Win) : Bool :=
  good p.2.1 p.2.2 && (p.2.2.length == j &&
    (flat p.2.1 p.2.2).all (fun v => mark 60 v && (Nat.ble p.1 v && Nat.ble (4*v) (5*p.1))))
def OkW (j : Nat) (p : Win) : Prop :=
  good p.2.1 p.2.2 = true ∧ p.2.2.length = j ∧
    ∀ v ∈ flat p.2.1 p.2.2, Smooth v ∧ p.1 ≤ v ∧ 4*v ≤ 5*p.1
theorem okOf {j : Nat} {p : Win} (h : okW j p = true) : OkW j p := by
  simp only [okW, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at h
  obtain ⟨g, l, a⟩ := h
  refine ⟨g, l, ?_⟩
  intro v hv
  obtain ⟨sm, lo, hi⟩ := a v hv
  exact ⟨marked sm, Nat.le_of_ble_eq_true lo, Nat.le_of_ble_eq_true hi⟩

def AllOk (j : Nat) : List Win → Prop
 | [] => True
 | p::ps => OkW j p ∧ AllOk j ps
theorem allOkMem {j : Nat} : ∀ {ws : List Win}, AllOk j ws → ∀ p ∈ ws, OkW j p
  | [], _, p, hp => by simp at hp
  | u :: ws, h, p, hp => by
    rcases List.mem_cons.mp hp with rfl | t
    · exact h.1
    · exact allOkMem h.2 p t

/-- which residues a slab has to check -/
def Sel (odd : Bool) (r : Nat) : Prop := odd = false ∨ r % 2 = 1
def UptoU (j : Nat) (ws : List Win) (lo hi : Nat) (odd : Bool) (k : Nat) : Prop :=
  ∀ r, r < k → Sel odd r → ClassU j ws lo hi r
theorem uptoU0 {j ws l h o} : UptoU j ws l h o 0 := fun _ h => absurd h (Nat.not_lt_zero _)
theorem stepU {j ws l h o k} (u : UptoU j ws l h o k) (c : ClassU j ws l h k) :
    UptoU j ws l h o (k+1) := by
  intro r hr s
  by_cases e : r = k
  · rw [e]; exact c
  · exact u r (by omega) s
theorem skipU {j ws l h k} (u : UptoU j ws l h true k) (ev : k % 2 = 0) :
    UptoU j ws l h true (k+1) := by
  intro r hr s
  by_cases e : r = k
  · subst e
    rcases s with s | s
    · exact absurd s (by decide)
    · omega
  · exact u r (by omega) s

/-- The union lemma: a fully checked slab gives a representation for every selected m in it. -/
theorem slabCov {j : Nat} {ws : List Win} {lo hi : Nat} {odd : Bool}
    (ok : AllOk j ws) (u : UptoU j ws lo hi odd (2^j)) (m : Nat) (a : lo ≤ m) (b : m ≤ hi)
    (s : Sel odd (m % 2^j)) : Weak m 5 4 := by
  have pos : 0 < 2^j := Nat.two_pow_pos _
  have lt := Nat.mod_lt m pos
  have dm := Nat.div_add_mod m (2^j)
  have c := u _ lt s
  have t : (orW (m%2^j) ws).testBit (m/2^j) = true := by
    apply filled c
    · rw [Nat.div_le_iff_le_mul_add_pred pos]
      generalize 2^j*(m/2^j) = z at *; omega
    · rw [Nat.le_div_iff_mul_le pos,Nat.mul_comm]
      generalize 2^j*(m/2^j) = z at *; omega
  obtain ⟨p, hp, tp⟩ := orW_bit t
  obtain ⟨g, len, val⟩ := allOkMem ok p hp
  have lt' : m % 2^j < 2^p.2.2.length := by rw [len]; exact lt
  obtain ⟨xs, nd, mem, e⟩ := cls_sound g lt' tp
  rw [len, dm] at e
  refine ⟨xs, nd, e, fun v hv => (val v (mem v hv)).1, ?_⟩
  intro x hx y hy
  have := (val x (mem x hx)).2.2
  have := (val y (mem y hy)).2.1
  omega

/-- the residue of an odd number is odd (j ≥ 1) -/
theorem selOdd {j m : Nat} (hj : 0 < j) (h : m % 2 = 1) : Sel true (m % 2^j) := by
  right
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hj)
  have d : 2 ∣ 2^(k+1) := ⟨2^k, by rw [Nat.pow_succ, Nat.mul_comm]⟩
  rw [Nat.mod_mod_of_dvd m d]
  exact h

/-- doubling every term keeps a representation legal -/
theorem weakDouble {m : Nat} (h : Weak m 5 4) : Weak (m+m) 5 4 := by
  obtain ⟨xs, nd, s, sm, r⟩ := h
  refine ⟨xs.map (fun v => v+v), ?_, ?_, ?_, ?_⟩
  · apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {a b} h => by omega) nd
  · rw [Close.twiceSum, s]
  · intro v hv
    obtain ⟨u, _, rfl⟩ := List.mem_map.mp hv
    exact .two (sm u ‹_›)
  · intro u hu v hv
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hu
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
    have := r a ha b hb
    omega

/-- a single window covered by `Covers`, turned into representations -/
theorem weakOfHas {w : List Nat} {a m : Nat}
    (val : w.all (fun v => mark 60 v && (Nat.ble a v && Nat.ble (4*v) (5*a))) = true)
    (h : Has w m) : Weak m 5 4 := by
  obtain ⟨ys, nd, mem, e⟩ := h
  have v : ∀ x ∈ ys, Smooth x ∧ a ≤ x ∧ 4*x ≤ 5*a := by
    intro x hx
    have t := List.all_eq_true.mp val x (mem x hx)
    simp only [Bool.and_eq_true] at t
    exact ⟨marked t.1, Nat.le_of_ble_eq_true t.2.1, Nat.le_of_ble_eq_true t.2.2⟩
  refine ⟨ys, nd, e, fun x hx => (v x hx).1, ?_⟩
  intro x hx y hy
  have := (v x hx).2.2
  have := (v y hy).2.1
  omega
#print axioms slabCov
#print axioms weakDouble
end Seg
