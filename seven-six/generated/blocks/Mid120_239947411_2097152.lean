import Zone120_239947411_2097152_0_77
import Zone120_239947411_2097152_77_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_239947411_2097152
theorem rectangle : Rect 120 239947411 2097152 0 120 := (glue Zone120_239947411_2097152_0_77.covered Zone120_239947411_2097152_77_120.covered)
theorem covered : Span 28793689320 29045347560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_239947411_2097152
