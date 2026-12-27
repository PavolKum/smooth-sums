import Zone120_237850259_2097152_0_49
import Zone120_237850259_2097152_49_97
import Zone120_237850259_2097152_97_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_237850259_2097152
theorem rectangle : Rect 120 237850259 2097152 0 120 := (glue (glue Zone120_237850259_2097152_0_49.covered Zone120_237850259_2097152_49_97.covered) Zone120_237850259_2097152_97_120.covered)
theorem covered : Span 28542031080 28793689320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_237850259_2097152
