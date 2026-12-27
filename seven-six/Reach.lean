import OddAll
/- The choice of one, two or three levels is allowed to depend on the
requested scale. Each target has to come from a single original window. -/
set_option autoImplicit false
set_option maxHeartbeats 2400000
namespace Oct.Four

theorem place2 {a b x y m : Nat} (old : Cov a b x y) (t : List Nat)
    (dt : t.Nodup) (ot : ∀ v ∈ t, InAll (2*a) (2*b) v)
    (res : m%2 = t.sum%2) (l : 2*x+t.sum ≤ m) (h : m ≤ 2*y+t.sum) :
    ∃ w, 2*a ≤ w ∧ w ≤ 2*b ∧ Sums 7 6 w m := by
  let k := (m-t.sum)/2
  obtain ⟨w,lw,wh,sw⟩ := old k (by unfold k; omega) (by unfold k; omega)
  have u := double sw t dt (fun z hz => includeOdd (ot z hz) (by omega) (by omega))
  rw [show 2*k+t.sum=m by unfold k; omega] at u
  exact ⟨2*w,by omega,by omega,u⟩

theorem short {a b x y c : Nat} (old : Cov a b x y) (hc : InAll (2*a) (2*b) c) :
    Cov (2*a) (2*b) (2*x+c) (2*y) := by
  intro m l h
  have oc := hc.2.1
  by_cases hm : m%2 = 0
  · apply place2 old [] (by simp) (by simp)
    all_goals simp only [List.sum_nil]; omega
  · apply place2 old [c] (by simp) (by simpa using hc)
    all_goals simp only [List.sum_nil,List.sum_cons]; omega

theorem long {a b x y : Nat} (old : Cov a b x y) (wide : 7*a+3*x ≤ 3*y)
    (p : Pair (2*a) (2*b)) :
    ∃ u, InAll (2*a) (2*b) u ∧ Cov (2*a) (2*b) (2*x+u) (2*y+u) := by
  obtain ⟨u,v,hu,hv,ru,rv⟩ := p
  refine ⟨u,hu,?_⟩
  intro m l h
  have ou := hu.2.1
  have ov := hv.2.1
  have bu := hu.2.2.2
  have bv := hv.2.2.2
  by_cases e : m ≤ 2*y
  · exact short old hu m l e
  by_cases hm : m%2 = 0
  · apply place2 old [u,v] (by simp; omega)
    · intro z hz; simp at hz
      rcases hz with rfl | rfl
      · exact hu
      · exact hv
    all_goals simp only [List.sum_nil,List.sum_cons]; omega
  · apply place2 old [u] (by simp) (by simpa using hu)
    all_goals simp only [List.sum_nil,List.sum_cons]; omega

theorem four {a b x y : Nat} (old : Cov a b x y) (wide : 7*a+3*x ≤ 3*y)
    (one : ∃ c, InAll (2*a) (2*b) c) (pair : Pair (4*a) (4*b)) :
    Cov (4*a) (4*b) (4*x+14*a/3) (4*y+8*b) := by
  obtain ⟨c,hc⟩ := one
  obtain ⟨u,v,hu,hv,ru,rv⟩ := pair
  exact twoLevels old wide hc hu hv ru rv

def Reach (k a b x y r : Nat) : Prop :=
  ∀ m, 2^k * (18*x + (14*k+r)*a) ≤ 18*m →
    m + 2^k*b ≤ 2^k*(y+k*b) → 0 < m → Rep 7 6 m

theorem restart {j k a b x y x' y' r : Nat}
    (l : 18*x' + 14*(2^j*a) ≤ (2^j)*(18*x+(14*j+r)*a))
    (h : (2^j)*(y+j*b) ≤ y')
    (later : Reach k (2^j*a) (2^j*b) x' y' 14) :
    Reach (k+j) a b x y r := by
  intro m lo hi pos
  apply later m _ _ pos
  · apply Nat.le_trans _ lo
    rw [Nat.pow_add, Nat.mul_assoc (2^k) (2^j)]
    apply Nat.mul_le_mul_left
    calc
      _ = (18*x' + 14*(2^j*a)) + 14*k*(2^j*a) := by rw [Nat.add_mul]; omega
      _ ≤ (2^j)*(18*x+(14*j+r)*a) + 14*k*(2^j*a) := Nat.add_le_add_right l _
      _ = _ := by
        rw [show 14*(k+j)+r = (14*j+r)+14*k by omega, Nat.add_mul (14*j+r),
            ← Nat.add_assoc (18*x), Nat.mul_add (2^j) (18*x+(14*j+r)*a)]
        ac_rfl
  · rw [Nat.pow_add, Nat.mul_assoc (2^k) (2^j), Nat.mul_assoc (2^k) (2^j)] at hi
    apply Nat.le_trans hi
    apply Nat.mul_le_mul_left
    rw [Nat.add_mul k j, show y+(k*b+j*b) = (y+j*b)+k*b by omega,
        Nat.mul_add (2^j), Nat.mul_left_comm (2^j) k b]
    exact Nat.add_le_add_right h _

theorem enter {a b x y m : Nat} (c : Cov a b x y) (l : x ≤ m) (h : m ≤ y) (pos : 0 < m) :
    Rep 7 6 m := by
  obtain ⟨_,_,_,s⟩ := c m l h
  exact legal s pos

theorem zeroLevel {a b x y : Nat} (old : Cov a b x y) (r : Nat) : Reach 0 a b x y r := by
  intro m l h pos
  simp only [Nat.pow_zero,Nat.one_mul,Nat.mul_zero,Nat.zero_mul,Nat.add_zero] at l h
  exact enter old (by omega) (by omega) pos

theorem oneLevel {a b x y : Nat} (old : Cov a b x y) (e : ∃ c, InAll (2*a) (2*b) c) :
    Reach 1 a b x y 7 := by
  intro m l h pos
  obtain ⟨c,hc⟩ := e
  have := hc.2.2.2
  simp only [Nat.pow_one, Nat.mul_one, Nat.one_mul] at l h
  exact enter (short old hc) (by omega) (by omega) pos

theorem reach (k : Nat) : ∀ a b x y, a ≤ b → 30517578125 ≤ 2*b →
    531441*b ≤ 546875*a → 7*a+3*x ≤ 3*y → Cov a b x y → Reach k a b x y 14 := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro a b x y ab h r w old
    have choices := supply (a:=2*a) (b:=2*b) h (by omega)
    have choices' := supply (a:=4*a) (b:=4*b) (by omega) (by omega)
    by_cases zero : k=0
    · subst k; exact zeroLevel old _
    by_cases one : k=1
    · subst k
      intro m lm hm pos
      apply oneLevel old choices.1 m _ hm pos
      simp only [Nat.pow_one, Nat.mul_one] at lm ⊢
      omega
    by_cases second : Pair (4*a) (4*b)
    · have b4 := four old w choices.1 second
      have other := ih (k-2) (by omega) (4*a) (4*b) _ _
        (by omega) (by omega) (by omega) (by have := widthIncreases ab w; omega) b4
      rw [show k=k-2+2 by omega]
      exact restart (j:=2) (by simp only [show (2:Nat)^2=4 by decide]; omega)
        (by simp only [show (2:Nat)^2=4 by decide]; omega) other
    have first : Pair (2*a) (2*b) := by
      rcases choices.2 with p|p
      · exact p
      · rw [show 2*(2*a)=4*a by omega, show 2*(2*b)=4*b by omega] at p
        contradiction
    obtain ⟨u,hu,initial⟩ := long old w first
    have ul := hu.2.2.1
    have uh := hu.2.2.2
    have c4 : ∃ c, InAll (2*(2*a)) (2*(2*b)) c := by
      rw [show 2*(2*a)=4*a by omega, show 2*(2*b)=4*b by omega]
      exact choices'.1
    by_cases two : k=2
    · subst k
      intro m lm hm pos
      obtain ⟨c,hc⟩ := c4
      have ub := hc.2.2.2
      simp only [show (2:Nat)^2=4 by decide] at lm hm
      exact enter (short initial hc) (by omega) (by omega) pos
    have last : Pair (4*(2*a)) (4*(2*b)) := by
      rw [show 4*(2*a)=2*(4*a) by omega, show 4*(2*b)=2*(4*b) by omega]
      exact choices'.2.resolve_left second
    have b8 := four initial (by omega) c4 last
    rw [show 4*(2*a)=8*a by omega, show 4*(2*b)=8*b by omega] at b8
    have other := ih (k-3) (by omega) (8*a) (8*b) _ _
      (by omega) (by omega) (by omega) (by omega) b8
    rw [show k=k-3+3 by omega]
    exact restart (j:=3) (by simp only [show (2:Nat)^3=8 by decide]; omega)
      (by simp only [show (2:Nat)^3=8 by decide]; omega) other

theorem sharp {a b x y : Nat} (ab : a ≤ b) (h : 30517578125 ≤ 2*b)
    (r : 531441*b ≤ 546875*a) (w : 7*a+3*x ≤ 3*y) (old : Cov a b x y)
    (second : Pair (4*a) (4*b)) (k : Nat) : Reach k a b x y 7 := by
  have one := (supply (a:=2*a) h (by omega)).1
  by_cases zero : k=0
  · subst k; exact zeroLevel old _
  by_cases first : k=1
  · subst k; exact oneLevel old one
  have b4 := four old w one second
  have other := reach (k-2) (4*a) (4*b) _ _
    (by omega) (by omega) (by omega) (by have := widthIncreases ab w; omega) b4
  rw [show k=k-2+2 by omega]
  exact restart (j:=2) (by simp only [show (2:Nat)^2=4 by decide]; omega)
    (by simp only [show (2:Nat)^2=4 by decide]; omega) other

#print axioms sharp
end Oct.Four
