import Zone120_384650899_2097152_0_41
import Zone120_384650899_2097152_41_79
import Zone120_384650899_2097152_79_119
import Zone120_384650899_2097152_119_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_384650899_2097152
theorem rectangle : Rect 120 384650899 2097152 0 120 := (glue (glue Zone120_384650899_2097152_0_41.covered Zone120_384650899_2097152_41_79.covered) (glue Zone120_384650899_2097152_79_119.covered Zone120_384650899_2097152_119_120.covered))
theorem covered : Span 46158107880 46409766120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_384650899_2097152
