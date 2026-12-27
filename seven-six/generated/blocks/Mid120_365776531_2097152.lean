import Zone120_365776531_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_365776531_2097152
theorem rectangle : Rect 120 365776531 2097152 0 120 := Zone120_365776531_2097152_0_120.covered
theorem covered : Span 43893183720 44144841960 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_365776531_2097152
