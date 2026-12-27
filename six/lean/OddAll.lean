import Four
import OddCases
set_option autoImplicit false
namespace Oct.Four

def Pair (a b : Nat) : Prop :=
  ∃ u v, InAll a b u ∧ InAll a b v ∧ u%4=1 ∧ v%4=3

theorem triple {B D c : Nat} (h : Has B (D+D+D) c) : Has B D (c+c+c) := by
  obtain ⟨s,o,l,r⟩ := h
  simp only [Nat.mul_add] at l r
  exact ⟨.three s,by omega,by rw [Nat.add_mul,Nat.add_mul]; omega,
    by rw [Nat.add_mul,Nat.add_mul]; omega⟩

theorem tripleOpp {B D : Nat} (h : Opp B (D+D+D)) : Opp B D := by
  obtain ⟨u,v,hu,hv,ru,rv⟩ := h
  exact ⟨v+v+v,u+u+u,triple hv,triple hu,by omega,by omega⟩

theorem anyScale (k : Nat) : ∀ B D, 0 < D → 30517578125*D ≤ B →
    B ≤ 91552734375*D*3^k → Ok B D := by
  induction k with
  | zero =>
    intro B D hd l r
    exact small B D hd l (by simpa using r)
  | succ k ih =>
    intro B D hd l r
    by_cases h : B ≤ 91552734375*D
    · exact small B D hd l h
    have big : B ≤ 91552734375*(D+D+D)*3^k := by
      rw [Nat.pow_succ,← Nat.mul_assoc] at r
      simp only [Nat.mul_add,Nat.add_mul] at r ⊢
      omega
    obtain ⟨⟨c,hc⟩,alt⟩ := ih B (D+D+D) (by omega) (by omega) big
    exact ⟨⟨c+c+c,triple hc⟩,Or.imp tripleOpp tripleOpp alt⟩

theorem supply {a b : Nat} (h : 30517578125 ≤ b) (r : 531441*b ≤ 546875*a) :
    (∃ c, InAll a b c) ∧ (Pair a b ∨ Pair (2*a) (2*b)) := by
  have t := anyScale b b 1 (by decide) (by omega) (by
    have z := big3 b
    omega)
  have cvt {x y c : Nat} (h : Has y 1 c) (ratio : 531441*y ≤ 546875*x) : InAll x y c := by
    obtain ⟨s,o,l,u⟩ := h
    simp only [Nat.mul_one] at l u
    exact ⟨s,o,l,by omega⟩
  have convertPair {x y : Nat} (p : Opp y 1) (ratio : 531441*y ≤ 546875*x) : Pair x y := by
    obtain ⟨u,v,hu,hv,ru,rv⟩ := p
    exact ⟨u,v,cvt hu ratio,cvt hv ratio,ru,rv⟩
  obtain ⟨⟨c,hc⟩,alt⟩ := t
  exact ⟨⟨c,cvt hc r⟩,Or.imp (fun t => convertPair t r) (fun t => convertPair t (by omega)) alt⟩

#print axioms supply
end Oct.Four
