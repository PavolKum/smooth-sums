import Zone60_321736339_2097152_0_46
import Zone60_321736339_2097152_46_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_321736339_2097152
theorem rectangle : Rect 60 321736339 2097152 0 60 := (glue Zone60_321736339_2097152_0_46.covered Zone60_321736339_2097152_46_60.covered)
theorem covered : Span 19304180340 19430009460 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_321736339_2097152
