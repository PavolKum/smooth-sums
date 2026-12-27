import CrossAll
set_option autoImplicit false
namespace Oct.Bridge
theorem middle : Join.Middle start := by
  apply done
  intro m lo hi
  exact CrossAll.covered m (by unfold start at lo;omega) (by omega)
#check middle
#print axioms middle
end Oct.Bridge
