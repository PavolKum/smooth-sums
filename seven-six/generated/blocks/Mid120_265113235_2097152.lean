import Zone120_265113235_2097152_0_67
import Zone120_265113235_2097152_67_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_265113235_2097152
theorem rectangle : Rect 120 265113235 2097152 0 120 := (glue Zone120_265113235_2097152_0_67.covered Zone120_265113235_2097152_67_120.covered)
theorem covered : Span 31813588200 32065246440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_265113235_2097152
