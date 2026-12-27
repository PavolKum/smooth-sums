import Zone960_346902163_2097152_0_179
import Zone960_346902163_2097152_179_353
import Zone960_346902163_2097152_353_529
import Zone960_346902163_2097152_529_709
import Zone960_346902163_2097152_709_889
import Zone960_346902163_2097152_889_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_346902163_2097152
theorem rectangle : Rect 960 346902163 2097152 0 960 := (glue (glue (glue Zone960_346902163_2097152_0_179.covered Zone960_346902163_2097152_179_353.covered) (glue Zone960_346902163_2097152_353_529.covered Zone960_346902163_2097152_529_709.covered)) (glue Zone960_346902163_2097152_709_889.covered Zone960_346902163_2097152_889_960.covered))
theorem covered : Span 333026076480 335039342400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_346902163_2097152
