import Zone120_334319251_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_334319251_2097152
theorem rectangle : Rect 120 334319251 2097152 0 120 := Zone120_334319251_2097152_0_120.covered
theorem covered : Span 40118310120 40369968360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_334319251_2097152
