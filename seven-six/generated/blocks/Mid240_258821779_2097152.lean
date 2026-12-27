import Zone240_258821779_2097152_0_89
import Zone240_258821779_2097152_89_173
import Zone240_258821779_2097152_173_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_258821779_2097152
theorem rectangle : Rect 240 258821779 2097152 0 240 := (glue (glue Zone240_258821779_2097152_0_89.covered Zone240_258821779_2097152_89_173.covered) Zone240_258821779_2097152_173_240.covered)
theorem covered : Span 62117226960 62620543440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_258821779_2097152
