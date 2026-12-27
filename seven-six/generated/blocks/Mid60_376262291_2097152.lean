import Zone60_376262291_2097152_0_28
import Zone60_376262291_2097152_28_55
import Zone60_376262291_2097152_55_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_376262291_2097152
theorem rectangle : Rect 60 376262291 2097152 0 60 := (glue (glue Zone60_376262291_2097152_0_28.covered Zone60_376262291_2097152_28_55.covered) Zone60_376262291_2097152_55_60.covered)
theorem covered : Span 22575737460 22701566580 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_376262291_2097152
