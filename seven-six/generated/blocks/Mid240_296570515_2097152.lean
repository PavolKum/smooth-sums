import Zone240_296570515_2097152_0_49
import Zone240_296570515_2097152_49_101
import Zone240_296570515_2097152_101_149
import Zone240_296570515_2097152_149_197
import Zone240_296570515_2097152_197_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_296570515_2097152
theorem rectangle : Rect 240 296570515 2097152 0 240 := (glue (glue (glue Zone240_296570515_2097152_0_49.covered Zone240_296570515_2097152_49_101.covered) (glue Zone240_296570515_2097152_101_149.covered Zone240_296570515_2097152_149_197.covered)) Zone240_296570515_2097152_197_240.covered)
theorem covered : Span 71176923600 71680240080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_296570515_2097152
