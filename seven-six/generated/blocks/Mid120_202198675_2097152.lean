import Zone120_202198675_2097152_0_73
import Zone120_202198675_2097152_73_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_202198675_2097152
theorem rectangle : Rect 120 202198675 2097152 0 120 := (glue Zone120_202198675_2097152_0_73.covered Zone120_202198675_2097152_73_120.covered)
theorem covered : Span 24263841000 24515499240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_202198675_2097152
