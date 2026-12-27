import Zone60_340610707_2097152_0_42
import Zone60_340610707_2097152_42_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_340610707_2097152
theorem rectangle : Rect 60 340610707 2097152 0 60 := (glue Zone60_340610707_2097152_0_42.covered Zone60_340610707_2097152_42_60.covered)
theorem covered : Span 20436642420 20562471540 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_340610707_2097152
