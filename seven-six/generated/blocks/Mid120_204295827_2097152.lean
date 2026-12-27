import Zone120_204295827_2097152_0_37
import Zone120_204295827_2097152_37_71
import Zone120_204295827_2097152_71_105
import Zone120_204295827_2097152_105_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_204295827_2097152
theorem rectangle : Rect 120 204295827 2097152 0 120 := (glue (glue Zone120_204295827_2097152_0_37.covered Zone120_204295827_2097152_37_71.covered) (glue Zone120_204295827_2097152_71_105.covered Zone120_204295827_2097152_105_120.covered))
theorem covered : Span 24515499240 24767157480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_204295827_2097152
