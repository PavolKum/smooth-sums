import Zone120_231558803_2097152_0_25
import Zone120_231558803_2097152_25_49
import Zone120_231558803_2097152_49_73
import Zone120_231558803_2097152_73_97
import Zone120_231558803_2097152_97_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_231558803_2097152
theorem rectangle : Rect 120 231558803 2097152 0 120 := (glue (glue (glue Zone120_231558803_2097152_0_25.covered Zone120_231558803_2097152_25_49.covered) (glue Zone120_231558803_2097152_49_73.covered Zone120_231558803_2097152_73_97.covered)) Zone120_231558803_2097152_97_120.covered)
theorem covered : Span 27787056360 28038714600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_231558803_2097152
