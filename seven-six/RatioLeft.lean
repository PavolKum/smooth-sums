import WideGap
import Tight
import TightRej
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace Plateau
open Oct

theorem promote (h : Four.Initial) : Tight.Initial := by
  have same : ∀ i, i < 3 → (Four.groups7 i).map Prod.snd = (Tight.groups7 i).map Prod.snd :=
    by decide +kernel
  have limits : ∀ i, i < 3 → Four.x7 i = Tight.x7 i ∧ Four.y7 i = Tight.y7 i := by decide
  intro i hi n l r
  obtain ⟨lx,ly⟩ := limits i hi
  obtain ⟨g,hg,w⟩ := h i hi n (by omega) (by omega)
  have mem : g.2 ∈ (Four.groups7 i).map Prod.snd := List.mem_map.mpr ⟨g,hg,rfl⟩
  rw [same i hi] at mem
  obtain ⟨g',hg',e⟩ := List.mem_map.mp mem
  exact ⟨g',hg',by rw [e]; exact w⟩

theorem member_le_sum {t : Nat} {xs : List Nat} (h : t ∈ xs) : t ≤ xs.sum := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    rw [List.sum_cons]
    rcases List.mem_cons.mp h with e|e
    · omega
    · have := ih e; omega

theorem equalSets (initial : Four.Initial) (m : Nat) :
    Rep 7 6 m ↔ Rep 729 625 m := by
  constructor
  · intro hm
    by_cases large : 365897128500 ≤ m
    · exact Tight.tail (promote initial) m large
    obtain ⟨xs,ne,d,s,sm,ratio⟩ := hm
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have a := member_le_sum hu
    have b := member_le_sum hv
    exact (gap (sm u hu) (sm v hv) (by omega) (by omega)).1 (ratio u hu v hv)
  · rintro ⟨xs,ne,d,s,sm,ratio⟩
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have := ratio u hu v hv
    omega

theorem witness : Rep 729 625 1354 := by
  apply (Join.fits_iff_rep _ _ _).mp
  refine ⟨[625,729], by decide, by decide, by decide, ?_, by decide +kernel⟩
  intro n hn
  simp at hn
  rcases hn with rfl|rfl
  · exact ⟨0,0,4,by decide⟩
  · exact ⟨0,6,0,by decide⟩

theorem forced {p q : Nat} (_hq : 0 < q) (h : 625*p < 729*q) : ¬ Rep p q 1354 := by
  intro r
  obtain ⟨xs,ne,d,s,sm,rel⟩ := (Join.fits_iff_rep p q 1354).mpr r
  apply Reject.TightRej.lastFails
  refine ⟨xs,ne,d,s,sm,?_⟩
  intro u hu v hv
  have vp : 0 < v := by
    obtain ⟨i,j,k,hv'⟩ := sm v hv
    rw [hv']
    exact Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (Nat.pow_pos (by decide))
  have small : q*(625*u) < q*(729*v) := by
    calc
      _ = 625*(q*u) := by ac_rfl
      _ ≤ 625*(p*v) := Nat.mul_le_mul_left 625 (rel u hu v hv)
      _ = 625*p*v := by ac_rfl
      _ < 729*q*v := Nat.mul_lt_mul_of_pos_right h vp
      _ = _ := by ac_rfl
  have : 625*u < 729*v := Nat.lt_of_mul_lt_mul_left small
  omega

theorem minimal (p q : Nat) (hq : 0 < q) (same : ∀ n, Rep 7 6 n ↔ Rep p q n) :
    729*q ≤ 625*p := by
  have ok : Rep 7 6 1354 := by
    obtain ⟨xs,ne,d,s,sm,r⟩ := witness
    refine ⟨xs,ne,d,s,sm,?_⟩
    intro u hu v hv
    have := r u hu v hv
    omega
  exact Nat.le_of_not_gt (fun h => forced hq h ((same 1354).mp ok))

#check equalSets
#check minimal
#print axioms equalSets
#print axioms forced
#print axioms minimal
end Plateau
