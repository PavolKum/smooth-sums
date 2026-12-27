import Zone120_388845203_2097152_0_109
import Zone120_388845203_2097152_109_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_388845203_2097152
theorem rectangle : Rect 120 388845203 2097152 0 120 := (glue Zone120_388845203_2097152_0_109.covered Zone120_388845203_2097152_109_120.covered)
theorem covered : Span 46661424360 46913082600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_388845203_2097152
