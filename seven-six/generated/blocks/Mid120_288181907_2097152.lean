import Zone120_288181907_2097152_0_29
import Zone120_288181907_2097152_29_57
import Zone120_288181907_2097152_57_85
import Zone120_288181907_2097152_85_115
import Zone120_288181907_2097152_115_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_288181907_2097152
theorem rectangle : Rect 120 288181907 2097152 0 120 := (glue (glue (glue Zone120_288181907_2097152_0_29.covered Zone120_288181907_2097152_29_57.covered) (glue Zone120_288181907_2097152_57_85.covered Zone120_288181907_2097152_85_115.covered)) Zone120_288181907_2097152_115_120.covered)
theorem covered : Span 34581828840 34833487080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_288181907_2097152
