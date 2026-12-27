import Zone60_332222099_2097152_0_19
import Zone60_332222099_2097152_19_39
import Zone60_332222099_2097152_39_58
import Zone60_332222099_2097152_58_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_332222099_2097152
theorem rectangle : Rect 60 332222099 2097152 0 60 := (glue (glue Zone60_332222099_2097152_0_19.covered Zone60_332222099_2097152_19_39.covered) (glue Zone60_332222099_2097152_39_58.covered Zone60_332222099_2097152_58_60.covered))
theorem covered : Span 19933325940 20059155060 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_332222099_2097152
