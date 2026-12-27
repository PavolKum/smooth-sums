import Zone240_279793299_2097152_0_37
import Zone240_279793299_2097152_37_71
import Zone240_279793299_2097152_71_107
import Zone240_279793299_2097152_107_139
import Zone240_279793299_2097152_139_173
import Zone240_279793299_2097152_173_209
import Zone240_279793299_2097152_209_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_279793299_2097152
theorem rectangle : Rect 240 279793299 2097152 0 240 := (glue (glue (glue Zone240_279793299_2097152_0_37.covered Zone240_279793299_2097152_37_71.covered) (glue Zone240_279793299_2097152_71_107.covered Zone240_279793299_2097152_107_139.covered)) (glue (glue Zone240_279793299_2097152_139_173.covered Zone240_279793299_2097152_173_209.covered) Zone240_279793299_2097152_209_240.covered))
theorem covered : Span 67150391760 67653708240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_279793299_2097152
