import Zone60_267210387_2097152_0_29
import Zone60_267210387_2097152_29_57
import Zone60_267210387_2097152_57_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_267210387_2097152
theorem rectangle : Rect 60 267210387 2097152 0 60 := (glue (glue Zone60_267210387_2097152_0_29.covered Zone60_267210387_2097152_29_57.covered) Zone60_267210387_2097152_57_60.covered)
theorem covered : Span 16032623220 16158452340 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_267210387_2097152
