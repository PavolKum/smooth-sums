import Zone60_235753107_2097152_0_24
import Zone60_235753107_2097152_24_49
import Zone60_235753107_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_235753107_2097152
theorem rectangle : Rect 60 235753107 2097152 0 60 := (glue (glue Zone60_235753107_2097152_0_24.covered Zone60_235753107_2097152_24_49.covered) Zone60_235753107_2097152_49_60.covered)
theorem covered : Span 14145186420 14271015540 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_235753107_2097152
