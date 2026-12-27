import Zone240_388845203_2097152_0_79
import Zone240_388845203_2097152_79_163
import Zone240_388845203_2097152_163_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_388845203_2097152
theorem rectangle : Rect 240 388845203 2097152 0 240 := (glue (glue Zone240_388845203_2097152_0_79.covered Zone240_388845203_2097152_79_163.covered) Zone240_388845203_2097152_163_240.covered)
theorem covered : Span 93322848720 93826165200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_388845203_2097152
