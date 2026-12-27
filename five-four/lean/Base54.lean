import Std
set_option autoImplicit false
set_option maxRecDepth 8192
namespace Close
inductive Smooth : Nat → Prop
  | one : Smooth 1
  | two {n} : Smooth n → Smooth (n+n)
  | three {n} : Smooth n → Smooth (n+n+n)
  | five {n} : Smooth n → Smooth (5*n)

theorem twiceSum (xs : List Nat) : (xs.map (fun v => v+v)).sum = xs.sum+xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons, List.sum_cons,ih]; omega

theorem sumCat (a b : List Nat) : (a++b).sum = a.sum+b.sum := by
  induction a with
  | nil => simp
  | cons x a ih => simp only [List.cons_append,List.sum_cons,ih,Nat.add_assoc]

def bits : List Nat → Nat
 | [] => 1
 | x::xs => let t := bits xs; t ||| (t <<< x)

theorem sub {xs : List Nat} (nd : xs.Nodup) {m : Nat}
    (h : (bits xs).testBit m = true) :
    ∃ ys : List Nat, ys.Nodup ∧ (∀ v ∈ ys, v ∈ xs) ∧ ys.sum=m := by
  induction xs generalizing m with
  | nil =>
    change (2^0 : Nat).testBit m = true at h
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
    exact ⟨[],by simp,by simp,by simpa using h⟩
  | cons x xs ih =>
    obtain ⟨nx,ns⟩ := List.nodup_cons.mp nd
    simp only [bits,Nat.testBit_or,Nat.testBit_shiftLeft,Bool.or_eq_true,
      Bool.and_eq_true,decide_eq_true_eq] at h
    rcases h with skip | ⟨le,take⟩
    · obtain ⟨ys,hy,mem,e⟩ := ih ns skip
      exact ⟨ys,hy,fun v hv => List.mem_cons_of_mem x (mem v hv),e⟩
    obtain ⟨ys,hy,mem,e⟩ := ih ns take
    refine ⟨x::ys,List.nodup_cons.mpr ⟨fun hx => nx (mem x hx),hy⟩,?_,?_⟩
    · intro v hv
      rcases List.mem_cons.mp hv with rfl | a
      · simp
      · exact List.mem_cons_of_mem x (mem v a)
    · rw [List.sum_cons,e];omega

def mark : Nat → Nat → Bool
  | 0,n => n == 1
  | k+1,n => if n==1 then true else if n%2==0 then mark k (n/2)
     else if n%3==0 then mark k (n/3)
     else if n%5==0 then mark k (n/5) else false

theorem marked {k n : Nat} (h : mark k n = true) : Smooth n := by
  induction k generalizing n with
  | zero =>
    simp [mark] at h
    rw [h];exact .one
  | succ k ih =>
    simp only [mark,beq_iff_eq] at h
    split at h
    · rename_i e; rw [e];exact .one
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

def ready (lo hi : Nat) (xs : List Nat) : Bool :=
  decide xs.Nodup && xs.all (fun v => mark 20 v && decide (lo ≤ v ∧ v ≤ hi))

def fills (x l h : Nat) : Prop :=
  (x >>> l) % 2^(h+1-l) = 2^(h+1-l)-1
instance (x l h : Nat) : Decidable (fills x l h) := by unfold fills;infer_instance

theorem filled {x l h m : Nat} (f : fills x l h) (lo : l≤m) (hi : m≤h) :
    x.testBit m = true := by
  unfold fills at f
  have z := congrArg (fun y : Nat => y.testBit (m-l)) f
  simp only [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,Nat.testBit_two_pow_sub_one,
    show l+(m-l)=m by omega,decide_eq_true (show m-l<h+1-l by omega),Bool.true_and] at z
  exact z

def union : List (List Nat) → Nat
 | [] => 0
 | x::xs => bits x ||| union xs

def Weak (m p q : Nat) := ∃ xs : List Nat, xs.Nodup ∧ xs.sum=m ∧
  (∀ v ∈ xs, Smooth v) ∧ ∀ u ∈ xs, ∀ v ∈ xs, q*u ≤ p*v

theorem permSum {xs ys : List Nat} (p : xs.Perm ys) : xs.sum = ys.sum := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [List.sum_cons,ih]
  | swap => simp only [List.sum_cons];omega
  | trans _ _ ih jh => exact ih.trans jh

theorem subsetBit {xs ys : List Nat} (nd : xs.Nodup)
    (sublist : ∀ v ∈ xs, v ∈ ys) : (bits ys).testBit xs.sum=true := by
  induction ys generalizing xs with
  | nil =>
    cases xs with
    | nil => rfl
    | cons x xs => have h := sublist x (by simp); simp at h
  | cons y ys ih =>
    rw [bits,Nat.testBit_or,Bool.or_eq_true]
    by_cases h : y ∈ xs
    · right
      have e := permSum (List.perm_cons_erase h)
      rw [e,List.sum_cons,Nat.testBit_shiftLeft]
      have r : ∀ v ∈ xs.erase y, v ∈ ys := by
        intro v hv
        obtain ⟨ne,mem⟩ := nd.mem_erase_iff.mp hv
        exact (List.mem_cons.mp (sublist v mem)).resolve_left ne
      have ok := ih (List.nodup_cons.mp ((List.perm_cons_erase h).nodup nd)).2 r
      rw [show y+(xs.erase y).sum-y=(xs.erase y).sum by omega,ok]
      simp
    · left
      apply ih nd
      intro v hv
      rcases List.mem_cons.mp (sublist v hv) with rfl | hy
      · contradiction
      exact hy

def marks : List Nat → Nat
 | [] => 0
 | x::xs => 2^x ||| marks xs
theorem hit {n : Nat} {xs : List Nat} (h : (marks xs).testBit n=true) : n∈xs := by
  induction xs with
  | nil => simp [marks] at h
  | cons x xs ih =>
    simp only [marks,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] at h
    rcases h with e|t
    · simp [e]
    exact List.mem_cons_of_mem x (ih t)
end Close
