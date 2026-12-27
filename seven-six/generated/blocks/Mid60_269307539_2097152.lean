import Zone60_269307539_2097152_0_24
import Zone60_269307539_2097152_24_49
import Zone60_269307539_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_269307539_2097152
theorem rectangle : Rect 60 269307539 2097152 0 60 := (glue (glue Zone60_269307539_2097152_0_24.covered Zone60_269307539_2097152_24_49.covered) Zone60_269307539_2097152_49_60.covered)
theorem covered : Span 16158452340 16284281460 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_269307539_2097152
