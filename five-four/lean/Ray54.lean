import Base54
set_option autoImplicit false
set_option maxHeartbeats 3000000
/-! Adaptation of Ray.lean for 5/4 with a variable starting point. -/
namespace E54
open Close

/-- `a` is 5-smooth and lies in the closed window [B, 5B/4]. -/
def InBand (B a : Nat) : Prop := Smooth a ∧ B ≤ a ∧ 4*a ≤ 5*B
def OddIn (B a : Nat) : Prop := InBand B a ∧ a%2=1
/-- `m` is a sum of distinct members of the window at `B`. -/
def Sums (B m : Nat) : Prop :=
  ∃ xs : List Nat, xs.Nodup ∧ (∀ a ∈ xs, InBand B a) ∧ xs.sum=m
/-- Every integer of [x, y] is such a sum. -/
def Band (B x y : Nat) : Prop := ∀ m : Nat, x ≤ m → m ≤ y → Sums B m
def Reached (N B x y : Nat) : Prop := Band B x y ∧
  (∀ m : Nat, N ≤ m → m ≤ y → Weak m 5 4)

theorem legal {B m : Nat} (h : Sums B m) : Weak m 5 4 := by
  obtain ⟨xs,d,g,e⟩ := h
  refine ⟨xs,d,e,fun a ha => (g a ha).1,?_⟩
  intro u hu v hv
  have := (g u hu).2.2
  have := (g v hv).2.1
  omega

/-- Lemma 1 and the core of Lemma 2: doubled terms plus a set of odd terms of the doubled window. -/
theorem extendBand {B x y m : Nat} (h : Band B x y) (ys : List Nat)
    (d : ys.Nodup) (odd : ∀ a ∈ ys, OddIn (2*B) a)
    (par : m%2=ys.sum%2) (l : 2*x+ys.sum ≤ m) (u : m ≤ 2*y+ys.sum) :
    Sums (2*B) m := by
  let k := (m-ys.sum)/2
  have e : ys.sum+(k+k)=m := by unfold k; omega
  obtain ⟨xs,nd,g,s⟩ := h k (by omega) (by omega)
  refine ⟨ys ++ xs.map (fun v => v+v),List.nodup_append.mpr ⟨d,?_,?_⟩,?_,?_⟩
  · apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {a b} h => by omega) nd
  · intro a ha b hb
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hb
    have := (odd a ha).2
    omega
  · intro a ha
    rcases List.mem_append.mp ha with h|h
    · exact (odd a h).1
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp h
    obtain ⟨hs,lo,hi⟩ := g v hv
    exact ⟨.two hs,by omega,by omega⟩
  · rw [sumCat,twiceSum,s,e]

theorem grow {N B x y x' y' : Nat} (h : Reached N B x y)
    (overlap : x' ≤ y+1) (next : Band (2*B) x' y') : Reached N (2*B) x' y' := by
  refine ⟨next,?_⟩
  intro m lo hi
  by_cases a : m ≤ y
  · exact h.2 m lo a
  exact legal (next m (by omega) hi)

/-- Lemma 2 with two odd terms, under the margin y - 2x ≥ 5B/2. -/
theorem pairStep {N B x y : Nat} (h : Reached N B x y) (gap : 4*x+5*B ≤ 2*y)
    (a b : Nat) (ab : a < b) (ha : OddIn (2*B) a) (hb : OddIn (2*B) b) :
    Reached N (2*B) (2*x+a) (2*y+b) := by
  have ⟨⟨_,al,au⟩,ao⟩ := ha
  have ⟨⟨_,bl,bu⟩,bo⟩ := hb
  apply grow h (by omega)
  intro m lo hi
  by_cases p : m%2=0
  · by_cases s : m≤2*y
    · exact extendBand h.1 [] (by simp) (by simp) (by simpa) (by simp;omega) (by simpa)
    apply extendBand h.1 [a,b] (by simp;omega)
    · intro v hv
      simp at hv
      rcases hv with rfl|rfl <;> assumption
    all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega
  by_cases s : m ≤ 2*y+a
  · apply extendBand h.1 [a] (by simp) (by simpa using ha)
    all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega
  apply extendBand h.1 [b] (by simp) (by simpa using hb)
  all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega

/-- Lemma 2 with three odd terms, under the same margin. -/
theorem tripleStep {N B x y : Nat} (h : Reached N B x y) (gap : 4*x+5*B ≤ 2*y)
    (a b c : Nat) (ab : a < b) (bc : b < c)
    (ha : OddIn (2*B) a) (hb : OddIn (2*B) b) (hc : OddIn (2*B) c) :
    Reached N (2*B) (2*x+a) (2*y+b+c) := by
  have ⟨⟨_,al,au⟩,ao⟩ := ha
  have ⟨⟨_,bl,bu⟩,bo⟩ := hb
  have ⟨⟨_,cl,cu⟩,co⟩ := hc
  apply grow h (by omega)
  intro m lo hi
  by_cases p : m%2=0
  · by_cases s : m≤2*y
    · exact extendBand h.1 [] (by simp) (by simp) (by simpa) (by simp;omega) (by simpa)
    apply extendBand h.1 [b,c] (by simp;omega)
    · intro v hv
      simp at hv
      rcases hv with rfl|rfl <;> assumption
    all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega
  by_cases s : m ≤ 2*y+a
  · apply extendBand h.1 [a] (by simp) (by simpa using ha)
    all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega
  apply extendBand h.1 [a,b,c] (by simp;omega)
  · intro v hv
    simp at hv
    rcases hv with rfl|rfl|rfl <;> assumption
  all_goals simp only [List.sum_cons,List.sum_nil,Nat.add_zero]; omega
#print axioms pairStep
#print axioms tripleStep
end E54
