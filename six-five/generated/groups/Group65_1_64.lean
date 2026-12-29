import Tile65_1_24_73808826_2097152
import Tile65_1_24_75905978_2097152
import Tile65_1_24_78003130_2097152
import Tile65_1_24_80100282_2097152
import Tile65_1_24_82197434_2097152
import Tile65_1_24_84294586_2097152
import Tile65_1_24_86391738_2097152
import Tile65_1_24_88488890_2097152
import Tile65_1_24_90586042_2097152
import Tile65_1_24_92683194_2097152
import Tile65_1_24_94780346_272339
import Tile65_1_30_76042148_2097152
import Tile65_1_30_78139300_2097152
import Tile65_1_30_80236452_2097152
import Tile65_1_30_82333604_2097152
import Tile65_1_30_84430756_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_64
theorem covered : Span 1 1771411824 2595837240 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_24_73808826_2097152.covered Tile65_1_24_75905978_2097152.covered) (merge (by decide) Tile65_1_24_78003130_2097152.covered Tile65_1_24_80100282_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_24_82197434_2097152.covered Tile65_1_24_84294586_2097152.covered) (merge (by decide) Tile65_1_24_86391738_2097152.covered Tile65_1_24_88488890_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_24_90586042_2097152.covered Tile65_1_24_92683194_2097152.covered) (merge (by decide) Tile65_1_24_94780346_272339.covered Tile65_1_30_76042148_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_30_78139300_2097152.covered Tile65_1_30_80236452_2097152.covered) (merge (by decide) Tile65_1_30_82333604_2097152.covered Tile65_1_30_84430756_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_64
