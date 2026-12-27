import Zone240_273501843_2097152_0_103
import Zone240_273501843_2097152_103_203
import Zone240_273501843_2097152_203_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_273501843_2097152
theorem rectangle : Rect 240 273501843 2097152 0 240 := (glue (glue Zone240_273501843_2097152_0_103.covered Zone240_273501843_2097152_103_203.covered) Zone240_273501843_2097152_203_240.covered)
theorem covered : Span 65640442320 66143758800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_273501843_2097152
