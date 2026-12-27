import Zone120_380456595_2097152_0_41
import Zone120_380456595_2097152_41_79
import Zone120_380456595_2097152_79_119
import Zone120_380456595_2097152_119_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_380456595_2097152
theorem rectangle : Rect 120 380456595 2097152 0 120 := (glue (glue Zone120_380456595_2097152_0_41.covered Zone120_380456595_2097152_41_79.covered) (glue Zone120_380456595_2097152_79_119.covered Zone120_380456595_2097152_119_120.covered))
theorem covered : Span 45654791400 45906449640 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_380456595_2097152
