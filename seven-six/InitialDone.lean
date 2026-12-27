import Group0
import Group1
import Group2
set_option autoImplicit false

namespace Oct.Ribbon
theorem initial : Four.Initial := by
  intro i hi
  have h : i=0 ∨ i=1 ∨ i=2 := by omega
  rcases h with rfl|rfl|rfl
  · exact panel0
  · exact panel1
  · exact panel2

theorem upper (m : Nat) (lo : 365897128500 ≤ m) : Rep 7 6 m :=
  Four.tail initial m lo

#check initial
#check upper
#print axioms initial
#print axioms upper
end Oct.Ribbon
