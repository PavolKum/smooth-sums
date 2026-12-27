import Build
/-! Supply facts by finite cases and scaling by 3 (the method of 5/4 `Tail54.tripleBase`/`threeAny`),
generic in the window ratio R/S.  Each instance supplies only a finite case split on [T D, 3 T D]. -/
set_option autoImplicit false
namespace Oct

def mark : Nat → Nat → Bool
  | 0, n => n == 1
  | k+1, n => if n==1 then true else if n%2==0 then mark k (n/2)
     else if n%3==0 then mark k (n/3)
     else if n%5==0 then mark k (n/5) else false

theorem marked {k n : Nat} (h : mark k n = true) : Smooth n := by
  induction k generalizing n with
  | zero =>
    simp [mark] at h
    rw [h]; exact .one
  | succ k ih =>
    simp only [mark, beq_iff_eq] at h
    split at h
    · rename_i e; rw [e]; exact .one
    split at h
    · have h' := Smooth.two (ih h)
      rwa [show n/2+n/2 = n by omega] at h'
    split at h
    · have h' := Smooth.three (ih h)
      rwa [show n/3+n/3+n/3 = n by omega] at h'
    split at h
    · have h' := Smooth.five (ih h)
      rwa [show 5*(n/5) = n by omega] at h'
    contradiction

/-- One odd 5-smooth a with B ≤ a D and S (a D) ≤ R B (window [B, (R/S) B] scaled by D). -/
def OneB (R S B D : Nat) : Prop := ∃ a, Smooth a ∧ a%2=1 ∧ B ≤ a*D ∧ S*(a*D) ≤ R*B
/-- Two such numbers a < b. -/
def TwoB (R S B D : Nat) : Prop :=
  ∃ a b, a < b ∧ Smooth a ∧ a%2=1 ∧ Smooth b ∧ b%2=1 ∧ B ≤ a*D ∧ S*(b*D) ≤ R*B

theorem big3 (B : Nat) : B ≤ 3^B := by
  have := Nat.lt_two_pow_self (n:=B)
  have h' : 2^B ≤ 3^B := Nat.pow_le_pow_left (by decide) B
  omega

theorem oneAny (R S T : Nat) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → OneB R S B D) :
    ∀ k D B, 0 < D → T*D ≤ B → B ≤ 3*T*D*3^k → OneB R S B D := by
  intro k
  induction k with
  | zero => intro D B hd lo hi; exact base B D hd lo (by simpa using hi)
  | succ k ih =>
    intro D B hd lo hi
    by_cases h : B ≤ 3*T*D
    · exact base B D hd lo h
    have hu : B ≤ 3*T*(D+D+D)*3^k := by
      rw [Nat.pow_succ, ← Nat.mul_assoc] at hi
      simp only [Nat.mul_add, Nat.add_mul] at hi ⊢
      omega
    obtain ⟨a, s, o, l, u⟩ := ih (D+D+D) B (by omega) (by rw [Nat.mul_add, Nat.mul_add, Nat.mul_assoc] at *; omega) hu
    refine ⟨a+a+a, .three s, by omega, ?_, ?_⟩
    · simp only [Nat.mul_add, Nat.add_mul] at l ⊢; omega
    · simp only [Nat.mul_add, Nat.add_mul] at u ⊢; omega

theorem twoAny (R S T : Nat) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → TwoB R S B D) :
    ∀ k D B, 0 < D → T*D ≤ B → B ≤ 3*T*D*3^k → TwoB R S B D := by
  intro k
  induction k with
  | zero => intro D B hd lo hi; exact base B D hd lo (by simpa using hi)
  | succ k ih =>
    intro D B hd lo hi
    by_cases h : B ≤ 3*T*D
    · exact base B D hd lo h
    have hu : B ≤ 3*T*(D+D+D)*3^k := by
      rw [Nat.pow_succ, ← Nat.mul_assoc] at hi
      simp only [Nat.mul_add, Nat.add_mul] at hi ⊢
      omega
    obtain ⟨a, b, ab, sa, oa, sb, ob, l, u⟩ := ih (D+D+D) B (by omega) (by rw [Nat.mul_add, Nat.mul_add, Nat.mul_assoc] at *; omega) hu
    refine ⟨a+a+a, b+b+b, by omega, .three sa, by omega, .three sb, by omega, ?_, ?_⟩
    · simp only [Nat.mul_add, Nat.add_mul] at l ⊢; omega
    · simp only [Nat.mul_add, Nat.add_mul] at u ⊢; omega

/-- Every window [B, (R/S) B] with B ≥ T holds an odd 5-smooth number. -/
theorem oneAll (R S T : Nat) (hT : 0 < T) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → OneB R S B D)
    (B : Nat) (h : T ≤ B) : ∃ c, Smooth c ∧ c%2=1 ∧ B ≤ c ∧ S*c ≤ R*B := by
  have t := oneAny R S T base B 1 B (by decide) (by omega) (by
    have := big3 B
    have : 3^B ≤ 3*T*1*3^B := by
      rw [Nat.mul_one]; exact Nat.le_mul_of_pos_left _ (by omega)
    omega)
  simpa only [OneB, Nat.mul_one] using t

theorem twoAll (R S T : Nat) (hT : 0 < T) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → TwoB R S B D)
    (B : Nat) (h : T ≤ B) : ∃ a b, a < b ∧ Smooth a ∧ a%2=1 ∧ Smooth b ∧ b%2=1 ∧ B ≤ a ∧ S*b ≤ R*B := by
  have t := twoAny R S T base B 1 B (by decide) (by omega) (by
    have := big3 B
    have : 3^B ≤ 3*T*1*3^B := by
      rw [Nat.mul_one]; exact Nat.le_mul_of_pos_left _ (by omega)
    omega)
  simpa only [TwoB, Nat.mul_one] using t

/-- Two odd members of the 6/5 window at L from the two-odd supply fact. -/
theorem twoWin {T : Nat} (hT : 0 < T) (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → TwoB 6 5 B D)
    (L : Nat) (h : T ≤ L) : Two 6 5 L := by
  obtain ⟨a, b, ab, sa, oa, sb, ob, l, u⟩ := twoAll 6 5 T hT base L h
  exact ⟨a, b, ab, ⟨sa, l, by omega⟩, oa, ⟨sb, by omega, u⟩, ob⟩

/-- A shared odd member of the 6/5 windows at M u and M v (u ≤ v) from the one-odd fact at ratio 6u/5v. -/
theorem sharedWin {u v T : Nat} (hT : 0 < T) (hv : 0 < v) (uv : u ≤ v)
    (base : ∀ B D, 0 < D → T*D ≤ B → B ≤ 3*T*D → OneB (6*u) (5*v) B D)
    (M : Nat) (h : T ≤ M*v) : ∃ c, Win 6 5 (M*u) c ∧ Win 6 5 (M*v) c ∧ c%2=1 := by
  obtain ⟨c, s, o, l, r⟩ := oneAll (6*u) (5*v) T hT base (M*v) h
  have e1 : 5*v*c = v*(5*c) := by ac_rfl
  have e2 : 6*u*(M*v) = v*(6*(M*u)) := by ac_rfl
  rw [e1, e2] at r
  have r' := Nat.le_of_mul_le_mul_left r hv
  have m1 : M*u ≤ M*v := Nat.mul_le_mul_left M uv
  have m2 : 6*(M*u) ≤ 6*(M*v) := Nat.mul_le_mul_left 6 m1
  exact ⟨c, ⟨s, by omega, r'⟩, ⟨s, l, by omega⟩, o⟩

#print axioms sharedWin
#print axioms twoWin
end Oct
