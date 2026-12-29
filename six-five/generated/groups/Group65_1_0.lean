import Tile65_1_6_76042146_2097152
import Tile65_1_6_78139298_2097152
import Tile65_1_6_80236450_2097152
import Tile65_1_6_82333602_2097152
import Tile65_1_6_84430754_2097152
import Tile65_1_6_86527906_2097152
import Tile65_1_6_88625058_2097152
import Tile65_1_6_90722210_2097152
import Tile65_1_6_92819362_2097152
import Tile65_1_6_94916514_2097152
import Tile65_1_6_97013666_2097152
import Tile65_1_6_99110818_2097152
import Tile65_1_6_101207970_2097152
import Tile65_1_6_103305122_2097152
import Tile65_1_6_105402274_2097152
import Tile65_1_6_107499426_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_0
theorem covered : Span 1 456252876 657579468 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_6_76042146_2097152.covered Tile65_1_6_78139298_2097152.covered) (merge (by decide) Tile65_1_6_80236450_2097152.covered Tile65_1_6_82333602_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_6_84430754_2097152.covered Tile65_1_6_86527906_2097152.covered) (merge (by decide) Tile65_1_6_88625058_2097152.covered Tile65_1_6_90722210_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_6_92819362_2097152.covered Tile65_1_6_94916514_2097152.covered) (merge (by decide) Tile65_1_6_97013666_2097152.covered Tile65_1_6_99110818_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_6_101207970_2097152.covered Tile65_1_6_103305122_2097152.covered) (merge (by decide) Tile65_1_6_105402274_2097152.covered Tile65_1_6_107499426_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_0
