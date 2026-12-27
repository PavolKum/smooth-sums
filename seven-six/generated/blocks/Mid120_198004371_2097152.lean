import Zone120_198004371_2097152_0_16
import Zone120_198004371_2097152_16_32
import Zone120_198004371_2097152_32_48
import Zone120_198004371_2097152_48_73
import Zone120_198004371_2097152_73_105
import Zone120_198004371_2097152_105_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_198004371_2097152
theorem rectangle : Rect 120 198004371 2097152 0 120 := (glue (glue (glue Zone120_198004371_2097152_0_16.covered Zone120_198004371_2097152_16_32.covered) (glue Zone120_198004371_2097152_32_48.covered Zone120_198004371_2097152_48_73.covered)) (glue Zone120_198004371_2097152_73_105.covered Zone120_198004371_2097152_105_120.covered))
theorem covered : Span 23760524520 24012182760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_198004371_2097152
