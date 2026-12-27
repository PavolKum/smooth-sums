import Zone240_393911591_2097152_0_180
import Zone240_393911591_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_393911591_2097152
theorem rectangle : Rect 240 393911591 2097152 0 240 := (glue Zone240_393911591_2097152_0_180.covered Zone240_393911591_2097152_180_240.covered)
theorem covered : Span 94538781840 95042098320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_393911591_2097152
