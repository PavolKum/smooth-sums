import Zone240_288181907_2097152_0_91
import Zone240_288181907_2097152_91_179
import Zone240_288181907_2097152_179_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_288181907_2097152
theorem rectangle : Rect 240 288181907 2097152 0 240 := (glue (glue Zone240_288181907_2097152_0_91.covered Zone240_288181907_2097152_91_179.covered) Zone240_288181907_2097152_179_240.covered)
theorem covered : Span 69163657680 69666974160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_288181907_2097152
