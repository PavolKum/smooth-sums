import Zone120_260918931_2097152_0_47
import Zone120_260918931_2097152_47_93
import Zone120_260918931_2097152_93_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_260918931_2097152
theorem rectangle : Rect 120 260918931 2097152 0 120 := (glue (glue Zone120_260918931_2097152_0_47.covered Zone120_260918931_2097152_47_93.covered) Zone120_260918931_2097152_93_120.covered)
theorem covered : Span 31310271720 31561929960 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_260918931_2097152
