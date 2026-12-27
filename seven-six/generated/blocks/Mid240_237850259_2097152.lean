import Zone240_237850259_2097152_0_43
import Zone240_237850259_2097152_43_89
import Zone240_237850259_2097152_89_131
import Zone240_237850259_2097152_131_175
import Zone240_237850259_2097152_175_217
import Zone240_237850259_2097152_217_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_237850259_2097152
theorem rectangle : Rect 240 237850259 2097152 0 240 := (glue (glue (glue Zone240_237850259_2097152_0_43.covered Zone240_237850259_2097152_43_89.covered) (glue Zone240_237850259_2097152_89_131.covered Zone240_237850259_2097152_131_175.covered)) (glue Zone240_237850259_2097152_175_217.covered Zone240_237850259_2097152_217_240.covered))
theorem covered : Span 57084062160 57587378640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_237850259_2097152
