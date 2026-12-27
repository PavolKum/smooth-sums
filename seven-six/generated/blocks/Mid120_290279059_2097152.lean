import Zone120_290279059_2097152_0_23
import Zone120_290279059_2097152_23_45
import Zone120_290279059_2097152_45_67
import Zone120_290279059_2097152_67_89
import Zone120_290279059_2097152_89_111
import Zone120_290279059_2097152_111_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_290279059_2097152
theorem rectangle : Rect 120 290279059 2097152 0 120 := (glue (glue (glue Zone120_290279059_2097152_0_23.covered Zone120_290279059_2097152_23_45.covered) (glue Zone120_290279059_2097152_45_67.covered Zone120_290279059_2097152_67_89.covered)) (glue Zone120_290279059_2097152_89_111.covered Zone120_290279059_2097152_111_120.covered))
theorem covered : Span 34833487080 35085145320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_290279059_2097152
