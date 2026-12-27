import Zone60_212684435_2097152_0_22
import Zone60_212684435_2097152_22_44
import Zone60_212684435_2097152_44_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_212684435_2097152
theorem rectangle : Rect 60 212684435 2097152 0 60 := (glue (glue Zone60_212684435_2097152_0_22.covered Zone60_212684435_2097152_22_44.covered) Zone60_212684435_2097152_44_60.covered)
theorem covered : Span 12761066100 12886895220 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_212684435_2097152
