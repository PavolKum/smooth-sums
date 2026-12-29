import Tile65_1_60_109596579_2097152
import Tile65_1_60_111693731_2097152
import Tile65_1_60_113790883_2097152
import Tile65_1_60_115888035_2097152
import Tile65_1_60_117985187_2097152
import Tile65_1_60_120082339_2097152
import Tile65_1_60_122179491_2097152
import Tile65_1_60_124276643_2097152
import Tile65_1_60_126373795_2097152
import Tile65_1_60_128470947_2097152
import Tile65_1_60_130568099_2097152
import Tile65_1_60_132665251_2097152
import Tile65_1_60_134762403_2097152
import Tile65_1_60_136859555_2097152
import Tile65_1_60_138956707_2097152
import Tile65_1_60_141053859_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_128
theorem covered : Span 1 6575794740 8589060660 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_60_109596579_2097152.covered Tile65_1_60_111693731_2097152.covered) (merge (by decide) Tile65_1_60_113790883_2097152.covered Tile65_1_60_115888035_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_60_117985187_2097152.covered Tile65_1_60_120082339_2097152.covered) (merge (by decide) Tile65_1_60_122179491_2097152.covered Tile65_1_60_124276643_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_60_126373795_2097152.covered Tile65_1_60_128470947_2097152.covered) (merge (by decide) Tile65_1_60_130568099_2097152.covered Tile65_1_60_132665251_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_60_134762403_2097152.covered Tile65_1_60_136859555_2097152.covered) (merge (by decide) Tile65_1_60_138956707_2097152.covered Tile65_1_60_141053859_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_128
