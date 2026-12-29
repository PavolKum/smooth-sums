import Tile65_1_12_99110819_2097152
import Tile65_1_12_101207971_2097152
import Tile65_1_12_103305123_2097152
import Tile65_1_12_105402275_2097152
import Tile65_1_12_107499427_2097152
import Tile65_1_12_109596579_2097152
import Tile65_1_12_111693731_2097152
import Tile65_1_12_113790883_272337
import Tile65_1_24_57031610_2097152
import Tile65_1_24_59128762_2097152
import Tile65_1_24_61225914_2097152
import Tile65_1_24_63323066_2097152
import Tile65_1_24_65420218_2097152
import Tile65_1_24_67517370_2097152
import Tile65_1_24_69614522_2097152
import Tile65_1_24_71711674_2097152
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_1_48
theorem covered : Span 1 1189329828 1771411824 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_12_99110819_2097152.covered Tile65_1_12_101207971_2097152.covered) (merge (by decide) Tile65_1_12_103305123_2097152.covered Tile65_1_12_105402275_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_12_107499427_2097152.covered Tile65_1_12_109596579_2097152.covered) (merge (by decide) Tile65_1_12_111693731_2097152.covered Tile65_1_12_113790883_272337.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_1_24_57031610_2097152.covered Tile65_1_24_59128762_2097152.covered) (merge (by decide) Tile65_1_24_61225914_2097152.covered Tile65_1_24_63323066_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_1_24_65420218_2097152.covered Tile65_1_24_67517370_2097152.covered) (merge (by decide) Tile65_1_24_69614522_2097152.covered Tile65_1_24_71711674_2097152.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_1_48
