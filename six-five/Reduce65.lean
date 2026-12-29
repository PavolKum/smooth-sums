import ReplayResult
import PartClosedP13
import PartStrictP14
import FirstFailure
set_option autoImplicit false
set_option maxHeartbeats 2600000
namespace SixFifths

abbrev Closed (n : Nat) := Reject.Fits 6 5 0 n
abbrev Strict (n : Nat) := Reject.Fits 6 5 1 n
abbrev A := 456252876
abbrev B := 261669009
abbrev T := 11880262288

theorem reuse {n : Nat} (old : SmoothSums.Fits 7 6 n) : Strict n := by
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := old
  refine ⟨xs,ne,d,s,sm,?_⟩
  intro u hu v hv
  have pos : 0 < v := by
    obtain ⟨i,j,k,h⟩ := sm v hv
    rw [h]
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  have := ratio u hu v hv
  omega

theorem upper (n : Nat) (h : T ≤ n) : Strict n :=
  reuse (SmoothSums.cutoff.2 n h)

theorem inclusive {n : Nat} (h : Strict n) : Closed n := by
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := h
  refine ⟨xs,ne,d,s,sm,?_⟩
  intro u hu v hv
  have := ratio u hu v hv
  omega

theorem scale {m : Nat} (i j k : Nat) (r : Strict m) : Strict (Descent.scale i j k*m) := by
  have pos : 0 < Descent.scale i j k :=
      Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := r
  refine ⟨xs.map (fun x => Descent.scale i j k*x), by simpa using ne, Oct.nodup_mapMul pos d,
    by rw [Oct.sum_mapMul,s],?_,?_⟩
  · intro y hy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    obtain ⟨a,b,c,rfl⟩ := sm z hz
    refine ⟨i+a,j+b,k+c,?_⟩
    simp only [Descent.scale,Nat.pow_add]; ac_rfl
  · intro x hx y hy
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
    have ord : 5*u < 6*v := ratio u hu v hv
    rw [Nat.mul_left_comm 5,Nat.mul_left_comm 6]
    exact Nat.mul_lt_mul_of_pos_left ord pos

def StrictGap : Prop := ∀ n, A < n → n < T → Join.ByClass A n → Strict n
def ClosedGap : Prop := ∀ n, B < n → n ≤ A → Closed n

theorem strictAbove (h : StrictGap) : ∀ n, A < n → Strict n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro lo
    by_cases large : T ≤ n
    · exact upper n large
    by_cases two : 2*A < n ∧ n%2=0
    · have t := scale 1 0 0 (ih (n/2) (by omega) (by omega))
      rwa [show Descent.scale 1 0 0=2 by decide,show 2*(n/2)=n by omega] at t
    by_cases three : 3*A < n ∧ n%3=0
    · have t := scale 0 1 0 (ih (n/3) (by omega) (by omega))
      rwa [show Descent.scale 0 1 0=3 by decide,show 3*(n/3)=n by omega] at t
    by_cases five : 5*A < n ∧ n%5=0
    · have t := scale 0 0 1 (ih (n/5) (by omega) (by omega))
      rwa [show Descent.scale 0 0 1=5 by decide,show 5*(n/5)=n by omega] at t
    apply h n lo (by omega) ((Join.partition _ _).mp ?_)
    unfold Join.Needed
    omega

theorem reduce (hs : StrictGap) (hc : ClosedGap) :
    (¬ Strict 456252876 ∧ ∀ n, 456252876 < n → Strict n) ∧
    (¬ Closed 261669009 ∧ ∀ n, 261669009 < n → Closed n) := by
  refine ⟨⟨Reject.Strict.lastFails,strictAbove hs⟩,Reject.Closed.lastFails,?_⟩
  intro n gt
  by_cases le : n ≤ A
  · exact hc n gt le
  exact inclusive (strictAbove hs n (by omega))

example : Join.ByClass A (2*A) := by unfold Join.ByClass;omega
example : ¬ Join.ByClass A (2*A+2) := by unfold Join.ByClass;omega

#check upper
#check reduce
#print axioms upper
#print axioms reduce
end SixFifths
