import Zone60_263016083_2097152_0_23
import Zone60_263016083_2097152_23_45
import Zone60_263016083_2097152_45_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_263016083_2097152
theorem rectangle : Rect 60 263016083 2097152 0 60 := (glue (glue Zone60_263016083_2097152_0_23.covered Zone60_263016083_2097152_23_45.covered) Zone60_263016083_2097152_45_60.covered)
theorem covered : Span 15780964980 15906794100 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_263016083_2097152
