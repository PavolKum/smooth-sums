import Zone480_275598995_2097152_0_180
import Zone480_275598995_2097152_180_360
import Zone480_275598995_2097152_360_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_275598995_2097152
theorem rectangle : Rect 480 275598995 2097152 0 480 := (glue (glue Zone480_275598995_2097152_0_180.covered Zone480_275598995_2097152_180_360.covered) Zone480_275598995_2097152_360_480.covered)
theorem covered : Span 132287517600 133294150560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_275598995_2097152
