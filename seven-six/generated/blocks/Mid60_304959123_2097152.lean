import Zone60_304959123_2097152_0_38
import Zone60_304959123_2097152_38_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_304959123_2097152
theorem rectangle : Rect 60 304959123 2097152 0 60 := (glue Zone60_304959123_2097152_0_38.covered Zone60_304959123_2097152_38_60.covered)
theorem covered : Span 18297547380 18423376500 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_304959123_2097152
