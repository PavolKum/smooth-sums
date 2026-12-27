import Zone60_237850259_2097152_0_26
import Zone60_237850259_2097152_26_52
import Zone60_237850259_2097152_52_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_237850259_2097152
theorem rectangle : Rect 60 237850259 2097152 0 60 := (glue (glue Zone60_237850259_2097152_0_26.covered Zone60_237850259_2097152_26_52.covered) Zone60_237850259_2097152_52_60.covered)
theorem covered : Span 14271015540 14396844660 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_237850259_2097152
