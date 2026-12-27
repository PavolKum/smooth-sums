import Zone120_279793299_2097152_0_59
import Zone120_279793299_2097152_59_117
import Zone120_279793299_2097152_117_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_279793299_2097152
theorem rectangle : Rect 120 279793299 2097152 0 120 := (glue (glue Zone120_279793299_2097152_0_59.covered Zone120_279793299_2097152_59_117.covered) Zone120_279793299_2097152_117_120.covered)
theorem covered : Span 33575195880 33826854120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_279793299_2097152
