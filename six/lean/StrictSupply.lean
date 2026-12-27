import Supply
namespace Oct.Strict
theorem twoWin {T : Nat} (hT : 0 < T) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → TwoB 11999999 10000000 B D)
    (L : Nat) (h : T ≤ L) : Two 11999999 10000000 L := by
  obtain ⟨a, b, ab, sa, oa, sb, ob, l, u⟩ := twoAll 11999999 10000000 T hT base L h
  exact ⟨a, b, ab, ⟨sa, l, by omega⟩, oa, ⟨sb, by omega, u⟩, ob⟩

/-- A shared odd member of the 11999999/10000000 windows at M u and M v (u ≤ v) from the one-odd fact at ratio 6u/5v. -/
theorem sharedWin {u v T : Nat} (hT : 0 < T) (hv : 0 < v) (uv : u ≤ v)
    (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → OneB (11999999*u) (10000000*v) B D)
    (M : Nat) (h : T ≤ M*v) : ∃ c, Win 11999999 10000000 (M*u) c ∧ Win 11999999 10000000 (M*v) c ∧ c%2=1 := by
  obtain ⟨c, s, o, l, r⟩ := oneAll (11999999*u) (10000000*v) T hT base (M*v) h
  have e1 : 10000000*v*c = v*(10000000*c) := by ac_rfl
  have e2 : 11999999*u*(M*v) = v*(11999999*(M*u)) := by ac_rfl
  rw [e1, e2] at r
  have r' := Nat.le_of_mul_le_mul_left r hv
  have m1 : M*u ≤ M*v := Nat.mul_le_mul_left M uv
  have m2 : 11999999*(M*u) ≤ 11999999*(M*v) := Nat.mul_le_mul_left 11999999 m1
  exact ⟨c, ⟨s, by omega, r'⟩, ⟨s, l, by omega⟩, o⟩


end Oct.Strict
