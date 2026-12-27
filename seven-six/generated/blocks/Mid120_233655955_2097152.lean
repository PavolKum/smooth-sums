import Zone120_233655955_2097152_0_31
import Zone120_233655955_2097152_31_61
import Zone120_233655955_2097152_61_91
import Zone120_233655955_2097152_91_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_233655955_2097152
theorem rectangle : Rect 120 233655955 2097152 0 120 := (glue (glue Zone120_233655955_2097152_0_31.covered Zone120_233655955_2097152_31_61.covered) (glue Zone120_233655955_2097152_61_91.covered Zone120_233655955_2097152_91_120.covered))
theorem covered : Span 28038714600 28290372840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_233655955_2097152
