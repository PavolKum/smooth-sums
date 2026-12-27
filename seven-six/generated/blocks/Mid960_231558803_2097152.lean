import Zone960_231558803_2097152_0_173
import Zone960_231558803_2097152_173_349
import Zone960_231558803_2097152_349_523
import Zone960_231558803_2097152_523_697
import Zone960_231558803_2097152_697_871
import Zone960_231558803_2097152_871_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_231558803_2097152
theorem rectangle : Rect 960 231558803 2097152 0 960 := (glue (glue (glue Zone960_231558803_2097152_0_173.covered Zone960_231558803_2097152_173_349.covered) (glue Zone960_231558803_2097152_349_523.covered Zone960_231558803_2097152_523_697.covered)) (glue Zone960_231558803_2097152_697_871.covered Zone960_231558803_2097152_871_960.covered))
theorem covered : Span 222296450880 224309716800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_231558803_2097152
