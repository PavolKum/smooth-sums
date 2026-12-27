import Zone960_286084755_2097152_0_179
import Zone960_286084755_2097152_179_353
import Zone960_286084755_2097152_353_529
import Zone960_286084755_2097152_529_709
import Zone960_286084755_2097152_709_887
import Zone960_286084755_2097152_887_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_286084755_2097152
theorem rectangle : Rect 960 286084755 2097152 0 960 := (glue (glue (glue Zone960_286084755_2097152_0_179.covered Zone960_286084755_2097152_179_353.covered) (glue Zone960_286084755_2097152_353_529.covered Zone960_286084755_2097152_529_709.covered)) (glue Zone960_286084755_2097152_709_887.covered Zone960_286084755_2097152_887_960.covered))
theorem covered : Span 274641364800 276654630720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_286084755_2097152
