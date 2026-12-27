import Launch
import R0
import R1
import R2
import R3
import R4
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
/-- m is a sum of distinct integers from the closed window [L, 5L/4], all of them 5-smooth by the lists below -/
theorem join (m : Nat) (h1 : 511134529 ≤ m) (h2 : m ≤ 6056373058) : Has R0.w m ∨ Has R1.w m ∨ Has R2.w m ∨ Has R3.w m ∨ Has R4.w m ∨ Has w m := by
  by_cases a0 : m ≤ 535696072
  · exact .inl (R0.band m (by omega) a0)
  by_cases a1 : m ≤ 671690820
  · exact .inr (.inl (R1.band m (by omega) a1))
  by_cases a2 : m ≤ 990318781
  · exact .inr (.inr (.inl (R2.band m (by omega) a2)))
  by_cases a3 : m ≤ 1402334440
  · exact .inr (.inr (.inr (.inl (R3.band m (by omega) a3))))
  by_cases a4 : m ≤ 2629419426
  · exact .inr (.inr (.inr (.inr (.inl (R4.band m (by omega) a4)))))
  exact .inr (.inr (.inr (.inr (.inr (band m (by omega) h2)))))
theorem win0 : R0.w.all (fun v => decide (27337500 ≤ v ∧ 4*v ≤ 5*27337500)) = true := by decide +kernel
theorem win1 : R1.w.all (fun v => decide (30720000 ≤ v ∧ 4*v ≤ 5*30720000)) = true := by decide +kernel
theorem win2 : R2.w.all (fun v => decide (40960000 ≤ v ∧ 4*v ≤ 5*40960000)) = true := by decide +kernel
theorem win3 : R3.w.all (fun v => decide (55987200 ≤ v ∧ 4*v ≤ 5*55987200)) = true := by decide +kernel
theorem win4 : R4.w.all (fun v => decide (92160000 ≤ v ∧ 4*v ≤ 5*92160000)) = true := by decide +kernel
#print axioms join
end Seg
