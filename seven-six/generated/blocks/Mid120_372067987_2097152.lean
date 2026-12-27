import Zone120_372067987_2097152_0_59
import Zone120_372067987_2097152_59_115
import Zone120_372067987_2097152_115_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_372067987_2097152
theorem rectangle : Rect 120 372067987 2097152 0 120 := (glue (glue Zone120_372067987_2097152_0_59.covered Zone120_372067987_2097152_59_115.covered) Zone120_372067987_2097152_115_120.covered)
theorem covered : Span 44648158440 44899816680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_372067987_2097152
