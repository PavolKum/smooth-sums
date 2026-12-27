import Zone60_378359443_2097152_0_35
import Zone60_378359443_2097152_35_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_378359443_2097152
theorem rectangle : Rect 60 378359443 2097152 0 60 := (glue Zone60_378359443_2097152_0_35.covered Zone60_378359443_2097152_35_60.covered)
theorem covered : Span 22701566580 22827395700 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_378359443_2097152
