import Zone60_338513555_2097152_0_41
import Zone60_338513555_2097152_41_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_338513555_2097152
theorem rectangle : Rect 60 338513555 2097152 0 60 := (glue Zone60_338513555_2097152_0_41.covered Zone60_338513555_2097152_41_60.covered)
theorem covered : Span 20310813300 20436642420 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_338513555_2097152
