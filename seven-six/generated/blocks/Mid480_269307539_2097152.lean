import Zone480_269307539_2097152_0_121
import Zone480_269307539_2097152_121_241
import Zone480_269307539_2097152_241_361
import Zone480_269307539_2097152_361_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_269307539_2097152
theorem rectangle : Rect 480 269307539 2097152 0 480 := (glue (glue Zone480_269307539_2097152_0_121.covered Zone480_269307539_2097152_121_241.covered) (glue Zone480_269307539_2097152_241_361.covered Zone480_269307539_2097152_361_480.covered))
theorem covered : Span 129267618720 130274251680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_269307539_2097152
