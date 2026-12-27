import Zone120_200101523_2097152_0_49
import Zone120_200101523_2097152_49_99
import Zone120_200101523_2097152_99_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_200101523_2097152
theorem rectangle : Rect 120 200101523 2097152 0 120 := (glue (glue Zone120_200101523_2097152_0_49.covered Zone120_200101523_2097152_49_99.covered) Zone120_200101523_2097152_99_120.covered)
theorem covered : Span 24012182760 24263841000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_200101523_2097152
