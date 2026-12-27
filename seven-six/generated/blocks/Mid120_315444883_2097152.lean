import Zone120_315444883_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_315444883_2097152
theorem rectangle : Rect 120 315444883 2097152 0 120 := Zone120_315444883_2097152_0_120.covered
theorem covered : Span 37853385960 38105044200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_315444883_2097152
