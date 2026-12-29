import Tile65_1_60_143151011_2097152
import Tile65_1_60_145248163_2097152
import Tile65_1_60_147345315_2097152
import Tile65_1_60_149442467_2097152
import Tile65_1_60_151539619_544675
import Tile65_1_120_76042147_2097152
import Tile65_1_120_78139299_2097152
import Tile65_1_120_80236451_2097152
import Tile65_1_120_82333603_2097152
import Tile65_1_120_84430755_2097152
import Tile65_1_120_86527907_2097152
import Tile65_1_120_88625059_2097152
import Tile65_1_120_90722211_2097152
import Tile65_1_120_92819363_2097152
import Tile65_1_120_94916515_2097152
import Tile65_1_120_97013667_1988519
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_144
theorem covered : Span 1 8589060660 11880262320 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_60_143151011_2097152.covered Tile65_1_60_145248163_2097152.covered) (merge (by decide) Tile65_1_60_147345315_2097152.covered Tile65_1_60_149442467_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_60_151539619_544675.covered Tile65_1_120_76042147_2097152.covered) (merge (by decide) Tile65_1_120_78139299_2097152.covered Tile65_1_120_80236451_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_120_82333603_2097152.covered Tile65_1_120_84430755_2097152.covered) (merge (by decide) Tile65_1_120_86527907_2097152.covered Tile65_1_120_88625059_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_120_90722211_2097152.covered Tile65_1_120_92819363_2097152.covered) (merge (by decide) Tile65_1_120_94916515_2097152.covered Tile65_1_120_97013667_1988519.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_144
