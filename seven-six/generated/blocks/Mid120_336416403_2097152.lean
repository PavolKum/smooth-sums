import Zone120_336416403_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_336416403_2097152
theorem rectangle : Rect 120 336416403 2097152 0 120 := Zone120_336416403_2097152_0_120.covered
theorem covered : Span 40369968360 40621626600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_336416403_2097152
