import Join
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
open Oct

def Allowed (s t : Nat) : Prop :=
  (6*s ≤ 7*t → 625*s ≤ 729*t) ∧
  (s ≤ 11880262287 → t ≤ 11880262287 → 4096000*s < 4782969*t → 6*s ≤ 7*t)

def passes (s t : Nat) : Bool :=
  (decide (7*t < 6*s) || decide (625*s ≤ 729*t)) &&
  (decide (11880262287 < s) || decide (11880262287 < t) ||
   decide (4782969*t ≤ 4096000*s) || decide (6*s ≤ 7*t))
def both (s t : Nat) : Bool := passes s t && passes t s

def cell (i j k : Nat) : Bool :=
  let a := 2^i
  let b := 3^j
  let c := 5^k
  both (a*b*c) 1 && both (a*b) c && both (a*c) b && both a (b*c)

/- Check one binary exponent at a time to keep the kernel below the memory cap. -/
theorem row0 : ∀ j, j < 25 → ∀ k, k < 17 → cell 0 j k = true := by decide +kernel
theorem row1 : ∀ j, j < 25 → ∀ k, k < 17 → cell 1 j k = true := by decide +kernel
theorem row2 : ∀ j, j < 25 → ∀ k, k < 17 → cell 2 j k = true := by decide +kernel
theorem row3 : ∀ j, j < 25 → ∀ k, k < 17 → cell 3 j k = true := by decide +kernel
theorem row4 : ∀ j, j < 25 → ∀ k, k < 17 → cell 4 j k = true := by decide +kernel
theorem row5 : ∀ j, j < 25 → ∀ k, k < 17 → cell 5 j k = true := by decide +kernel
theorem row6 : ∀ j, j < 25 → ∀ k, k < 17 → cell 6 j k = true := by decide +kernel
theorem row7 : ∀ j, j < 25 → ∀ k, k < 17 → cell 7 j k = true := by decide +kernel
theorem row8 : ∀ j, j < 25 → ∀ k, k < 17 → cell 8 j k = true := by decide +kernel
theorem row9 : ∀ j, j < 25 → ∀ k, k < 17 → cell 9 j k = true := by decide +kernel
theorem row10 : ∀ j, j < 25 → ∀ k, k < 17 → cell 10 j k = true := by decide +kernel
theorem row11 : ∀ j, j < 25 → ∀ k, k < 17 → cell 11 j k = true := by decide +kernel
theorem row12 : ∀ j, j < 25 → ∀ k, k < 17 → cell 12 j k = true := by decide +kernel
theorem row13 : ∀ j, j < 25 → ∀ k, k < 17 → cell 13 j k = true := by decide +kernel
theorem row14 : ∀ j, j < 25 → ∀ k, k < 17 → cell 14 j k = true := by decide +kernel
theorem row15 : ∀ j, j < 25 → ∀ k, k < 17 → cell 15 j k = true := by decide +kernel
theorem row16 : ∀ j, j < 25 → ∀ k, k < 17 → cell 16 j k = true := by decide +kernel
theorem row17 : ∀ j, j < 25 → ∀ k, k < 17 → cell 17 j k = true := by decide +kernel
theorem row18 : ∀ j, j < 25 → ∀ k, k < 17 → cell 18 j k = true := by decide +kernel
theorem row19 : ∀ j, j < 25 → ∀ k, k < 17 → cell 19 j k = true := by decide +kernel
theorem row20 : ∀ j, j < 25 → ∀ k, k < 17 → cell 20 j k = true := by decide +kernel
theorem row21 : ∀ j, j < 25 → ∀ k, k < 17 → cell 21 j k = true := by decide +kernel
theorem row22 : ∀ j, j < 25 → ∀ k, k < 17 → cell 22 j k = true := by decide +kernel
theorem row23 : ∀ j, j < 25 → ∀ k, k < 17 → cell 23 j k = true := by decide +kernel
theorem row24 : ∀ j, j < 25 → ∀ k, k < 17 → cell 24 j k = true := by decide +kernel
theorem row25 : ∀ j, j < 25 → ∀ k, k < 17 → cell 25 j k = true := by decide +kernel
theorem row26 : ∀ j, j < 25 → ∀ k, k < 17 → cell 26 j k = true := by decide +kernel
theorem row27 : ∀ j, j < 25 → ∀ k, k < 17 → cell 27 j k = true := by decide +kernel
theorem row28 : ∀ j, j < 25 → ∀ k, k < 17 → cell 28 j k = true := by decide +kernel
theorem row29 : ∀ j, j < 25 → ∀ k, k < 17 → cell 29 j k = true := by decide +kernel
theorem row30 : ∀ j, j < 25 → ∀ k, k < 17 → cell 30 j k = true := by decide +kernel
theorem row31 : ∀ j, j < 25 → ∀ k, k < 17 → cell 31 j k = true := by decide +kernel
theorem row32 : ∀ j, j < 25 → ∀ k, k < 17 → cell 32 j k = true := by decide +kernel
theorem row33 : ∀ j, j < 25 → ∀ k, k < 17 → cell 33 j k = true := by decide +kernel
theorem row34 : ∀ j, j < 25 → ∀ k, k < 17 → cell 34 j k = true := by decide +kernel
theorem row35 : ∀ j, j < 25 → ∀ k, k < 17 → cell 35 j k = true := by decide +kernel
theorem row36 : ∀ j, j < 25 → ∀ k, k < 17 → cell 36 j k = true := by decide +kernel
theorem row37 : ∀ j, j < 25 → ∀ k, k < 17 → cell 37 j k = true := by decide +kernel
theorem row38 : ∀ j, j < 25 → ∀ k, k < 17 → cell 38 j k = true := by decide +kernel

theorem finite : ∀ i, i < 39 → ∀ j, j < 25 → ∀ k, k < 17 → cell i j k = true := by
  intro i hi
  have values : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨ i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 ∨ i = 28 ∨ i = 29 ∨ i = 30 ∨ i = 31 ∨ i = 32 ∨ i = 33 ∨ i = 34 ∨ i = 35 ∨ i = 36 ∨ i = 37 ∨ i = 38 := by omega
  rcases values with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row0
  · exact row1
  · exact row2
  · exact row3
  · exact row4
  · exact row5
  · exact row6
  · exact row7
  · exact row8
  · exact row9
  · exact row10
  · exact row11
  · exact row12
  · exact row13
  · exact row14
  · exact row15
  · exact row16
  · exact row17
  · exact row18
  · exact row19
  · exact row20
  · exact row21
  · exact row22
  · exact row23
  · exact row24
  · exact row25
  · exact row26
  · exact row27
  · exact row28
  · exact row29
  · exact row30
  · exact row31
  · exact row32
  · exact row33
  · exact row34
  · exact row35
  · exact row36
  · exact row37
  · exact row38

theorem factor {p : Nat} (hp : 0 < p) (x y : Nat) :
    ∃ z, 0 < z ∧ ∃ i, i ≤ max x y ∧
      ((p^x = z*p^i ∧ p^y = z) ∨ (p^x = z ∧ p^y = z*p^i)) := by
  by_cases e : y ≤ x
  · refine ⟨p^y, Nat.pow_pos hp, x-y, by omega, Or.inl ⟨?_,rfl⟩⟩
    rw [← Nat.pow_add, show y+(x-y)=x by omega]
  · refine ⟨p^x, Nat.pow_pos hp, y-x, by omega, Or.inr ⟨rfl,?_⟩⟩
    rw [← Nat.pow_add, show x+(y-x)=y by omega]

theorem size {i j k : Nat} (small : 2^i*3^j*5^k < 365897128500) :
    i < 39 ∧ j < 25 ∧ k < 17 := by
  have a : 0 < 2^i := Nat.pow_pos (by decide)
  have b : 0 < 3^j := Nat.pow_pos (by decide)
  have c : 0 < 5^k := Nat.pow_pos (by decide)
  have ab := Nat.mul_pos a b
  have i1 := Nat.le_mul_of_pos_right (2^i) b
  have j1 := Nat.le_mul_of_pos_left (3^j) a
  have k1 := Nat.le_mul_of_pos_left (5^k) ab
  have ij := Nat.le_mul_of_pos_right (2^i*3^j) c
  refine ⟨?_,?_,?_⟩
  · by_cases s : i < 39
    · exact s
    have t : 2^39 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · by_cases s : j < 25
    · exact s
    have t : 3^25 ≤ 3^j := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · by_cases s : k < 17
    · exact s
    have t : 5^17 ≤ 5^k := Nat.pow_le_pow_right (by decide) (by omega)
    omega

theorem multiply {s t : Nat} (test : passes s t = true) {m : Nat} (pos : 0 < m) :
    Allowed (m*s) (m*t) := by
  simp only [passes,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at test
  constructor
  · intro h
    rw [Nat.mul_left_comm 6, Nat.mul_left_comm 7] at h
    have := Nat.le_of_mul_le_mul_left h pos
    rw [Nat.mul_left_comm 625,Nat.mul_left_comm 729]
    exact Nat.mul_le_mul_left m (by omega)
  · intro a b h
    have hs := Nat.le_mul_of_pos_left s pos
    have ht := Nat.le_mul_of_pos_left t pos
    rw [Nat.mul_left_comm 4096000, Nat.mul_left_comm 4782969] at h
    have := Nat.lt_of_mul_lt_mul_left h
    rw [Nat.mul_left_comm 6,Nat.mul_left_comm 7]
    exact Nat.mul_le_mul_left m (by omega)

theorem move {s t m a b : Nat} (test : passes s t = true) (pos : 0 < m)
    (left : a=m*s) (right : b=m*t) : Allowed a b := by
  rw [left,right]
  exact multiply test pos

/-- Every allowed pair of terms below the tail satisfies the sharper ratio. -/
theorem gap {s t : Nat} (hs : Smooth s) (ht : Smooth t)
    (ls : s < 365897128500) (lt : t < 365897128500) :
    Allowed s t := by
  obtain ⟨a,b,c,rfl⟩ := (Join.smooth_iff s).mp hs
  obtain ⟨d,e,f,rfl⟩ := (Join.smooth_iff t).mp ht
  obtain ⟨ha,hb,hc⟩ := size ls
  obtain ⟨hd,he,hf⟩ := size lt
  obtain ⟨u,hu,i,hi,fi⟩ := factor (p:=2) (by decide) a d
  obtain ⟨v,hv,j,hj,fj⟩ := factor (p:=3) (by decide) b e
  obtain ⟨w,hw,k,hk,fk⟩ := factor (p:=5) (by decide) c f
  have check := finite i (by omega) j (by omega) k (by omega)
  simp only [cell,both,Bool.and_eq_true] at check
  obtain ⟨⟨⟨⟨l1,r1⟩,⟨l2,r2⟩⟩,⟨l3,r3⟩⟩,⟨l4,r4⟩⟩ := check
  have pos := Nat.mul_pos (Nat.mul_pos hu hv) hw
  rcases fi with ⟨si,ti⟩ | ⟨si,ti⟩ <;>
    rcases fj with ⟨sj,tj⟩ | ⟨sj,tj⟩ <;>
    rcases fk with ⟨sk,tk⟩ | ⟨sk,tk⟩ <;>
    rw [si,ti,sj,tj,sk,tk]
  · apply move l1 pos <;> first | ac_rfl | simp only [Nat.mul_one] <;> ac_rfl
  · apply move l2 pos <;> ac_rfl
  · apply move l3 pos <;> ac_rfl
  · apply move l4 pos <;> ac_rfl
  · apply move r4 pos <;> ac_rfl
  · apply move r3 pos <;> ac_rfl
  · apply move r2 pos <;> ac_rfl
  · apply move r1 pos <;> first | ac_rfl | simp only [Nat.mul_one] <;> ac_rfl

#print axioms gap
end Plateau
