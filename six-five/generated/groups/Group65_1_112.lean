import Tile65_1_60_76042147_2097152
import Tile65_1_60_78139299_2097152
import Tile65_1_60_80236451_2097152
import Tile65_1_60_82333603_2097152
import Tile65_1_60_84430755_2097152
import Tile65_1_60_86527907_2097152
import Tile65_1_60_88625059_2097152
import Tile65_1_60_90722211_2097152
import Tile65_1_60_92819363_2097152
import Tile65_1_60_94916515_2097152
import Tile65_1_60_97013667_2097152
import Tile65_1_60_99110819_2097152
import Tile65_1_60_101207971_2097152
import Tile65_1_60_103305123_2097152
import Tile65_1_60_105402275_2097152
import Tile65_1_60_107499427_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_112
theorem covered : Span 1 4562528820 6575794740 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_60_76042147_2097152.covered Tile65_1_60_78139299_2097152.covered) (merge (by decide) Tile65_1_60_80236451_2097152.covered Tile65_1_60_82333603_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_60_84430755_2097152.covered Tile65_1_60_86527907_2097152.covered) (merge (by decide) Tile65_1_60_88625059_2097152.covered Tile65_1_60_90722211_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_60_92819363_2097152.covered Tile65_1_60_94916515_2097152.covered) (merge (by decide) Tile65_1_60_97013667_2097152.covered Tile65_1_60_99110819_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_60_101207971_2097152.covered Tile65_1_60_103305123_2097152.covered) (merge (by decide) Tile65_1_60_105402275_2097152.covered Tile65_1_60_107499427_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_112
