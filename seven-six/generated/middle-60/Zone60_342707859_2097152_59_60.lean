import Book60d0281ac8f385835d4
import Book60d5a080dad6fc59904
import Book60d791330b4bcb4a8b2
import Book60d7d9d233f6feeacab
import Book60dcdd961e3194cc9d6
import Book60deda812e604e5b633
import Middle
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 16384
namespace Oct.Bridge.Zone60_342707859_2097152_59_60
def ps59 : List (Job 60) := [
  ([(Window60x1125000000, [654, 316, 590, 1550, 354, 785, 418, 1067, 1314, 277, 870, 824, 171, 1583, 560, 1034, 934, 687, 138, 623, 52, 107, 74, 1830, 1268, 1493]), (Window60x1054687500, [814, 426, 870, 908, 284, 340, 954, 482, 776, 964, 1010, 832]), (Window60x1132462080, [2107, 2074, 2590, 2354, 2623, 2369, 3329]), (Window60x1105920000, [836, 632, 708]), (Window60x1139062500, [107, 2107, 687]), (Window60x1171875000, [3648, 3556])], [])]
theorem proof59 : Rect 60 342707859 2097152 59 60 :=
  block (ps:=ps59) (by decide +kernel) (by decide +kernel)
theorem covered : Rect 60 342707859 2097152 59 60 :=
  proof59
#print axioms covered
end Oct.Bridge.Zone60_342707859_2097152_59_60
