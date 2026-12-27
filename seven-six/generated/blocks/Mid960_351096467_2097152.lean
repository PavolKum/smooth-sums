import Zone960_351096467_2097152_0_169
import Zone960_351096467_2097152_169_343
import Zone960_351096467_2097152_343_511
import Zone960_351096467_2097152_511_679
import Zone960_351096467_2097152_679_851
import Zone960_351096467_2097152_851_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_351096467_2097152
theorem rectangle : Rect 960 351096467 2097152 0 960 := (glue (glue (glue Zone960_351096467_2097152_0_169.covered Zone960_351096467_2097152_169_343.covered) (glue Zone960_351096467_2097152_343_511.covered Zone960_351096467_2097152_511_679.covered)) (glue Zone960_351096467_2097152_679_851.covered Zone960_351096467_2097152_851_960.covered))
theorem covered : Span 337052608320 339065874240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_351096467_2097152
