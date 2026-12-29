import Group65_0_0
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Cover65_0
theorem covered : Span 0 261669010 456252877 :=
  by
  intro m l u
  exact Group65_0_0.covered m (by omega) (by omega)
#check covered
#print axioms covered
end Oct.Six.Cover65_0
