import Zone60_223170195_2097152_0_23
import Zone60_223170195_2097152_23_45
import Zone60_223170195_2097152_45_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_223170195_2097152
theorem rectangle : Rect 60 223170195 2097152 0 60 := (glue (glue Zone60_223170195_2097152_0_23.covered Zone60_223170195_2097152_23_45.covered) Zone60_223170195_2097152_45_60.covered)
theorem covered : Span 13390211700 13516040820 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_223170195_2097152
