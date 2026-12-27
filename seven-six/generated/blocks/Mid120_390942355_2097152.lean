import Zone120_390942355_2097152_0_103
import Zone120_390942355_2097152_103_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_390942355_2097152
theorem rectangle : Rect 120 390942355 2097152 0 120 := (glue Zone120_390942355_2097152_0_103.covered Zone120_390942355_2097152_103_120.covered)
theorem covered : Span 46913082600 47164740840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_390942355_2097152
