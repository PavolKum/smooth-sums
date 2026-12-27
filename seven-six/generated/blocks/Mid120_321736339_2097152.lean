import Zone120_321736339_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_321736339_2097152
theorem rectangle : Rect 120 321736339 2097152 0 120 := Zone120_321736339_2097152_0_120.covered
theorem covered : Span 38608360680 38860018920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_321736339_2097152
