import PartSevenP27
set_option autoImplicit false
set_option maxRecDepth 32000
set_option Elab.async false
set_option maxHeartbeats 4000000
namespace Reject.Seven
theorem hasOne : 1 ∈ pool0 := member pool0 [1] (by decide +kernel) 1 (by simp)
theorem grows2 : closed pool0 11880262287 2 = true := by decide +kernel
theorem grows3 : closed pool0 11880262287 3 = true := by decide +kernel
theorem grows5 : closed pool0 11880262287 5 = true := by decide +kernel
theorem sorted : ordered pool0 = true := by decide +kernel
theorem lastFails : ¬ Fits 7 6 0 11880262287 :=
  impossible hasOne grows2 grows3 grows5 sorted success0
#check @lastFails
#print axioms lastFails
end Reject.Seven
