import Zone120_235753107_2097152_0_45
import Zone120_235753107_2097152_45_87
import Zone120_235753107_2097152_87_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_235753107_2097152
theorem rectangle : Rect 120 235753107 2097152 0 120 := (glue (glue Zone120_235753107_2097152_0_45.covered Zone120_235753107_2097152_45_87.covered) Zone120_235753107_2097152_87_120.covered)
theorem covered : Span 28290372840 28542031080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_235753107_2097152
