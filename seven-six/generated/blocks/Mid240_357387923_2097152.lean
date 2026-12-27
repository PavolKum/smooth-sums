import Zone240_357387923_2097152_0_180
import Zone240_357387923_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_357387923_2097152
theorem rectangle : Rect 240 357387923 2097152 0 240 := (glue Zone240_357387923_2097152_0_180.covered Zone240_357387923_2097152_180_240.covered)
theorem covered : Span 85773101520 86276418000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_357387923_2097152
