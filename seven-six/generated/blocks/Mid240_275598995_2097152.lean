import Zone240_275598995_2097152_0_151
import Zone240_275598995_2097152_151_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_275598995_2097152
theorem rectangle : Rect 240 275598995 2097152 0 240 := (glue Zone240_275598995_2097152_0_151.covered Zone240_275598995_2097152_151_240.covered)
theorem covered : Span 66143758800 66647075280 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_275598995_2097152
