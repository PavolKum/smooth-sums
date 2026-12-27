import Std
/-!
No giant bitset. Test one proposed sum by descending over a permutation
of each allowed window. The order and any redundant entries are untrusted.
The only obligation for the hint is that it contains each eligible value.
-/
set_option autoImplicit false
set_option maxRecDepth 8192
namespace Reject

def Fits (p q extra n : Nat) : Prop :=
  ∃ xs : List Nat, xs ≠ [] ∧ xs.Nodup ∧ xs.sum = n ∧
    (∀ v ∈ xs, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧
    (∀ u ∈ xs, ∀ v ∈ xs, q*u + extra ≤ p*v)

def divisor : List Nat → Nat
  | [] => 0
  | a::tail => Nat.gcd a (divisor tail)

def search : List Nat → Nat → Bool
  | [], t => Nat.beq t 0
  | a::tail, t =>
    Nat.ble t (a+tail.sum) && Nat.beq (t % divisor (a::tail)) 0 &&
      (search tail t || (Nat.ble a t && search tail (t-a)))

theorem permSum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [List.sum_cons,ih]
  | swap => simp only [List.sum_cons]; omega
  | trans _ _ ih jh => exact ih.trans jh

theorem divide {v : Nat} {xs : List Nat} (h : v ∈ xs) : divisor xs ∣ v := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    rw [divisor]
    rcases List.mem_cons.mp h with rfl | m
    · exact Nat.gcd_dvd_left _ _
    · exact Nat.dvd_trans (Nat.gcd_dvd_right _ _) (ih m)

theorem divideSum {xs ys : List Nat} (inc : ∀ v ∈ xs, v ∈ ys) : divisor ys ∣ xs.sum := by
  induction xs with
  | nil => exact Nat.dvd_zero _
  | cons x xs ih =>
    rw [List.sum_cons]
    exact Nat.dvd_add (divide (inc x (by simp))) (ih (fun v h => inc v (List.mem_cons_of_mem _ h)))

theorem remove {xs : List Nat} {v : Nat} (nd : xs.Nodup) (mem : v ∈ xs) :
    (xs.erase v).Nodup ∧ xs.sum = v + (xs.erase v).sum :=
  ⟨(List.nodup_cons.mp ((List.perm_cons_erase mem).nodup nd)).2,
    (permSum (List.perm_cons_erase mem)).trans (List.sum_cons)⟩

theorem found {xs ys : List Nat} (nd : xs.Nodup) (inc : ∀ v ∈ xs, v ∈ ys) :
    xs.sum ≤ ys.sum ∧ search ys xs.sum = true := by
  induction ys generalizing xs with
  | nil =>
    cases xs with
    | nil => exact ⟨Nat.le_refl _, rfl⟩
    | cons x xs => have h := inc x (by simp); simp at h
  | cons y ys ih =>
    have div : Nat.beq (xs.sum % divisor (y::ys)) 0 = true := by
      rw [Nat.mod_eq_zero_of_dvd (divideSum inc)]
      rfl
    rw [List.sum_cons, search, Bool.and_eq_true, Bool.and_eq_true, Bool.or_eq_true]
    by_cases h : y ∈ xs
    · obtain ⟨nd',s⟩ := remove nd h
      have tail : ∀ v ∈ xs.erase y, v ∈ ys := by
        intro v hv
        obtain ⟨ne,m⟩ := nd.mem_erase_iff.mp hv
        exact (List.mem_cons.mp (inc v m)).resolve_left ne
      obtain ⟨le,t⟩ := ih nd' tail
      have b : xs.sum ≤ y + ys.sum := by omega
      refine ⟨b, ⟨Nat.ble_eq_true_of_le b, div⟩, Or.inr ?_⟩
      rw [Bool.and_eq_true,show xs.sum-y = (xs.erase y).sum by omega]
      exact ⟨Nat.ble_eq_true_of_le (by omega), t⟩
    · obtain ⟨le,t⟩ := ih nd (by
        intro v m
        rcases List.mem_cons.mp (inc v m) with rfl | rest
        · contradiction
        · exact rest)
      have b : xs.sum ≤ y + ys.sum := by omega
      exact ⟨b, ⟨Nat.ble_eq_true_of_le b, div⟩, Or.inl t⟩

def ordered : List Nat → Bool
  | [] | [_] => true
  | x::y::xs => Nat.ble x y && ordered (y::xs)

theorem orderedHead (x : Nat) (xs : List Nat) (h : ordered (x::xs) = true) :
    ∀ v ∈ xs, x ≤ v ∧ ordered xs = true := by
  induction xs generalizing x with
  | nil => simp
  | cons y ys ih =>
    rw [ordered, Bool.and_eq_true] at h
    have b := Nat.le_of_ble_eq_true h.1
    intro v hv
    refine ⟨?_, h.2⟩
    rcases List.mem_cons.mp hv with rfl | t
    · exact b
    · exact Nat.le_trans b (ih y h.2 v t).1

theorem orderedTail {a : Nat} {ys : List Nat} (h : ordered (a::ys) = true) :
    ordered ys = true := by
  cases ys with
  | nil => rfl
  | cons b ys => exact (orderedHead a _ h b (by simp)).2

def covers (p q extra a : Nat) (hint : List Nat) : List Nat → Bool
  | [] => true
  | v::vs => bif Nat.ble (q*v+extra) (p*a)
             then hint.contains v && covers p q extra a hint vs
             else true

theorem coversOK {p q extra a : Nat} {hint ys : List Nat}
    (h : ordered ys = true) (check : covers p q extra a hint ys = true) :
    ∀ u ∈ ys, q*u+extra ≤ p*a → u ∈ hint := by
  induction ys with
  | nil => simp
  | cons v vs ih =>
    intro u m t
    have b : v ≤ u := by
      rcases List.mem_cons.mp m with rfl | m
      · exact Nat.le_refl _
      · exact (orderedHead v vs h u m).1
    have ok := Nat.ble_eq_true_of_le (Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left q b) extra) t)
    rw [covers,ok,cond_true,Bool.and_eq_true] at check
    rcases List.mem_cons.mp m with rfl | m
    · simpa using check.1
    · exact ih (orderedTail h) check.2 u m t

def checked (p q extra n : Nat) : List Nat → List (List Nat) → Bool
  | [], _ => true
  | _::_, [] => false
  | a::xs, hint::hints =>
    covers p q extra a hint xs && !(search hint (n-a)) && checked p q extra n xs hints

theorem excluded {p q extra n : Nat} {pool xs : List Nat} {hints : List (List Nat)}
    (ord : ordered pool = true) (h : checked p q extra n pool hints = true)
    (nonempty : xs ≠ []) (nd : xs.Nodup) (s : xs.sum = n)
    (inc : ∀ v ∈ xs, v ∈ pool) (r : ∀ u ∈ xs, ∀ v ∈ xs, q*u+extra ≤ p*v) : False := by
  induction pool generalizing hints with
  | nil =>
    cases xs with
    | nil => exact nonempty rfl
    | cons x xs => have h := inc x (by simp); simp at h
  | cons a pool ih =>
    cases hints with
    | nil => simp [checked] at h
    | cons hint hints =>
      rw [checked,Bool.and_eq_true,Bool.and_eq_true] at h
      by_cases ha : a ∈ xs
      · obtain ⟨nd',e⟩ := remove nd ha
        have t := (found (ys:=hint) nd' (by
          intro v hv
          obtain ⟨ne,m⟩ := nd.mem_erase_iff.mp hv
          exact coversOK (orderedTail ord) h.1.1 v ((List.mem_cons.mp (inc v m)).resolve_left ne) (r v m a ha))).2
        have impossible := h.1.2
        rw [show (xs.erase a).sum = n-a by omega] at t
        rw [t] at impossible
        contradiction
      · apply ih (orderedTail ord) h.2
        intro v m
        rcases List.mem_cons.mp (inc v m) with rfl | t
        · contradiction
        · exact t

def partOK (p q extra n : Nat) (rest : List Nat) : List Nat → List (List Nat) → Bool
  | [], _ => true
  | _::_, [] => false
  | a::xs, hint::hints =>
    covers p q extra a hint (xs ++ rest) && !(search hint (n-a)) && partOK p q extra n rest xs hints

theorem join {p q extra n : Nat} {rest part : List Nat} {hints other : List (List Nat)}
    (localProof : partOK p q extra n rest part hints = true) (len : hints.length = part.length)
    (remaining : checked p q extra n rest other = true) :
    checked p q extra n (part ++ rest) (hints ++ other) = true := by
  induction part generalizing hints with
  | nil =>
    have h : hints = [] := by simpa using len
    rw [h];exact remaining
  | cons a xs ih =>
    cases hints with
    | nil => simp at len
    | cons h hs =>
      rw [partOK,Bool.and_eq_true] at localProof
      rw [List.cons_append,List.cons_append,checked,Bool.and_eq_true]
      exact ⟨localProof.1,ih localProof.2 (by simpa using len)⟩

-- Membership in a sorted subsequence, used only in the forward direction.
def included : List Nat → List Nat → Bool
  | [], _ => true
  | _::_, [] => false
  | x::xs, y::ys => bif Nat.beq x y then included xs ys else included (x::xs) ys

theorem member : ∀ (ys xs : List Nat), included xs ys = true → ∀ x ∈ xs, x ∈ ys
  | _, [], _, v, hv => by simp at hv
  | [], _::_, h, _, _ => by simp [included] at h
  | y::ys, x::xs, h, v, hv => by
    cases e : Nat.beq x y with
    | true =>
      rw [included,e,cond_true] at h
      rcases List.mem_cons.mp hv with u | t
      · exact List.mem_cons.mpr (Or.inl (u.trans (Nat.eq_of_beq_eq_true e)))
      · exact List.mem_cons_of_mem _ (member ys xs h v t)
    | false =>
      rw [included,e,cond_false] at h
      exact List.mem_cons_of_mem _ (member ys (x::xs) h v hv)

def closed (pool : List Nat) (n b : Nat) : Bool :=
  included ((pool.filter (fun v => Nat.ble (b*v) n)).map (fun v => b*v)) pool

theorem grow {pool : List Nat} {n b u : Nat} (h : closed pool n b = true)
    (m : u ∈ pool) (le : b*u ≤ n) : b*u ∈ pool :=
  member pool _ h _ (List.mem_map.mpr ⟨u, List.mem_filter.mpr ⟨m, Nat.ble_eq_true_of_le le⟩,rfl⟩)

theorem impossible {p q extra n : Nat} {pool : List Nat} {hints : List (List Nat)}
    (one : 1 ∈ pool) (two : closed pool n 2 = true)
    (three : closed pool n 3 = true) (five : closed pool n 5 = true)
    (ord : ordered pool = true) (h : checked p q extra n pool hints = true) :
    ¬ Fits p q extra n := by
  rintro ⟨xs,ne,nd,s,smooth,r⟩
  apply excluded ord h ne nd s _ r
  intro v hv
  have le : v ≤ n := by
    have t := (remove nd hv).2
    omega
  obtain ⟨i,j,k,rfl⟩ := smooth v hv
  clear hv
  induction k with
  | succ k ih =>
    rw [Nat.pow_succ,Nat.mul_comm (5^k) 5,← Nat.mul_assoc,Nat.mul_comm _ 5,Nat.mul_assoc] at le ⊢
    exact grow five (ih (by omega)) le
  | zero =>
    simp only [Nat.pow_zero,Nat.mul_one] at le ⊢
    induction j with
    | succ j ih =>
      rw [Nat.pow_succ,Nat.mul_comm (3^j) 3,← Nat.mul_assoc,Nat.mul_comm _ 3,Nat.mul_assoc] at le ⊢
      exact grow three (ih (by omega)) le
    | zero =>
      simp only [Nat.pow_zero,Nat.mul_one] at le ⊢
      induction i with
      | succ i ih =>
        rw [Nat.pow_succ,Nat.mul_comm] at le ⊢
        exact grow two (ih (by omega)) le
      | zero => exact one

end Reject
