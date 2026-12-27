import Reject
import DescendData
import Split
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace Descent

def scale (i j k : Nat) := 2^i*3^j*5^k

theorem multiply {m : Nat} (i j k : Nat) (r : Reject.Fits 7 6 0 m) :
    Reject.Fits 7 6 0 (scale i j k*m) := by
  have pos : 0 < scale i j k :=
    Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  obtain ⟨xs,ne,d,s,sm,ratio⟩ := r
  refine ⟨xs.map (fun x => scale i j k*x), by simpa using ne, Oct.nodup_mapMul pos d,
    by rw [Oct.sum_mapMul,s],?_,?_⟩
  · intro y hy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    obtain ⟨a,b,c,rfl⟩ := sm z hz
    refine ⟨i+a,j+b,k+c,?_⟩
    simp only [scale,Nat.pow_add]; ac_rfl
  · intro x hx y hy
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
    rw [Nat.add_zero,Nat.mul_left_comm 6,Nat.mul_left_comm 7]
    exact Nat.mul_le_mul_left _ (ratio u hu v hv)

def derived := rows.map Prod.fst
def ascending : List Nat → Bool
  | [] | [_] => true
  | x::y::xs => Nat.ble (x+1) y && ascending (y::xs)

theorem headLess (x : Nat) (xs : List Nat) (h : ascending (x::xs) = true) :
    ∀ z ∈ xs, x < z := by
  induction xs generalizing x with
  | nil => simp
  | cons y ys ih =>
    rw [ascending,Bool.and_eq_true] at h
    have a := Nat.le_of_ble_eq_true h.1
    intro z hz
    rcases List.mem_cons.mp hz with rfl | m
    · omega
    · have := ih y h.2 z m; omega

theorem distinctOf (xs : List Nat) (h : ascending xs = true) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    apply List.nodup_cons.mpr
    refine ⟨fun m => Nat.lt_irrefl _ (headLess x xs h x m), ih ?_⟩
    cases xs with
    | nil => rfl
    | cons y ys => rw [ascending,Bool.and_eq_true] at h; exact h.2

theorem distinct : derived.Nodup := distinctOf _ (by decide +kernel)
theorem size : derived.length = 149 := by decide +kernel
theorem contains : rows.all (fun r => seeds.contains (scale r.2.1 r.2.2.1 r.2.2.2*r.1)) = true := by
  decide +kernel

theorem reduced (seedMiss : ∀ n ∈ seeds, ¬Reject.Fits 7 6 0 n) :
    ∀ n ∈ derived, ¬Reject.Fits 7 6 0 n := by
  intro n hn success
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hn
  have h := List.all_eq_true.mp contains r hr
  exact seedMiss _ (List.contains_iff_mem.mp h) (multiply _ _ _ success)

#print axioms reduced
#print axioms distinct
#print axioms size
end Descent
