import Zone60_252530323_2097152_0_27
import Zone60_252530323_2097152_27_53
import Zone60_252530323_2097152_53_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_252530323_2097152
theorem rectangle : Rect 60 252530323 2097152 0 60 := (glue (glue Zone60_252530323_2097152_0_27.covered Zone60_252530323_2097152_27_53.covered) Zone60_252530323_2097152_53_60.covered)
theorem covered : Span 15151819380 15277648500 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_252530323_2097152
