import Zone60_334319251_2097152_0_29
import Zone60_334319251_2097152_29_58
import Zone60_334319251_2097152_58_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_334319251_2097152
theorem rectangle : Rect 60 334319251 2097152 0 60 := (glue (glue Zone60_334319251_2097152_0_29.covered Zone60_334319251_2097152_29_58.covered) Zone60_334319251_2097152_58_60.covered)
theorem covered : Span 20059155060 20184984180 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_334319251_2097152
