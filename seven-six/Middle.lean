import Tiles
import FirstFailure
set_option autoImplicit false
set_option maxHeartbeats 3200000
namespace Oct.Bridge
open Ribbon

abbrev start := 11880262287
def Goal (m : Nat) : Prop := start < m → Join.ByClass start m → Rep 7 6 m
def Span (x y : Nat) : Prop := ∀ m, x ≤ m → m < y → Goal m

theorem done (h : Span (start+1) 365897128500) : Join.Middle start :=
  Join.reduction (fun m lo hi => h m lo hi lo)

theorem merge {a b c d : Nat} (over : c ≤ b) (x : Span a b) (y : Span c d) : Span a d := by
  intro m l u
  by_cases z : m < b
  · exact x m l z
  · exact y m (by omega) u

abbrev Window := Nat × List Nat
def ok (g : Window) : Bool :=
  g.2.all (fun a => mark 80 a && decide (g.1 ≤ a) && decide (6*a ≤ 7*g.1))

theorem valid {g : Window} {m : Nat} (h : ok g = true) (fromG : From g.2 m) (pos : 0 < m) :
    Rep 7 6 m := by
  apply legal (L:=g.1) _ pos
  refine sumsOf ?_ fromG
  intro a ha
  have good := List.all_eq_true.mp h a ha
  simp only [Bool.and_eq_true,decide_eq_true_eq] at good
  exact ⟨marked good.1.1,good.1.2,good.2⟩

structure Stock (d : Nat) where
  g : Window
  valid : ok g = true
  e : Entry [g] d

def skip (d q r : Nat) : Bool :=
  let m := d*q+r
  decide (2*start < m ∧ 2 ∣ d ∧ 2 ∣ r) ||
  decide (3*start < m ∧ 3 ∣ d ∧ 3 ∣ r) ||
  decide (5*start < m ∧ 5 ∣ d ∧ 5 ∣ r)

theorem need {d q r i : Nat} (bound : Join.ByClass start (d*(q+i)+r)) : skip d q r = false := by
  have a := (Join.partition _ _).mpr bound
  unfold Join.Needed at a
  have w : d*q+r ≤ d*(q+i)+r := Nat.add_le_add_right (Nat.mul_le_mul_left d (by omega)) _
  have f (p : Nat) (hd : p ∣ d) (hr : p ∣ r) : (d*(q+i)+r)%p=0 :=
    Nat.mod_eq_zero_of_dvd (Nat.dvd_add (Nat.dvd_trans hd (Nat.dvd_mul_right _ _)) hr)
  cases y : skip d q r
  · rfl
  simp only [skip,Bool.or_eq_true,decide_eq_true_eq] at y
  rcases y with ((⟨_,u,v⟩|⟨_,u,v⟩)|⟨_,u,v⟩)
  · have := f 2 u v;omega
  · have := f 3 u v;omega
  · have := f 5 u v;omega

def direct (d q r : Nat) (g : Window) : Nat :=
  let s := g.2.sum
  if ok g && decide g.2.Nodup && (s%d == r) && decide (q ≤ s/d) then
    1 <<< (s/d-q)
  else 0

theorem direct_sound {d q r i : Nat} {g : Window} (h : (direct d q r g).testBit i = true) :
    Goal (d*(q+i)+r) := by
  simp only [direct] at h
  split at h
  · rename_i guard
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at guard
    obtain ⟨⟨⟨o,nd⟩,e⟩,lo⟩ := guard
    rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow,decide_eq_true_eq] at h
    have eq : d*(q+i)+r = g.2.sum := by
      rw [show q+i=g.2.sum/d by omega,← e,Nat.div_add_mod]
    rw [eq]
    exact fun pos _ => valid o ⟨_,nd,fun _ a => a,rfl⟩ (by omega)
  · simp at h

abbrev Extras (d : Nat) := List (Stock d × List Nat)
def unionBits {d : Nat} (q r : Nat) (xs : Extras d) :=
  unite (fun p => unite (p.1.e.shift r q) p.2) xs

theorem union_sound {d q r i : Nat} {xs : Extras d} (h : (unionBits q r xs).testBit i = true) :
    Goal (d*(q+i)+r) := by
  obtain ⟨p,_,u⟩ := unite_bit h
  obtain ⟨k,_,v⟩ := unite_bit u
  obtain ⟨g,mem,proof⟩ := shift_sound v
  rw [List.mem_singleton] at mem
  subst g
  exact fun pos _ => valid p.1.valid proof (by omega)

def low (d q r : Nat) : Nat := if d*q+r ≤ start then 1 else 0

abbrev Job (d : Nat) := Extras d × List Window
def pass {d : Nat} (q n r : Nat) (job : Job d) : Bool :=
  skip d q r ||
    (((unionBits q r job.1 ||| unite (direct d q r) job.2 ||| low d q r) &&& mask n) == mask n)

theorem pass_sound {d q n r i : Nat} {job : Job d} (h : pass q n r job = true) (hi : i < n) :
    Goal (d*(q+i)+r) := by
  intro pos a
  rw [pass,need a,Bool.false_or] at h
  have b := filled (beq_iff_eq.mp h) hi
  simp only [Nat.testBit_or,Bool.or_eq_true] at b
  rcases b with (w|w)|w
  · exact union_sound w pos a
  · obtain ⟨g,_,wb⟩ := unite_bit w
    exact direct_sound wb pos a
  · unfold low at w
    split at w
    · change (2^0 : Nat).testBit i = true at w
      rw [Nat.testBit_two_pow,decide_eq_true_eq] at w
      rw [show i=0 by omega,Nat.add_zero] at pos;omega
    · simp at w

def run {d : Nat} (q n : Nat) : Nat → List (Job d) → Bool
  | _, [] => true
  | r, p::ps => pass q n r p && run q n (r+1) ps

def Rect (d q n a b : Nat) : Prop :=
  ∀ r, a ≤ r → r < b → ∀ i, i < n → Goal (d*(q+i)+r)

theorem block {d q n a b : Nat} {ps : List (Job d)}
    (len : a+ps.length=b) (h : run q n a ps = true) : Rect d q n a b := by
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

theorem glue {a b c q n d : Nat} (x : Rect d q n a b) (y : Rect d q n b c) :
    Rect d q n a c := by
  intro r l h
  by_cases hr : r < b
  · exact x r l hr
  · exact y r (by omega) h

theorem consecutive {q n d : Nat} (hd : 0 < d) (h : Rect d q n 0 d) :
    Span (d*q) (d*(q+n)) := by
  intro m lo hi
  have l : q ≤ m/d := (Nat.le_div_iff_mul_le hd).mpr (by rwa [Nat.mul_comm])
  have u : m/d < q+n := (Nat.div_lt_iff_lt_mul hd).mpr (by rwa [Nat.mul_comm])
  have z := h (m%d) (Nat.zero_le _) (Nat.mod_lt _ hd) (m/d-q) (by omega)
  rwa [Nat.add_sub_of_le l,Nat.div_add_mod] at z

example : skip 2 start 0 = false := by decide +kernel
example : skip 2 (start+1) 0 = true := by decide +kernel
example : direct 1 7 0 (3,[3,4]) = 0 := by decide +kernel
example : direct 1 12 0 (6,[6,6]) = 0 := by decide +kernel
example : direct 1 69 0 (20,[20,24,25]) = 0 := by decide +kernel
example : direct 1 1354 0 (625,[625,729]) = 1 := by decide +kernel

#print axioms valid
#print axioms block
#print axioms consecutive
#print axioms done
end Oct.Bridge
