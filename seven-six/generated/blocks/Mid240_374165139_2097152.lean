import Zone240_374165139_2097152_0_180
import Zone240_374165139_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_374165139_2097152
theorem rectangle : Rect 240 374165139 2097152 0 240 := (glue Zone240_374165139_2097152_0_180.covered Zone240_374165139_2097152_180_240.covered)
theorem covered : Span 89799633360 90302949840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_374165139_2097152
