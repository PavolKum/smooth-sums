import Main54
import Join
import S0
import S1
import S2
import S3
import S4
import S5
import S6
import S7
import S8
import S9
import S10
import S11
import S12

set_option autoImplicit false
set_option Elab.async false
/-! Full classification. The slabs cover 4,820,632 through 511,134,528.
Seg.R0 through R4 and Seg.launch cover 511,134,529 through 6,056,373,058.
The doubling argument reaches every integer from 2,589,760,945 onward. -/
namespace E54
open Close
open E54.Lower54 (E)

/-- Initial band in representation form. -/
theorem band_opus1 : PlainBand 184320000 2589760945 6056373058 := by
  intro m lo hi
  obtain ⟨ys, nd, s, sm, win⟩ := Seg.launch m lo hi
  exact ⟨ys, nd, s, fun a ha => ⟨sm a ha, (win a ha).1, (win a ha).2⟩⟩

theorem v0 : Seg.R0.w.all (fun v => mark 60 v && (Nat.ble 27337500 v && Nat.ble (4*v) (5*27337500))) = true := by
  decide +kernel
theorem v1 : Seg.R1.w.all (fun v => mark 60 v && (Nat.ble 30720000 v && Nat.ble (4*v) (5*30720000))) = true := by
  decide +kernel
theorem v2 : Seg.R2.w.all (fun v => mark 60 v && (Nat.ble 40960000 v && Nat.ble (4*v) (5*40960000))) = true := by
  decide +kernel
theorem v3 : Seg.R3.w.all (fun v => mark 60 v && (Nat.ble 55987200 v && Nat.ble (4*v) (5*55987200))) = true := by
  decide +kernel
theorem v4 : Seg.R4.w.all (fun v => mark 60 v && (Nat.ble 92160000 v && Nat.ble (4*v) (5*92160000))) = true := by
  decide +kernel

/-- Five single-window runs. -/
theorem runs (m : Nat) (lo : 511134529 ≤ m) (hi : m ≤ 2589760944) : Weak m 5 4 := by
  by_cases a0 : m ≤ 535696072
  · exact Seg.weakOfHas v0 (Seg.R0.band m (by omega) a0)
  by_cases a1 : m ≤ 671690820
  · exact Seg.weakOfHas v1 (Seg.R1.band m (by omega) a1)
  by_cases a2 : m ≤ 990318781
  · exact Seg.weakOfHas v2 (Seg.R2.band m (by omega) a2)
  by_cases a3 : m ≤ 1402334440
  · exact Seg.weakOfHas v3 (Seg.R3.band m (by omega) a3)
  exact Seg.weakOfHas v4 (Seg.R4.band m (by omega) (by omega))

/-- The 13 slabs. Even targets from 9,641,264 on are reached by doubling a smaller representation. -/
theorem bridge_low (m : Nat) (lo : 4820632 ≤ m) (hi : m ≤ 511134528) : Weak m 5 4 := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases ev : m % 2 = 0 ∧ 9641264 ≤ m
    · have h := ih (m/2) (by omega) (by omega) (by omega)
      have e : m/2 + m/2 = m := by omega
      rw [← e]
      exact Seg.weakDouble h
    by_cases c0 : m ≤ 7225343
    · exact Seg.S0.cov m lo c0 (Or.inl rfl)
    by_cases c1 : m ≤ 10838015
    · exact Seg.S1.cov m (by omega) c1 (Or.inl rfl)
    have od : m % 2 = 1 := by omega
    by_cases c2 : m ≤ 16257023
    · exact Seg.S2.cov m (by omega) c2 (Seg.selOdd (by decide) od)
    by_cases c3 : m ≤ 24383487
    · exact Seg.S3.cov m (by omega) c3 (Seg.selOdd (by decide) od)
    by_cases c4 : m ≤ 36573183
    · exact Seg.S4.cov m (by omega) c4 (Seg.selOdd (by decide) od)
    by_cases c5 : m ≤ 54857727
    · exact Seg.S5.cov m (by omega) c5 (Seg.selOdd (by decide) od)
    by_cases c6 : m ≤ 82284543
    · exact Seg.S6.cov m (by omega) c6 (Seg.selOdd (by decide) od)
    by_cases c7 : m ≤ 123424767
    · exact Seg.S7.cov m (by omega) c7 (Seg.selOdd (by decide) od)
    by_cases c8 : m ≤ 134217727
    · exact Seg.S8.cov m (by omega) c8 (Seg.selOdd (by decide) od)
    by_cases c9 : m ≤ 201326591
    · exact Seg.S9.cov m (by omega) c9 (Seg.selOdd (by decide) od)
    by_cases c10 : m ≤ 301989887
    · exact Seg.S10.cov m (by omega) c10 (Seg.selOdd (by decide) od)
    by_cases c11 : m ≤ 452984831
    · exact Seg.S11.cov m (by omega) c11 (Seg.selOdd (by decide) od)
    exact Seg.S12.cov m (by omega) hi (Seg.selOdd (by decide) od)

/-- The finite bridge hypothesis of `cutoff_if`, now proved. -/
theorem bridge : Bridge 2589760945 := by
  intro m lo hi
  apply (specification m (by omega)).mpr
  by_cases c : m ≤ 511134528
  · exact bridge_low m lo c
  · exact runs m (by omega) (by omega)

/-- **Cutoff.** Every integer from 4,820,632 on is a sum of distinct 5-smooth numbers whose largest term is at
    most 5/4 of the smallest; 4,820,631 is not. -/
theorem cutoff : (∀ n : Nat, 4820632 ≤ n → Fits n) ∧ ¬ Fits 4820631 := cutoff_if band_opus1 bridge

/-- **Classification.** A positive integer is representable exactly when its bit in `E` is clear. -/
theorem classification (n : Nat) (pos : 0 < n) : Fits n ↔ E.testBit n = false :=
  classification_if band_opus1 bridge n pos

/-- The exceptions as a list (defined from `E`, not evaluated by the kernel). -/
def exceptions : List Nat := (List.range 4820632).filter (fun n => E.testBit n)

theorem mem_exceptions (n : Nat) : n ∈ exceptions ↔ E.testBit n = true := by
  unfold exceptions
  rw [List.mem_filter, List.mem_range]
  constructor
  · exact fun h => h.2
  · intro h
    refine ⟨?_, h⟩
    apply Nat.lt_of_not_le
    intro big
    rw [E_above n big] at h
    exact Bool.noConfusion h

/-- The exceptions are exactly the members of a duplicate-free list. Count54 proves its length. -/
theorem exceptions_spec :
    exceptions.Nodup ∧ ∀ n : Nat, 0 < n → (n ∈ exceptions ↔ ¬ Fits n) := by
  refine ⟨List.Nodup.sublist List.filter_sublist List.nodup_range, ?_⟩
  intro n pos
  rw [mem_exceptions, classification n pos]
  cases E.testBit n <;> simp

#check @cutoff
#check @classification
#check @exceptions_spec
#print axioms band_opus1
#print axioms bridge
#print axioms cutoff
#print axioms classification
#print axioms exceptions_spec
end E54
