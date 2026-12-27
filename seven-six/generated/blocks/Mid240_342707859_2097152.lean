import Zone240_342707859_2097152_0_131
import Zone240_342707859_2097152_131_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_342707859_2097152
theorem rectangle : Rect 240 342707859 2097152 0 240 := (glue Zone240_342707859_2097152_0_131.covered Zone240_342707859_2097152_131_240.covered)
theorem covered : Span 82249886160 82753202640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_342707859_2097152
