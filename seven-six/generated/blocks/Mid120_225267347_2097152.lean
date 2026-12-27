import Zone120_225267347_2097152_0_57
import Zone120_225267347_2097152_57_115
import Zone120_225267347_2097152_115_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_225267347_2097152
theorem rectangle : Rect 120 225267347 2097152 0 120 := (glue (glue Zone120_225267347_2097152_0_57.covered Zone120_225267347_2097152_57_115.covered) Zone120_225267347_2097152_115_120.covered)
theorem covered : Span 27032081640 27283739880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_225267347_2097152
