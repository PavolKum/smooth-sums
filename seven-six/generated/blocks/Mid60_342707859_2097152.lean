import Zone60_342707859_2097152_0_59
import Zone60_342707859_2097152_59_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_342707859_2097152
theorem rectangle : Rect 60 342707859 2097152 0 60 := (glue Zone60_342707859_2097152_0_59.covered Zone60_342707859_2097152_59_60.covered)
theorem covered : Span 20562471540 20688300660 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_342707859_2097152
