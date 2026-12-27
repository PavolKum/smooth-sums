import Zone120_374165139_2097152_0_55
import Zone120_374165139_2097152_55_109
import Zone120_374165139_2097152_109_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_374165139_2097152
theorem rectangle : Rect 120 374165139 2097152 0 120 := (glue (glue Zone120_374165139_2097152_0_55.covered Zone120_374165139_2097152_55_109.covered) Zone120_374165139_2097152_109_120.covered)
theorem covered : Span 44899816680 45151474920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_374165139_2097152
