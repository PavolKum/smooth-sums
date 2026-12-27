import Zone60_296570515_2097152_0_24
import Zone60_296570515_2097152_24_48
import Zone60_296570515_2097152_48_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_296570515_2097152
theorem rectangle : Rect 60 296570515 2097152 0 60 := (glue (glue Zone60_296570515_2097152_0_24.covered Zone60_296570515_2097152_24_48.covered) Zone60_296570515_2097152_48_60.covered)
theorem covered : Span 17794230900 17920060020 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_296570515_2097152
