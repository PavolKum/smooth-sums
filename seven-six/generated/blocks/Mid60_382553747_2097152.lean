import Zone60_382553747_2097152_0_50
import Zone60_382553747_2097152_50_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_382553747_2097152
theorem rectangle : Rect 60 382553747 2097152 0 60 := (glue Zone60_382553747_2097152_0_50.covered Zone60_382553747_2097152_50_60.covered)
theorem covered : Span 22953224820 23079053940 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_382553747_2097152
