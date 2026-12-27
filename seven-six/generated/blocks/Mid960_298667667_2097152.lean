import Zone960_298667667_2097152_0_169
import Zone960_298667667_2097152_169_341
import Zone960_298667667_2097152_341_511
import Zone960_298667667_2097152_511_683
import Zone960_298667667_2097152_683_853
import Zone960_298667667_2097152_853_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_298667667_2097152
theorem rectangle : Rect 960 298667667 2097152 0 960 := (glue (glue (glue Zone960_298667667_2097152_0_169.covered Zone960_298667667_2097152_169_341.covered) (glue Zone960_298667667_2097152_341_511.covered Zone960_298667667_2097152_511_683.covered)) (glue Zone960_298667667_2097152_683_853.covered Zone960_298667667_2097152_853_960.covered))
theorem covered : Span 286720960320 288734226240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_298667667_2097152
