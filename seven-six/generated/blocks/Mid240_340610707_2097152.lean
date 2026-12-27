import Zone240_340610707_2097152_0_121
import Zone240_340610707_2097152_121_239
import Zone240_340610707_2097152_239_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_340610707_2097152
theorem rectangle : Rect 240 340610707 2097152 0 240 := (glue (glue Zone240_340610707_2097152_0_121.covered Zone240_340610707_2097152_121_239.covered) Zone240_340610707_2097152_239_240.covered)
theorem covered : Span 81746569680 82249886160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_340610707_2097152
