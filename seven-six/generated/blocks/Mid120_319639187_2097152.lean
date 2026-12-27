import Zone120_319639187_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_319639187_2097152
theorem rectangle : Rect 120 319639187 2097152 0 120 := Zone120_319639187_2097152_0_120.covered
theorem covered : Span 38356702440 38608360680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_319639187_2097152
