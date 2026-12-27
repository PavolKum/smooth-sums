import Zone120_275598995_2097152_0_53
import Zone120_275598995_2097152_53_107
import Zone120_275598995_2097152_107_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_275598995_2097152
theorem rectangle : Rect 120 275598995 2097152 0 120 := (glue (glue Zone120_275598995_2097152_0_53.covered Zone120_275598995_2097152_53_107.covered) Zone120_275598995_2097152_107_120.covered)
theorem covered : Span 33071879400 33323537640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_275598995_2097152
