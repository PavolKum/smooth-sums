import Book60d7d9d233f6feeacab
import Book60d9837e389021a94f9
import Middle
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 16384
namespace Oct.Bridge.Zone60_214781587_2097152_59_60
def ps59 : List (Job 60) := [
  ([(Window60x703125000, [1294, 459, 218, 661, 1557, 122, 1355, 398, 363, 1114, 565, 302, 1097, 919, 823, 201, 1815, 865, 105, 804, 1055, 900, 961, 882, 624, 1036, 159, 1796, 140, 1857, 720, 978, 44, 63, 1616, 1874]), (Window60x699840000, [865, 961, 882, 978, 624, 900, 720, 218, 804, 459, 919, 661, 122, 363, 823, 398, 565, 201, 302]), (Window60x750000000, [1585, 1573, 1386, 624, 612, 1258, 1291, 1825, 736, 330, 202, 641, 1012, 517]), (Window60x746496000, [1825, 1697, 864, 624, 1258]), (Window60x1093500000, [97])], [])]
theorem proof59 : Rect 60 214781587 2097152 59 60 :=
  block (ps:=ps59) (by decide +kernel) (by decide +kernel)
theorem covered : Rect 60 214781587 2097152 59 60 :=
  proof59
#print axioms covered
end Oct.Bridge.Zone60_214781587_2097152_59_60
