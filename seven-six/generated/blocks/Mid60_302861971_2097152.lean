import Zone60_302861971_2097152_0_42
import Zone60_302861971_2097152_42_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_302861971_2097152
theorem rectangle : Rect 60 302861971 2097152 0 60 := (glue Zone60_302861971_2097152_0_42.covered Zone60_302861971_2097152_42_60.covered)
theorem covered : Span 18171718260 18297547380 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_302861971_2097152
