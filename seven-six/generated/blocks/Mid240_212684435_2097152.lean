import Zone240_212684435_2097152_0_95
import Zone240_212684435_2097152_95_185
import Zone240_212684435_2097152_185_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_212684435_2097152
theorem rectangle : Rect 240 212684435 2097152 0 240 := (glue (glue Zone240_212684435_2097152_0_95.covered Zone240_212684435_2097152_95_185.covered) Zone240_212684435_2097152_185_240.covered)
theorem covered : Span 51044264400 51547580880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_212684435_2097152
