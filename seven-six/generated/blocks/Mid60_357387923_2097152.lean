import Zone60_357387923_2097152_0_37
import Zone60_357387923_2097152_37_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_357387923_2097152
theorem rectangle : Rect 60 357387923 2097152 0 60 := (glue Zone60_357387923_2097152_0_37.covered Zone60_357387923_2097152_37_60.covered)
theorem covered : Span 21443275380 21569104500 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_357387923_2097152
