import Zone240_204295827_2097152_0_65
import Zone240_204295827_2097152_65_127
import Zone240_204295827_2097152_127_191
import Zone240_204295827_2097152_191_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_204295827_2097152
theorem rectangle : Rect 240 204295827 2097152 0 240 := (glue (glue Zone240_204295827_2097152_0_65.covered Zone240_204295827_2097152_65_127.covered) (glue Zone240_204295827_2097152_127_191.covered Zone240_204295827_2097152_191_240.covered))
theorem covered : Span 49030998480 49534314960 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_204295827_2097152
