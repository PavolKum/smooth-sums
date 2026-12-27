import SevenEnd
import Reject
/-!
# Join: the 7/6 last-miss statement in one predicate

Combines
* a closed last-miss rejection (`Reject.Fits 7 6 0 n` is false; supplied as a hypothesis,
  or as the boolean certificate consumed by `Reject.impossible`),
* two finite coverage premises (`Oct.Four.Initial`, the three 7/6 groups, and `Middle n`,
  every `m` with `n < m < 365897128500`), both generic hypotheses,
* the infinite theorem `Oct.Four.tail` (every `m ≥ 365897128500` is `Rep 7 6`, given `Initial`),

into `LastMiss 7 6 n`, stated with the single predicate `Oct.Rep 7 6` only.

The bridge is `fits_iff_rep`: exponent triples `2^i*3^j*5^k` (used by `Reject`) coincide with the
inductive `Oct.Smooth` (used by `Oct`).  Lean 4.24 core, no `sorry`, no new axioms.
-/
set_option autoImplicit false
namespace Join
open Oct Oct.Four

/-! ## 1. Exponent triples versus the inductive `Smooth` -/

theorem smooth_two {n : Nat} (h : Smooth n) : Smooth (2*n) := by
  rw [Nat.two_mul]; exact Smooth.two h

theorem smooth_three {n : Nat} (h : Smooth n) : Smooth (3*n) := by
  have e : 3*n = n+n+n := by omega
  rw [e]; exact Smooth.three h

theorem smooth_of_triple (i j k : Nat) : Smooth (2^i*3^j*5^k) := by
  induction k with
  | zero =>
    rw [Nat.pow_zero, Nat.mul_one]
    induction j with
    | zero =>
      rw [Nat.pow_zero, Nat.mul_one]
      induction i with
      | zero => rw [Nat.pow_zero]; exact Smooth.one
      | succ i ih => rw [Nat.pow_succ, Nat.mul_comm (2^i) 2]; exact smooth_two ih
    | succ j ih =>
      rw [Nat.pow_succ, ← Nat.mul_assoc (2^i) (3^j) 3, Nat.mul_comm (2^i*3^j) 3]
      exact smooth_three ih
  | succ k ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc (2^i*3^j) (5^k) 5, Nat.mul_comm (2^i*3^j*5^k) 5]
    exact Smooth.five ih

theorem triple_of_smooth {n : Nat} (h : Smooth n) : ∃ i j k : Nat, n = 2^i*3^j*5^k := by
  induction h with
  | one => exact ⟨0, 0, 0, by decide⟩
  | two _ ih =>
    obtain ⟨i, j, k, rfl⟩ := ih
    refine ⟨i+1, j, k, ?_⟩
    rw [Nat.pow_succ, Nat.mul_right_comm (2^i) 2 (3^j), Nat.mul_right_comm (2^i*3^j) 2 (5^k)]
    generalize 2^i*3^j*5^k = x
    omega
  | three _ ih =>
    obtain ⟨i, j, k, rfl⟩ := ih
    refine ⟨i, j+1, k, ?_⟩
    rw [Nat.pow_succ, ← Nat.mul_assoc (2^i) (3^j) 3, Nat.mul_right_comm (2^i*3^j) 3 (5^k)]
    generalize 2^i*3^j*5^k = x
    omega
  | five _ ih =>
    obtain ⟨i, j, k, rfl⟩ := ih
    refine ⟨i, j, k+1, ?_⟩
    rw [Nat.pow_succ, ← Nat.mul_assoc (2^i*3^j) (5^k) 5, Nat.mul_comm (2^i*3^j*5^k) 5]

theorem smooth_iff (n : Nat) : Smooth n ↔ ∃ i j k : Nat, n = 2^i*3^j*5^k :=
  ⟨triple_of_smooth, fun ⟨i, j, k, e⟩ => e ▸ smooth_of_triple i j k⟩

/-- The rejection's predicate (closed, `extra = 0`) is exactly `Oct.Rep`, for every ratio. -/
theorem fits_iff_rep (P Q n : Nat) : Reject.Fits P Q 0 n ↔ Rep P Q n := by
  constructor
  · rintro ⟨xs, ne, nd, s, sm, r⟩
    refine ⟨xs, ne, nd, s, fun v hv => (smooth_iff v).mpr (sm v hv), fun u hu v hv => ?_⟩
    have t := r u hu v hv
    rwa [Nat.add_zero] at t
  · rintro ⟨xs, ne, nd, s, sm, r⟩
    refine ⟨xs, ne, nd, s, fun v hv => (smooth_iff v).mp (sm v hv), fun u hu v hv => ?_⟩
    rw [Nat.add_zero]
    exact r u hu v hv

/-! ## 2. At 7/6 the closed and strict versions coincide (7 divides no 5-smooth number) -/

theorem smooth_mod_seven {n : Nat} (h : Smooth n) : n % 7 ≠ 0 := by
  induction h with
  | one => decide
  | two _ ih => omega
  | three _ ih => omega
  | five _ ih => omega

theorem strict_iff_closed (n : Nat) : Reject.Fits 7 6 1 n ↔ Reject.Fits 7 6 0 n := by
  constructor
  · rintro ⟨xs, ne, nd, s, sm, r⟩
    exact ⟨xs, ne, nd, s, sm, fun u hu v hv => by have t := r u hu v hv; omega⟩
  · rintro ⟨xs, ne, nd, s, sm, r⟩
    refine ⟨xs, ne, nd, s, sm, fun u hu v hv => ?_⟩
    have t := r u hu v hv
    have m := smooth_mod_seven ((smooth_iff u).mpr (sm u hu))
    omega

/-! ## 3. The last-miss predicate -/

/-- `n` is the last integer missed at closed ratio `P/Q`: `n` is not represented and every larger
integer is.  One predicate, `Rep P Q`, on both sides. -/
def LastMiss (P Q n : Nat) : Prop := ¬ Rep P Q n ∧ ∀ m, n < m → Rep P Q m

/-- At most one integer is the last miss, so `LastMiss` pins down `N(P/Q)` when it holds. -/
theorem lastMiss_unique {P Q n n' : Nat} (h : LastMiss P Q n) (h' : LastMiss P Q n') : n = n' := by
  rcases Nat.lt_trichotomy n n' with lt | eq | gt
  · exact absurd (h.2 n' lt) h'.1
  · exact eq
  · exact absurd (h'.2 n gt) h.1

/-- Second finite coverage premise: everything strictly between `n` and the start of `tail`. -/
def Middle (n : Nat) : Prop := ∀ m, n < m → m < 365897128500 → Rep 7 6 m

/-! ## 4. The join -/

/-- Generic join: any closed rejection of `n`, the three groups and the middle range give
`LastMiss 7 6 n`.  No hypothesis is about a specific candidate. -/
theorem lastMiss7_of {n : Nat} (reject : ¬ Reject.Fits 7 6 0 n) (init : Initial) (middle : Middle n) :
    LastMiss 7 6 n := by
  refine ⟨fun h => reject ((fits_iff_rep 7 6 n).mpr h), fun m lt => ?_⟩
  by_cases lo : 365897128500 ≤ m
  · exact tail init m lo
  · exact middle m lt (by omega)

/-- The candidate 11880262287, rejection supplied as the predicate. -/
theorem lastMiss7 (reject : ¬ Reject.Fits 7 6 0 11880262287) (init : Initial)
    (middle : Middle 11880262287) : LastMiss 7 6 11880262287 :=
  lastMiss7_of reject init middle

/-- The candidate 11880262287, rejection supplied as the generic certificate of
`Reject.impossible` (any pool and hints that pass the boolean checks). -/
theorem lastMiss7_cert (pool : List Nat) (hints : List (List Nat))
    (one : 1 ∈ pool) (two : Reject.closed pool 11880262287 2 = true)
    (three : Reject.closed pool 11880262287 3 = true)
    (five : Reject.closed pool 11880262287 5 = true)
    (ord : Reject.ordered pool = true)
    (cert : Reject.checked 7 6 0 11880262287 pool hints = true)
    (init : Initial) (middle : Middle 11880262287) : LastMiss 7 6 11880262287 :=
  lastMiss7_of (Reject.impossible one two three five ord cert) init middle

/-- Under the same premises, 11880262287 is the only integer satisfying the predicate. -/
theorem lastMiss7_exactly (reject : ¬ Reject.Fits 7 6 0 11880262287) (init : Initial)
    (middle : Middle 11880262287) (n : Nat) : LastMiss 7 6 n ↔ n = 11880262287 := by
  have h := lastMiss7 reject init middle
  constructor
  · intro h'; exact lastMiss_unique h' h
  · intro e; rw [e]; exact h

/-- The strict reading gives the same last miss: a strict rejection is as good as a closed one at 7/6. -/
theorem lastMiss7_strict (reject : ¬ Reject.Fits 7 6 1 11880262287) (init : Initial)
    (middle : Middle 11880262287) : LastMiss 7 6 11880262287 :=
  lastMiss7_of (fun h => reject ((strict_iff_closed _).mpr h)) init middle

#print axioms fits_iff_rep
#print axioms strict_iff_closed
#print axioms lastMiss7_of
#print axioms lastMiss7
#print axioms lastMiss7_cert
#print axioms lastMiss7_exactly
#print axioms lastMiss7_strict
end Join
