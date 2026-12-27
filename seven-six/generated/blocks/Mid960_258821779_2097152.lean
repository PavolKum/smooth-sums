import Zone960_258821779_2097152_0_179
import Zone960_258821779_2097152_179_353
import Zone960_258821779_2097152_353_529
import Zone960_258821779_2097152_529_707
import Zone960_258821779_2097152_707_883
import Zone960_258821779_2097152_883_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_258821779_2097152
theorem rectangle : Rect 960 258821779 2097152 0 960 := (glue (glue (glue Zone960_258821779_2097152_0_179.covered Zone960_258821779_2097152_179_353.covered) (glue Zone960_258821779_2097152_353_529.covered Zone960_258821779_2097152_529_707.covered)) (glue Zone960_258821779_2097152_707_883.covered Zone960_258821779_2097152_883_960.covered))
theorem covered : Span 248468907840 250482173760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_258821779_2097152
