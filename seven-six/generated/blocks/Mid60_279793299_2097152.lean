import Zone60_279793299_2097152_0_23
import Zone60_279793299_2097152_23_46
import Zone60_279793299_2097152_46_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_279793299_2097152
theorem rectangle : Rect 60 279793299 2097152 0 60 := (glue (glue Zone60_279793299_2097152_0_23.covered Zone60_279793299_2097152_23_46.covered) Zone60_279793299_2097152_46_60.covered)
theorem covered : Span 16787597940 16913427060 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_279793299_2097152
