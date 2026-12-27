import Zone240_311250579_2097152_0_83
import Zone240_311250579_2097152_83_167
import Zone240_311250579_2097152_167_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_311250579_2097152
theorem rectangle : Rect 240 311250579 2097152 0 240 := (glue (glue Zone240_311250579_2097152_0_83.covered Zone240_311250579_2097152_83_167.covered) Zone240_311250579_2097152_167_240.covered)
theorem covered : Span 74700138960 75203455440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_311250579_2097152
