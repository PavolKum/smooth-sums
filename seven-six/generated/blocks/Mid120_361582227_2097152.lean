import Zone120_361582227_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_361582227_2097152
theorem rectangle : Rect 120 361582227 2097152 0 120 := Zone120_361582227_2097152_0_120.covered
theorem covered : Span 43389867240 43641525480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_361582227_2097152
