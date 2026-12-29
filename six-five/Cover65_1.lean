import Group65_1_0
import Group65_1_16
import Group65_1_32
import Group65_1_48
import Group65_1_64
import Group65_1_80
import Group65_1_96
import Group65_1_112
import Group65_1_128
import Group65_1_144
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Cover65_1
theorem covered : Span 1 456252877 11880262288 :=
  by
  intro m l u
  exact (merge (by decide) (merge (by decide) (merge (by decide) (merge (by decide) Group65_1_0.covered Group65_1_16.covered) (merge (by decide) Group65_1_32.covered Group65_1_48.covered)) (merge (by decide) (merge (by decide) Group65_1_64.covered Group65_1_80.covered) (merge (by decide) Group65_1_96.covered Group65_1_112.covered))) (merge (by decide) Group65_1_128.covered Group65_1_144.covered)) m (by omega) (by omega)
#check covered
#print axioms covered
end Oct.Six.Cover65_1
