import Zone120_229461651_2097152_0_35
import Zone120_229461651_2097152_35_71
import Zone120_229461651_2097152_71_107
import Zone120_229461651_2097152_107_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_229461651_2097152
theorem rectangle : Rect 120 229461651 2097152 0 120 := (glue (glue Zone120_229461651_2097152_0_35.covered Zone120_229461651_2097152_35_71.covered) (glue Zone120_229461651_2097152_71_107.covered Zone120_229461651_2097152_107_120.covered))
theorem covered : Span 27535398120 27787056360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_229461651_2097152
