import Zone240_286084755_2097152_0_97
import Zone240_286084755_2097152_97_193
import Zone240_286084755_2097152_193_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_286084755_2097152
theorem rectangle : Rect 240 286084755 2097152 0 240 := (glue (glue Zone240_286084755_2097152_0_97.covered Zone240_286084755_2097152_97_193.covered) Zone240_286084755_2097152_193_240.covered)
theorem covered : Span 68660341200 69163657680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_286084755_2097152
