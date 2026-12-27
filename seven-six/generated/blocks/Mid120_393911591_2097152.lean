import Zone120_393911591_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_393911591_2097152
theorem rectangle : Rect 120 393911591 2097152 0 120 := Zone120_393911591_2097152_0_120.covered
theorem covered : Span 47269390920 47521049160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_393911591_2097152
