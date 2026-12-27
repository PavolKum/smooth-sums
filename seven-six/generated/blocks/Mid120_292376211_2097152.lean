import Zone120_292376211_2097152_0_25
import Zone120_292376211_2097152_25_49
import Zone120_292376211_2097152_49_71
import Zone120_292376211_2097152_71_93
import Zone120_292376211_2097152_93_117
import Zone120_292376211_2097152_117_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_292376211_2097152
theorem rectangle : Rect 120 292376211 2097152 0 120 := (glue (glue (glue Zone120_292376211_2097152_0_25.covered Zone120_292376211_2097152_25_49.covered) (glue Zone120_292376211_2097152_49_71.covered Zone120_292376211_2097152_71_93.covered)) (glue Zone120_292376211_2097152_93_117.covered Zone120_292376211_2097152_117_120.covered))
theorem covered : Span 35085145320 35336803560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_292376211_2097152
