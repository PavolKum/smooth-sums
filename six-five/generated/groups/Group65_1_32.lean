import Tile65_1_6_143151010_2097152
import Tile65_1_6_145248162_2097152
import Tile65_1_6_147345314_2097152
import Tile65_1_6_149442466_2097152
import Tile65_1_6_151539618_544676
import Tile65_1_12_76042147_2097152
import Tile65_1_12_78139299_2097152
import Tile65_1_12_80236451_2097152
import Tile65_1_12_82333603_2097152
import Tile65_1_12_84430755_2097152
import Tile65_1_12_86527907_2097152
import Tile65_1_12_88625059_2097152
import Tile65_1_12_90722211_2097152
import Tile65_1_12_92819363_2097152
import Tile65_1_12_94916515_2097152
import Tile65_1_12_97013667_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_32
theorem covered : Span 1 858906060 1189329828 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_6_143151010_2097152.covered Tile65_1_6_145248162_2097152.covered) (merge (by decide) Tile65_1_6_147345314_2097152.covered Tile65_1_6_149442466_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_6_151539618_544676.covered Tile65_1_12_76042147_2097152.covered) (merge (by decide) Tile65_1_12_78139299_2097152.covered Tile65_1_12_80236451_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_12_82333603_2097152.covered Tile65_1_12_84430755_2097152.covered) (merge (by decide) Tile65_1_12_86527907_2097152.covered Tile65_1_12_88625059_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_12_90722211_2097152.covered Tile65_1_12_92819363_2097152.covered) (merge (by decide) Tile65_1_12_94916515_2097152.covered Tile65_1_12_97013667_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_32
