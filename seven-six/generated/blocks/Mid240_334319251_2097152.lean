import Zone240_334319251_2097152_0_180
import Zone240_334319251_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_334319251_2097152
theorem rectangle : Rect 240 334319251 2097152 0 240 := (glue Zone240_334319251_2097152_0_180.covered Zone240_334319251_2097152_180_240.covered)
theorem covered : Span 80236620240 80739936720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_334319251_2097152
