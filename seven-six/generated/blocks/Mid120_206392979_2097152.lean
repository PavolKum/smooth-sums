import Zone120_206392979_2097152_0_19
import Zone120_206392979_2097152_19_35
import Zone120_206392979_2097152_35_53
import Zone120_206392979_2097152_53_69
import Zone120_206392979_2097152_69_83
import Zone120_206392979_2097152_83_97
import Zone120_206392979_2097152_97_113
import Zone120_206392979_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_206392979_2097152
theorem rectangle : Rect 120 206392979 2097152 0 120 := (glue (glue (glue Zone120_206392979_2097152_0_19.covered Zone120_206392979_2097152_19_35.covered) (glue Zone120_206392979_2097152_35_53.covered Zone120_206392979_2097152_53_69.covered)) (glue (glue Zone120_206392979_2097152_69_83.covered Zone120_206392979_2097152_83_97.covered) (glue Zone120_206392979_2097152_97_113.covered Zone120_206392979_2097152_113_120.covered)))
theorem covered : Span 24767157480 25018815720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_206392979_2097152
