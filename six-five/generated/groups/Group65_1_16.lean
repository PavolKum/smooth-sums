import Tile65_1_6_109596578_2097152
import Tile65_1_6_111693730_2097152
import Tile65_1_6_113790882_2097152
import Tile65_1_6_115888034_2097152
import Tile65_1_6_117985186_2097152
import Tile65_1_6_120082338_2097152
import Tile65_1_6_122179490_2097152
import Tile65_1_6_124276642_2097152
import Tile65_1_6_126373794_2097152
import Tile65_1_6_128470946_2097152
import Tile65_1_6_130568098_2097152
import Tile65_1_6_132665250_2097152
import Tile65_1_6_134762402_2097152
import Tile65_1_6_136859554_2097152
import Tile65_1_6_138956706_2097152
import Tile65_1_6_141053858_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_16
theorem covered : Span 1 657579468 858906060 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_6_109596578_2097152.covered Tile65_1_6_111693730_2097152.covered) (merge (by decide) Tile65_1_6_113790882_2097152.covered Tile65_1_6_115888034_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_6_117985186_2097152.covered Tile65_1_6_120082338_2097152.covered) (merge (by decide) Tile65_1_6_122179490_2097152.covered Tile65_1_6_124276642_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_6_126373794_2097152.covered Tile65_1_6_128470946_2097152.covered) (merge (by decide) Tile65_1_6_130568098_2097152.covered Tile65_1_6_132665250_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_6_134762402_2097152.covered Tile65_1_6_136859554_2097152.covered) (merge (by decide) Tile65_1_6_138956706_2097152.covered Tile65_1_6_141053858_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_16
