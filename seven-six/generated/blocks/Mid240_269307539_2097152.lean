import Zone240_269307539_2097152_0_119
import Zone240_269307539_2097152_119_229
import Zone240_269307539_2097152_229_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_269307539_2097152
theorem rectangle : Rect 240 269307539 2097152 0 240 := (glue (glue Zone240_269307539_2097152_0_119.covered Zone240_269307539_2097152_119_229.covered) Zone240_269307539_2097152_229_240.covered)
theorem covered : Span 64633809360 65137125840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_269307539_2097152
