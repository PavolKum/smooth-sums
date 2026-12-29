import Tiles
import FirstFailure
import Reject

/- Tiled coverage for 6/5. The extra unit e distinguishes ≤ (0) from < (1).
   Import the full 7/6 proof only at the final join. -/
set_option autoImplicit false
set_option maxHeartbeats 3200000
namespace Oct.Six
open Ribbon

abbrev start (e : Nat) := if e = 1 then 456252876 else 261669009
abbrev stop (e : Nat) := if e = 1 then 11880262288 else 456252877

def Goal (e m : Nat) : Prop :=
  start e < m → m < stop e → (e = 1 → Join.ByClass 456252876 m) → Reject.Fits 6 5 e m
def Span (e x y : Nat) : Prop := ∀ m, x ≤ m → m < y → Goal e m

variable {e : Nat}

theorem merge {a b c d : Nat} (over : c ≤ b) (x : Span e a b) (y : Span e c d) :
    Span e a d := by
  intro m l u
  by_cases z : m < b
  · exact x m l z
  · exact y m (by omega) u

abbrev Window := Nat × List Nat
def ok (e : Nat) (g : Window) : Bool :=
  g.2.all (fun a => mark 80 a && decide (g.1 ≤ a) && decide (5*a + e ≤ 6*g.1))

theorem valid {g : Window} {m : Nat} (h : ok e g = true) (fromG : From g.2 m) (pos : 0 < m) :
    Reject.Fits 6 5 e m := by
  obtain ⟨xs,nd,sub,s⟩ := fromG
  have good (a : Nat) (ha : a ∈ xs) :
      Smooth a ∧ g.1 ≤ a ∧ 5*a + e ≤ 6*g.1 := by
    have w := List.all_eq_true.mp h a (sub a ha)
    simp only [Bool.and_eq_true,decide_eq_true_eq] at w
    exact ⟨marked w.1.1,w.1.2,w.2⟩
  refine ⟨xs, ?_, nd, s, fun v hv => Join.triple_of_smooth (good v hv).1, ?_⟩
  · intro emp; subst xs; simp at s; omega
  · intro u hu v hv
    exact Nat.le_trans (good u hu).2.2 (Nat.mul_le_mul_left 6 (good v hv).2.1)

structure Stock (e d : Nat) where
  g : Window
  valid : ok e g = true
  entry : Entry [g] d

def skip (e d q r : Nat) : Bool :=
  let m := d*q+r
  decide (e=1) && (decide (2*456252876 < m ∧ 2 ∣ d ∧ 2 ∣ r) ||
    decide (3*456252876 < m ∧ 3 ∣ d ∧ 3 ∣ r) ||
    decide (5*456252876 < m ∧ 5 ∣ d ∧ 5 ∣ r))

theorem need {d q r i : Nat} (bound : e=1 → Join.ByClass 456252876 (d*(q+i)+r)) :
    skip e d q r = false := by
  have w : d*q+r ≤ d*(q+i)+r := Nat.add_le_add_right (Nat.mul_le_mul_left d (by omega)) _
  have f (p : Nat) (hd : p ∣ d) (hr : p ∣ r) : (d*(q+i)+r)%p=0 :=
    Nat.mod_eq_zero_of_dvd (Nat.dvd_add (Nat.dvd_trans hd (Nat.dvd_mul_right _ _)) hr)
  cases y : skip e d q r
  · rfl
  simp only [skip,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at y
  have a := (Join.partition _ _).mpr (bound y.1)
  unfold Join.Needed at a
  rcases y.2 with ((⟨_,u,v⟩|⟨_,u,v⟩)|⟨_,u,v⟩)
  · have := f 2 u v;omega
  · have := f 3 u v;omega
  · have := f 5 u v;omega

def direct (e d q r : Nat) (g : Window) : Nat :=
  let s := g.2.sum
  if ok e g && decide g.2.Nodup && (s%d == r) && decide (q ≤ s/d) then
    1 <<< (s/d-q)
  else 0

theorem direct_sound {d q r i : Nat} {g : Window} (h : (direct e d q r g).testBit i = true) :
    Goal e (d*(q+i)+r) := by
  simp only [direct] at h
  split at h
  · rename_i guard
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at guard
    obtain ⟨⟨⟨o,nd⟩,eqr⟩,lo⟩ := guard
    rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow,decide_eq_true_eq] at h
    have eq : d*(q+i)+r = g.2.sum := by
      rw [show q+i=g.2.sum/d by omega,← eqr,Nat.div_add_mod]
    rw [eq]
    exact fun pos _ _ => valid o ⟨_,nd,fun _ a => a,rfl⟩ (by omega)
  · simp at h

abbrev Extras (e d : Nat) := List (Stock e d × List Nat)
def unionBits {d : Nat} (q r : Nat) (xs : Extras e d) :=
  unite (fun p => unite (p.1.entry.shift r q) p.2) xs

theorem union_sound {d q r i : Nat} {xs : Extras e d} (h : (unionBits q r xs).testBit i = true) :
    Goal e (d*(q+i)+r) := by
  obtain ⟨p,_,u⟩ := unite_bit h
  obtain ⟨k,_,v⟩ := unite_bit u
  obtain ⟨g,mem,proof⟩ := shift_sound v
  rw [List.mem_singleton] at mem
  subst g
  exact fun pos _ _ => valid p.1.valid proof (by omega)

-- At most one partial row at either end. Neither may hide an in-range target.
def low (e d q r : Nat) : Nat := if d*q+r ≤ start e then 1 else 0
def high (e d q n r : Nat) : Nat := if stop e ≤ d*(q+(n-1))+r then 1 <<< (n-1) else 0

abbrev Job (e d : Nat) := Extras e d × List Window
def pass {d : Nat} (q n r : Nat) (job : Job e d) : Bool :=
  skip e d q r ||
    (((unionBits q r job.1 ||| unite (direct e d q r) job.2 ||| low e d q r |||
       high e d q n r) &&& mask n) == mask n)

theorem pass_sound {d q n r i : Nat} {job : Job e d} (h : pass q n r job = true) (hi : i < n) :
    Goal e (d*(q+i)+r) := by
  intro pos upper a
  rw [pass,need a,Bool.false_or] at h
  have b := filled (beq_iff_eq.mp h) hi
  simp only [Nat.testBit_or,Bool.or_eq_true] at b
  rcases b with ((w|w)|w)|w
  · exact union_sound w pos upper a
  · obtain ⟨g,_,wb⟩ := unite_bit w
    exact direct_sound wb pos upper a
  · unfold low at w
    split at w
    · change (2^0 : Nat).testBit i = true at w
      rw [Nat.testBit_two_pow,decide_eq_true_eq] at w
      rw [show i=0 by omega,Nat.add_zero] at pos;omega
    · simp at w
  · unfold high at w
    split at w
    · rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow,decide_eq_true_eq] at w
      rw [show i=n-1 by omega] at upper;omega
    · simp at w

def run {d : Nat} (q n : Nat) : Nat → List (Job e d) → Bool
  | _, [] => true
  | r, p::ps => pass q n r p && run q n (r+1) ps

def Rect (e d q n a b : Nat) : Prop :=
  ∀ r, a ≤ r → r < b → ∀ i, i < n → Goal e (d*(q+i)+r)

theorem block {d q n a b : Nat} {ps : List (Job e d)}
    (len : a+ps.length=b) (h : run q n a ps = true) : Rect e d q n a b := by
  induction ps generalizing a with
  | nil =>
    intro r hr hr'
    simp only [List.length_nil,Nat.add_zero] at len;omega
  | cons p ps ih =>
    rw [run,Bool.and_eq_true] at h
    intro r hr hr' i hi
    by_cases he : r=a
    · subst r; exact pass_sound h.1 hi
    · rw [List.length_cons] at len
      exact ih (a:=a+1) (by omega) h.2 r (by omega) hr' i hi

theorem glue {a b c q n d : Nat} (x : Rect e d q n a b) (y : Rect e d q n b c) :
    Rect e d q n a c := by
  intro r l h
  by_cases hr : r < b
  · exact x r l hr
  · exact y r (by omega) h

theorem consecutive {q n d : Nat} (hd : 0 < d) (h : Rect e d q n 0 d) :
    Span e (d*q) (d*(q+n)) := by
  intro m lo hi
  have l : q ≤ m/d := (Nat.le_div_iff_mul_le hd).mpr (by rwa [Nat.mul_comm])
  have u : m/d < q+n := (Nat.div_lt_iff_lt_mul hd).mpr (by rwa [Nat.mul_comm])
  have z := h (m%d) (Nat.zero_le _) (Nat.mod_lt _ hd) (m/d-q) (by omega)
  rwa [Nat.add_sub_of_le l,Nat.div_add_mod] at z

example : skip 1 2 456252876 0 = false := by decide +kernel
example : skip 1 2 456252877 0 = true := by decide +kernel
example : skip 0 2 456252877 0 = false := by decide +kernel
example : direct 1 1 11 0 (5,[5,6]) = 0 := by decide +kernel
example : direct 0 1 11 0 (5,[5,6]) = 1 := by decide +kernel
example : direct 0 1 12 0 (6,[6,6]) = 0 := by decide +kernel
example : direct 0 1 13 0 (6,[6,7]) = 0 := by decide +kernel
example : high 0 1 456252876 1 0 = 0 := by decide +kernel
example : high 0 1 456252877 1 0 = 1 := by decide +kernel
example : high 1 1 11880262287 1 0 = 0 := by decide +kernel
example : high 1 1 11880262288 1 0 = 1 := by decide +kernel
example : low 0 1 261669009 0 = 1 := by decide +kernel
example : low 0 1 261669010 0 = 0 := by decide +kernel
example : low 1 1 456252876 0 = 1 := by decide +kernel
example : low 1 1 456252877 0 = 0 := by decide +kernel
#print axioms valid
#print axioms block
#print axioms consecutive
end Oct.Six
