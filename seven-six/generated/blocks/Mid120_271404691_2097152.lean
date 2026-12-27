import Zone120_271404691_2097152_0_41
import Zone120_271404691_2097152_41_81
import Zone120_271404691_2097152_81_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_271404691_2097152
theorem rectangle : Rect 120 271404691 2097152 0 120 := (glue (glue Zone120_271404691_2097152_0_41.covered Zone120_271404691_2097152_41_81.covered) Zone120_271404691_2097152_81_120.covered)
theorem covered : Span 32568562920 32820221160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_271404691_2097152
