import Zone120_363679379_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_363679379_2097152
theorem rectangle : Rect 120 363679379 2097152 0 120 := Zone120_363679379_2097152_0_120.covered
theorem covered : Span 43641525480 43893183720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_363679379_2097152
