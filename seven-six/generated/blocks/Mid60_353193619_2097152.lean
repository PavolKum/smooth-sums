import Zone60_353193619_2097152_0_29
import Zone60_353193619_2097152_29_57
import Zone60_353193619_2097152_57_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_353193619_2097152
theorem rectangle : Rect 60 353193619 2097152 0 60 := (glue (glue Zone60_353193619_2097152_0_29.covered Zone60_353193619_2097152_29_57.covered) Zone60_353193619_2097152_57_60.covered)
theorem covered : Span 21191617140 21317446260 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_353193619_2097152
