import Zone120_218975891_2097152_0_35
import Zone120_218975891_2097152_35_69
import Zone120_218975891_2097152_69_103
import Zone120_218975891_2097152_103_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_218975891_2097152
theorem rectangle : Rect 120 218975891 2097152 0 120 := (glue (glue Zone120_218975891_2097152_0_35.covered Zone120_218975891_2097152_35_69.covered) (glue Zone120_218975891_2097152_69_103.covered Zone120_218975891_2097152_103_120.covered))
theorem covered : Span 26277106920 26528765160 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_218975891_2097152
