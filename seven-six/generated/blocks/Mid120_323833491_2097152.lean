import Zone120_323833491_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_323833491_2097152
theorem rectangle : Rect 120 323833491 2097152 0 120 := Zone120_323833491_2097152_0_120.covered
theorem covered : Span 38860018920 39111677160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_323833491_2097152
