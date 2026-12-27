import Zone480_357387923_2097152_0_180
import Zone480_357387923_2097152_180_360
import Zone480_357387923_2097152_360_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_357387923_2097152
theorem rectangle : Rect 480 357387923 2097152 0 480 := (glue (glue Zone480_357387923_2097152_0_180.covered Zone480_357387923_2097152_180_360.covered) Zone480_357387923_2097152_360_480.covered)
theorem covered : Span 171546203040 172552836000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_357387923_2097152
