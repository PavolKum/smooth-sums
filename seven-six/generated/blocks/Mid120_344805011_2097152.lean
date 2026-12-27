import Zone120_344805011_2097152_0_91
import Zone120_344805011_2097152_91_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_344805011_2097152
theorem rectangle : Rect 120 344805011 2097152 0 120 := (glue Zone120_344805011_2097152_0_91.covered Zone120_344805011_2097152_91_120.covered)
theorem covered : Span 41376601320 41628259560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_344805011_2097152
