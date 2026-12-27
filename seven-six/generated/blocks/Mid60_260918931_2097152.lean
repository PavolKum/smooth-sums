import Zone60_260918931_2097152_0_19
import Zone60_260918931_2097152_19_38
import Zone60_260918931_2097152_38_57
import Zone60_260918931_2097152_57_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_260918931_2097152
theorem rectangle : Rect 60 260918931 2097152 0 60 := (glue (glue Zone60_260918931_2097152_0_19.covered Zone60_260918931_2097152_19_38.covered) (glue Zone60_260918931_2097152_38_57.covered Zone60_260918931_2097152_57_60.covered))
theorem covered : Span 15655135860 15780964980 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_260918931_2097152
