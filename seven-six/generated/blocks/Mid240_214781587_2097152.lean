import Zone240_214781587_2097152_0_137
import Zone240_214781587_2097152_137_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_214781587_2097152
theorem rectangle : Rect 240 214781587 2097152 0 240 := (glue Zone240_214781587_2097152_0_137.covered Zone240_214781587_2097152_137_240.covered)
theorem covered : Span 51547580880 52050897360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_214781587_2097152
