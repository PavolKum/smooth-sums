import Zone60_393039507_2097152_0_16
import Zone60_393039507_2097152_16_32
import Zone60_393039507_2097152_32_47
import Zone60_393039507_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_393039507_2097152
theorem rectangle : Rect 60 393039507 2097152 0 60 := (glue (glue Zone60_393039507_2097152_0_16.covered Zone60_393039507_2097152_16_32.covered) (glue Zone60_393039507_2097152_32_47.covered Zone60_393039507_2097152_47_60.covered))
theorem covered : Span 23582370420 23708199540 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_393039507_2097152
