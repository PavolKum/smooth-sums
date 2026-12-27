import Reject
/- Check the coverage of the available terms once for a whole list
   of targets. Only the residual sum search depends on each target. -/
set_option autoImplicit false
namespace Reject.Many

def rejects (lo : Nat) (targets : List Nat) (a : Nat) (h : List Nat) : Bool :=
  Nat.ble (a+h.sum+1) lo || targets.all (fun n => !(Nat.ble a n && search h (n-a)))

def batch (p q lo : Nat) (ns : List Nat) : List Nat → List (List Nat) → Bool
  | [],_ => true
  | _::_,[] => false
  | a::xs,h::hs => covers p q 0 a h xs && rejects lo ns a h && batch p q lo ns xs hs

def piece (p q lo : Nat) (ns rest : List Nat) : List Nat → List (List Nat) → Bool
  | [],_ => true
  | _::_,[] => false
  | a::xs,h::hs => covers p q 0 a h (xs++rest) && rejects lo ns a h && piece p q lo ns rest xs hs

theorem join {p q lo : Nat} {ns rest part : List Nat} {hints tail : List (List Nat)}
    (localProof : piece p q lo ns rest part hints = true) (len : hints.length = part.length)
    (remaining : batch p q lo ns rest tail = true) :
    batch p q lo ns (part++rest) (hints++tail) = true := by
  induction part generalizing hints with
  | nil =>
    have h : hints=[] := by simpa using len
    rw [h];exact remaining
  | cons a xs ih =>
    cases hints with
    | nil => simp [piece] at localProof
    | cons h hs =>
      rw [piece,Bool.and_eq_true] at localProof
      rw [List.cons_append,List.cons_append,batch,Bool.and_eq_true]
      exact ⟨localProof.1,ih localProof.2 (by simpa using len)⟩

theorem exclude {p q lo n : Nat} {ns pool xs : List Nat} {hints : List (List Nat)}
    (memberN : n ∈ ns) (low : lo ≤ n)
    (ord : ordered pool = true) (h : batch p q lo ns pool hints = true)
    (nonempty : xs ≠ []) (nd : xs.Nodup) (s : xs.sum = n)
    (inc : ∀ v ∈ xs, v ∈ pool) (r : ∀ u ∈ xs, ∀ v ∈ xs, q*u+0 ≤ p*v) : False := by
  induction pool generalizing hints with
  | nil =>
    cases xs with
    | nil => exact nonempty rfl
    | cons x xs => have h := inc x (by simp); simp at h
  | cons a pool ih =>
    cases hints with
    | nil => simp [batch] at h
    | cons hint hints =>
      rw [batch,Bool.and_eq_true,Bool.and_eq_true] at h
      by_cases ha : a ∈ xs
      · obtain ⟨nd',e⟩ := remove nd ha
        obtain ⟨size,t⟩ := found (ys:=hint) nd' (by
          intro v hv
          obtain ⟨ne,m⟩ := nd.mem_erase_iff.mp hv
          exact coversOK (orderedTail ord) h.1.1 v ((List.mem_cons.mp (inc v m)).resolve_left ne) (r v m a ha))
        have bad := h.1.2
        rw [rejects,Bool.or_eq_true] at bad
        rcases bad with small|all
        · have := Nat.le_of_ble_eq_true small
          omega
        · have u := List.all_eq_true.mp all n memberN
          rw [show (xs.erase a).sum = n-a by omega] at t
          rw [Nat.ble_eq_true_of_le (show a ≤ n by omega),t] at u
          contradiction
      · apply ih (orderedTail ord) h.2
        intro v m
        rcases List.mem_cons.mp (inc v m) with rfl | t
        · contradiction
        · exact t

theorem allMiss {p q lo hi : Nat} {ns pool : List Nat} {hints : List (List Nat)}
    (one : 1 ∈ pool) (two : closed pool hi 2 = true)
    (three : closed pool hi 3 = true) (five : closed pool hi 5 = true)
    (ord : ordered pool = true) (h : batch p q lo ns pool hints = true)
    (bounds : ns.all (fun n => Nat.ble lo n && Nat.ble n hi) = true) :
    ∀ n ∈ ns, ¬ Fits p q 0 n := by
  rintro n hn ⟨xs,ne,nd,s,smooth,r⟩
  have pair := List.all_eq_true.mp bounds n hn
  rw [Bool.and_eq_true] at pair
  have high := Nat.le_of_ble_eq_true pair.2
  apply exclude hn (Nat.le_of_ble_eq_true pair.1) ord h ne nd s _ r
  intro v hv
  have le : v ≤ hi := by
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
      rw [Nat.pow_succ,← Nat.mul_assoc,Nat.mul_comm _ 3] at le ⊢
      exact grow three (ih (by omega)) le
    | zero =>
      simp only [Nat.pow_zero,Nat.mul_one] at le ⊢
      induction i with
      | succ i ih =>
        rw [Nat.pow_succ,Nat.mul_comm] at le ⊢
        exact grow two (ih (by omega)) le
      | zero => exact one

-- A true sum in a batch must cause rejection of that batch certificate.
example : rejects 15 [16,17,18] 8 [9] = false := by decide +kernel
example : rejects 15 [16,18] 8 [9] = true := by decide +kernel
example : rejects 18 [18,19] 8 [9] = true := by decide +kernel
example : rejects 15 [16,18] 18 [20] = false := by decide +kernel
#print axioms allMiss
end Reject.Many
