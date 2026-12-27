import Zone60_393911591_2097152_0_17
import Zone60_393911591_2097152_17_34
import Zone60_393911591_2097152_34_50
import Zone60_393911591_2097152_50_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_393911591_2097152
theorem rectangle : Rect 60 393911591 2097152 0 60 := (glue (glue Zone60_393911591_2097152_0_17.covered Zone60_393911591_2097152_17_34.covered) (glue Zone60_393911591_2097152_34_50.covered Zone60_393911591_2097152_50_60.covered))
theorem covered : Span 23634695460 23760524580 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_393911591_2097152
