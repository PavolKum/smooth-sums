import Zone120_214781587_2097152_0_77
import Zone120_214781587_2097152_77_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_214781587_2097152
theorem rectangle : Rect 120 214781587 2097152 0 120 := (glue Zone120_214781587_2097152_0_77.covered Zone120_214781587_2097152_77_120.covered)
theorem covered : Span 25773790440 26025448680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_214781587_2097152
