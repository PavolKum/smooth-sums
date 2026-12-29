import Tile65_1_30_120082340_2097152
import Tile65_1_30_122179492_2097152
import Tile65_1_30_124276644_2097152
import Tile65_1_30_126373796_2097152
import Tile65_1_30_128470948_2097152
import Tile65_1_30_130568100_2097152
import Tile65_1_30_132665252_2097152
import Tile65_1_30_134762404_2097152
import Tile65_1_30_136859556_2097152
import Tile65_1_30_138956708_2097152
import Tile65_1_30_141053860_2097152
import Tile65_1_30_143151012_2097152
import Tile65_1_30_145248164_2097152
import Tile65_1_30_147345316_2097152
import Tile65_1_30_149442468_2097152
import Tile65_1_30_151539620_544674
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_96
theorem covered : Span 1 3602470200 4562528820 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_30_120082340_2097152.covered Tile65_1_30_122179492_2097152.covered) (merge (by decide) Tile65_1_30_124276644_2097152.covered Tile65_1_30_126373796_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_30_128470948_2097152.covered Tile65_1_30_130568100_2097152.covered) (merge (by decide) Tile65_1_30_132665252_2097152.covered Tile65_1_30_134762404_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_30_136859556_2097152.covered Tile65_1_30_138956708_2097152.covered) (merge (by decide) Tile65_1_30_141053860_2097152.covered Tile65_1_30_143151012_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_30_145248164_2097152.covered Tile65_1_30_147345316_2097152.covered) (merge (by decide) Tile65_1_30_149442468_2097152.covered Tile65_1_30_151539620_544674.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_96
