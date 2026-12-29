import Tile65_0_6_43611501_2097152
import Tile65_0_6_45708653_2097152
import Tile65_0_6_47805805_2097152
import Tile65_0_6_49902957_2097152
import Tile65_0_6_52000109_2097152
import Tile65_0_6_54097261_2097152
import Tile65_0_6_56194413_2097152
import Tile65_0_6_58291565_2097152
import Tile65_0_6_60388717_2097152
import Tile65_0_6_62485869_2097152
import Tile65_0_6_64583021_2097152
import Tile65_0_6_66680173_2097152
import Tile65_0_6_68777325_2097152
import Tile65_0_6_70874477_2097152
import Tile65_0_6_72971629_2097152
import Tile65_0_6_75068781_973366
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Group65_0_0
theorem covered : Span 0 261669006 456252882 :=
  (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_0_6_43611501_2097152.covered Tile65_0_6_45708653_2097152.covered) (merge (by decide) Tile65_0_6_47805805_2097152.covered Tile65_0_6_49902957_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_0_6_52000109_2097152.covered Tile65_0_6_54097261_2097152.covered) (merge (by decide) Tile65_0_6_56194413_2097152.covered Tile65_0_6_58291565_2097152.covered))) (merge (by decide) (merge (by decide) (merge (by decide) Tile65_0_6_60388717_2097152.covered Tile65_0_6_62485869_2097152.covered) (merge (by decide) Tile65_0_6_64583021_2097152.covered Tile65_0_6_66680173_2097152.covered)) (merge (by decide) (merge (by decide) Tile65_0_6_68777325_2097152.covered Tile65_0_6_70874477_2097152.covered) (merge (by decide) Tile65_0_6_72971629_2097152.covered Tile65_0_6_75068781_973366.covered))))
#check covered
#print axioms covered
end Oct.Six.Group65_0_0
