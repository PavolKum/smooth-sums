import Zone120_263016083_2097152_0_59
import Zone120_263016083_2097152_59_117
import Zone120_263016083_2097152_117_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_263016083_2097152
theorem rectangle : Rect 120 263016083 2097152 0 120 := (glue (glue Zone120_263016083_2097152_0_59.covered Zone120_263016083_2097152_59_117.covered) Zone120_263016083_2097152_117_120.covered)
theorem covered : Span 31561929960 31813588200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_263016083_2097152
