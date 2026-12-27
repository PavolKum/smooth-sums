import Oct
/-! Symmetry of subset sums: half a band suffices.  Generic in the window and the list.
If every m in [x, c] is a sum of distinct members of the explicit list ws, and Σ = ws.sum ≤ 2c + 1,
then every m in [x, Σ - x] is (complements cover the upper half).  This is the reduction the band engines use. -/
set_option autoImplicit false
namespace Oct

/-- `m` is a sum of distinct entries of the list `ws`. -/
def From (ws : List Nat) (m : Nat) : Prop := ∃ ys : List Nat, ys.Nodup ∧ (∀ a ∈ ys, a ∈ ws) ∧ ys.sum = m

theorem sum_erase (a : Nat) (l : List Nat) (h : a ∈ l) : l.sum = a + (l.erase a).sum := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    by_cases e : b = a
    · subst e; simp
    · have h' : a ∈ l := by
        rcases List.mem_cons.mp h with h | h
        · exact absurd h.symm e
        · exact h
      rw [List.erase_cons_tail (by simpa using e), List.sum_cons, List.sum_cons, ih h']
      omega

theorem compl (ws : List Nat) (nw : ws.Nodup) :
    ∀ ys : List Nat, ys.Nodup → (∀ a ∈ ys, a ∈ ws) →
      (ws.filter (fun a => !decide (a ∈ ys))).sum + ys.sum = ws.sum := by
  induction ws with
  | nil =>
    intro ys _ sub
    have : ys = [] := by
      cases ys with
      | nil => rfl
      | cons a t => exact absurd (sub a (by simp)) (by simp)
    subst this; simp
  | cons b ws ih =>
    intro ys ny sub
    obtain ⟨bn, nw'⟩ := List.nodup_cons.mp nw
    by_cases hb : b ∈ ys
    · have ny' : (ys.erase b).Nodup := ny.erase b
      have sub' : ∀ a ∈ ys.erase b, a ∈ ws := by
        intro a ha
        obtain ⟨ne, ha'⟩ := (List.Nodup.mem_erase_iff ny).mp ha
        rcases List.mem_cons.mp (sub a ha') with h | h
        · exact absurd h ne
        · exact h
      have t := ih nw' (ys.erase b) ny' sub'
      have cong : ws.filter (fun a => !decide (a ∈ ys)) = ws.filter (fun a => !decide (a ∈ ys.erase b)) := by
        apply List.filter_congr
        intro a ha
        have ne : a ≠ b := fun e => bn (e ▸ ha)
        have : a ∈ ys.erase b ↔ a ∈ ys := by
          rw [List.Nodup.mem_erase_iff ny]; exact ⟨fun h => h.2, fun h => ⟨ne, h⟩⟩
        simp [this]
      rw [List.filter_cons, if_neg (by simp [hb]), cong, sum_erase b ys hb, List.sum_cons]
      omega
    · have sub' : ∀ a ∈ ys, a ∈ ws := by
        intro a ha
        rcases List.mem_cons.mp (sub a ha) with h | h
        · exact absurd (h ▸ ha) hb
        · exact h
      have t := ih nw' ys ny sub'
      rw [List.filter_cons, if_pos (by simp [hb]), List.sum_cons, List.sum_cons]
      omega

/-- Half a band suffices. -/
theorem half {P Q L x c : Nat} (ws : List Nat) (nw : ws.Nodup) (win : ∀ a ∈ ws, Win P Q L a)
    (h : ∀ m, x ≤ m → m ≤ c → From ws m) (mid : ws.sum ≤ 2*c+1) : Band P Q L x (ws.sum - x) := by
  intro m lo hi
  by_cases s : m ≤ c
  · obtain ⟨ys, ny, sub, e⟩ := h m lo s
    exact ⟨ys, ny, fun a ha => win a (sub a ha), e⟩
  obtain ⟨ys, ny, sub, e⟩ := h (ws.sum - m) (by omega) (by omega)
  have t := compl ws nw ys ny sub
  refine ⟨ws.filter (fun a => !decide (a ∈ ys)), nw.filter _, ?_, by omega⟩
  intro a ha
  exact win a (List.mem_filter.mp ha).1

#print axioms half
end Oct
