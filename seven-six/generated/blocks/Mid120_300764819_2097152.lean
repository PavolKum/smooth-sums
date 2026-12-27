import Zone120_300764819_2097152_0_115
import Zone120_300764819_2097152_115_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_300764819_2097152
theorem rectangle : Rect 120 300764819 2097152 0 120 := (glue Zone120_300764819_2097152_0_115.covered Zone120_300764819_2097152_115_120.covered)
theorem covered : Span 36091778280 36343436520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_300764819_2097152
