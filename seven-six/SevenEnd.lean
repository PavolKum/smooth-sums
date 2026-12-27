import SevenLists
import Reach
import Half
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace Oct.Four

def valid7 (i : Nat) (g : Nat × List Nat) : Bool :=
  decide (a7 i ≤ g.1) && decide (g.1 ≤ b7 i) &&
  g.2.all (fun a => mark 80 a && decide (g.1 ≤ a) && decide (6*a ≤ 7*g.1))

theorem listCheck : ∀ i, i < 3 → (groups7 i).all (valid7 i) = true := by decide +kernel

def Initial : Prop :=
  ∀ i, i < 3 → ∀ m, x7 i ≤ m → m ≤ y7 i → ∃ g ∈ groups7 i, From g.2 m

theorem bands (h : Initial) (i : Nat) (hi : i < 3) : Cov (a7 i) (b7 i) (x7 i) (y7 i) := by
  intro m l r
  obtain ⟨g,hg,xs,d,sub,s⟩ := h i hi m l r
  have ok := List.all_eq_true.mp (listCheck i hi) g hg
  simp only [valid7,Bool.and_eq_true,decide_eq_true_eq] at ok
  refine ⟨g.1,ok.1.1,ok.1.2,xs,d,?_,s⟩
  intro a ha
  have good := List.all_eq_true.mp ok.2 a (sub a ha)
  simp only [Bool.and_eq_true,decide_eq_true_eq] at good
  exact ⟨marked good.1.1,good.1.2,good.2⟩

def L (i k : Nat) := (18*x7 i+7*a7 i)*2^k + (14*a7 i)*(2^k*k)
def R (i k : Nat) := (y7 i-b7 i)*2^k + b7 i*(2^k*k)

theorem scaled (h : Initial) (i : Nat) (hi : i < 3) (k m : Nat)
    (l : L i k ≤ 18*m) (r : m ≤ R i k) (pos : 0 < m) : Rep 7 6 m := by
  have geom : ∀ j, j < 3 → a7 j ≤ b7 j ∧ 30517578125 ≤ 2*b7 j ∧
      531441*b7 j ≤ 546875*a7 j ∧ 7*a7 j+3*x7 j ≤ 3*y7 j ∧ b7 j ≤ y7 j := by decide
  obtain ⟨ab,hb,ratio,w,byy⟩ := geom i hi
  apply sharp ab hb ratio w (bands h i hi) (firstPair i hi) k m _ _ pos
  · have eq : 2^k*(18*x7 i+(14*k+7)*a7 i) = L i k := by
      unfold L
      simp only [Nat.add_mul,Nat.mul_add]
      ac_rfl
    rw [eq]; exact l
  · apply Nat.le_trans (Nat.add_le_add_right r (2^k*b7 i))
    have eq : R i k + 2^k*b7 i = 2^k*(y7 i+k*b7 i) := by
      unfold R
      rw [Nat.add_right_comm, Nat.mul_comm (2^k) (b7 i), ← Nat.add_mul,
          Nat.sub_add_cancel byy, Nat.mul_add (2^k)]
      ac_rfl
    exact Nat.le_of_eq eq

theorem octave7 (h : Initial) (k m : Nat) (l : L 0 k ≤ 18*m) (r : m ≤ R 2 k) (pos : 0 < m) :
    Rep 7 6 m := by
  by_cases first : m ≤ R 0 k
  · exact scaled h 0 (by decide) k m l first pos
  by_cases second : m ≤ R 1 k
  · apply scaled h 1 (by decide) k m _ second pos
    simp only [R,L,x7,y7,a7,b7] at first ⊢
    omega
  · apply scaled h 2 (by decide) k m _ r pos
    simp only [R,L,x7,y7,a7,b7] at second ⊢
    omega

theorem tail (h : Initial) (m : Nat) (lo : 365897128500 ≤ m) : Rep 7 6 m := by
  have pos : 0 < m := by omega
  have up : ∀ k, m ≤ R 2 k → Rep 7 6 m := by
    intro k
    induction k with
    | zero =>
      intro r
      by_cases base : m ≤ y7 0
      · exact enter (bands h 0 (by decide)) lo base pos
      apply octave7 h 0 m _ r pos
      simp only [L,x7,a7,y7,Nat.pow_zero,Nat.mul_zero] at base ⊢
      omega
    | succ k ih =>
      intro r
      by_cases prior : m ≤ R 2 k
      · exact ih prior
      apply octave7 h (k+1) m _ r pos
      have e : 2^(k+1)*(k+1) = 2*(2^k*k)+2*2^k := by
        rw [Nat.pow_succ,Nat.mul_succ,Nat.mul_comm (2^k) 2,Nat.mul_assoc]
      unfold L
      rw [e,Nat.pow_succ]
      simp only [R,x7,y7,a7,b7] at prior ⊢
      omega
  apply up m
  have := Nat.lt_two_pow_self (n:=m)
  simp only [R,y7,b7]
  omega

#print axioms tail
end Oct.Four
