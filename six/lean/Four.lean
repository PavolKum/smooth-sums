import Supply
/-!
If the next doubling cannot supply two common odd summands, keep a
single one there and a pair in opposite odd residue classes one level
later. A direct calculation modulo four restores a clean band.
-/
set_option autoImplicit false
namespace Oct.Four

def Cov (a b x y : Nat) : Prop :=
  ∀ m, x ≤ m → m ≤ y → ∃ w, a ≤ w ∧ w ≤ b ∧ Sums 7 6 w m

def InAll (a b c : Nat) : Prop :=
  Smooth c ∧ c%2 = 1 ∧ b ≤ c ∧ 6*c ≤ 7*a

theorem includeOdd {a b w v : Nat} (h : InAll a b v) (l : a ≤ w) (u : w ≤ b) :
    Win 7 6 w v ∧ v%2 = 1 :=
  ⟨⟨h.1,by have := h.2.2.1; omega,by have := h.2.2.2; omega⟩,h.2.1⟩

theorem double {w k : Nat} (s : Sums 7 6 w k) (t : List Nat) (d : t.Nodup)
    (ok : ∀ a ∈ t, Win 7 6 (2*w) a ∧ a%2=1) :
    Sums 7 6 (2*w) (2*k+t.sum) := by
  have point : Band 7 6 w k k := by
    intro n h h'
    rwa [show n = k by omega]
  exact extend point t d ok (by omega) (by omega) (by omega)

/-- Every target keeps one and the same underlying window throughout both steps. -/
theorem place {a b x y m : Nat} (old : Cov a b x y) (t s : List Nat)
    (dt : t.Nodup) (ds : s.Nodup) (ot : ∀ v ∈ t, InAll (2*a) (2*b) v)
    (os : ∀ v ∈ s, InAll (4*a) (4*b) v)
    (res : m%4 = (2*t.sum+s.sum)%4)
    (l : 4*x+2*t.sum+s.sum ≤ m) (h : m ≤ 4*y+2*t.sum+s.sum) :
    ∃ w, 4*a ≤ w ∧ w ≤ 4*b ∧ Sums 7 6 w m := by
  let k := (m-(2*t.sum+s.sum))/4
  obtain ⟨w,lw,wh,sw⟩ := old k (by unfold k; omega) (by unfold k; omega)
  have u := double sw t dt (fun z hz => includeOdd (ot z hz) (by omega) (by omega))
  have r := double u s ds (fun z hz => includeOdd (os z hz) (by omega) (by omega))
  have e : 2*(2*k+t.sum)+s.sum=m := by unfold k; omega
  rw [e] at r
  exact ⟨2*(2*w),by omega,by omega,r⟩

theorem twoLevels {a b x y c u v : Nat} (old : Cov a b x y)
    (wide : 7*a+3*x ≤ 3*y)
    (hc : InAll (2*a) (2*b) c) (hu : InAll (4*a) (4*b) u) (hv : InAll (4*a) (4*b) v)
    (ru : u%4=1) (rv : v%4=3) :
    Cov (4*a) (4*b) (4*x+14*a/3) (4*y+8*b) := by
  intro m l h
  have oc := hc.2.1
  have lc := hc.2.2.1
  have mc := hc.2.2.2
  have lu := hu.2.2.1
  have mu := hu.2.2.2
  have lv := hv.2.2.1
  have mv := hv.2.2.2
  have pair : ∀ z ∈ [u,v], InAll (4*a) (4*b) z := by
    intro z hz
    simp at hz
    rcases hz with rfl | rfl
    · exact hu
    · exact hv
  have rem : m%4 = 0 ∨ m%4 = 1 ∨ m%4 = 2 ∨ m%4 = 3 := by omega
  rcases rem with r|r|r|r
  · by_cases s : m ≤ 4*y
    · apply place old [] [] (by simp) (by simp) (by simp) (by simp)
      all_goals simp only [List.sum_nil]; omega
    · apply place old [] [u,v] (by simp) (by simp; omega) (by simp) pair
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
  · by_cases s : m ≤ 4*y+u
    · apply place old [] [u] (by simp) (by simp) (by simp) (by simpa using hu)
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
    · apply place old [c] [v] (by simp) (by simp) (by simpa using hc) (by simpa using hv)
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
  · by_cases s : m ≤ 4*y+2*c
    · apply place old [c] [] (by simp) (by simp) (by simpa using hc) (by simp)
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
    · apply place old [c] [u,v] (by simp) (by simp; omega) (by simpa using hc) pair
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
  · by_cases s : m ≤ 4*y+v
    · apply place old [] [v] (by simp) (by simp) (by simp) (by simpa using hv)
      all_goals simp only [List.sum_cons,List.sum_nil]; omega
    · apply place old [c] [u] (by simp) (by simp) (by simpa using hc) (by simpa using hu)
      all_goals simp only [List.sum_cons,List.sum_nil]; omega

theorem widthIncreases {a b x y : Nat} (order : a ≤ b) (wide : 7*a+3*x ≤ 3*y) :
    7*(4*a)+3*(4*x+14*a/3)+10*a ≤ 3*(4*y+8*b) := by omega

#print axioms twoLevels
#print axioms widthIncreases
end Oct.Four
