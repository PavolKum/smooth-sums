import Zone60_380456595_2097152_0_48
import Zone60_380456595_2097152_48_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_380456595_2097152
theorem rectangle : Rect 60 380456595 2097152 0 60 := (glue Zone60_380456595_2097152_0_48.covered Zone60_380456595_2097152_48_60.covered)
theorem covered : Span 22827395700 22953224820 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_380456595_2097152
