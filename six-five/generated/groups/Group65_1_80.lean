import Tile65_1_30_86527908_2097152
import Tile65_1_30_88625060_2097152
import Tile65_1_30_90722212_2097152
import Tile65_1_30_92819364_2097152
import Tile65_1_30_94916516_2097152
import Tile65_1_30_97013668_2097152
import Tile65_1_30_99110820_2097152
import Tile65_1_30_101207972_2097152
import Tile65_1_30_103305124_2097152
import Tile65_1_30_105402276_2097152
import Tile65_1_30_107499428_2097152
import Tile65_1_30_109596580_2097152
import Tile65_1_30_111693732_2097152
import Tile65_1_30_113790884_2097152
import Tile65_1_30_115888036_2097152
import Tile65_1_30_117985188_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_80
theorem covered : Span 1 2595837240 3602470200 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_30_86527908_2097152.covered Tile65_1_30_88625060_2097152.covered) (merge (by decide) Tile65_1_30_90722212_2097152.covered Tile65_1_30_92819364_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_30_94916516_2097152.covered Tile65_1_30_97013668_2097152.covered) (merge (by decide) Tile65_1_30_99110820_2097152.covered Tile65_1_30_101207972_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_30_103305124_2097152.covered Tile65_1_30_105402276_2097152.covered) (merge (by decide) Tile65_1_30_107499428_2097152.covered Tile65_1_30_109596580_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_30_111693732_2097152.covered Tile65_1_30_113790884_2097152.covered) (merge (by decide) Tile65_1_30_115888036_2097152.covered Tile65_1_30_117985188_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_80
