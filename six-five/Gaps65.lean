import Reduce65
import Bridge65

/- Explicit interface from the two finite covers to the existing reduction. -/
set_option autoImplicit false
namespace SixFifths
open Oct.Six

theorem toStrict (cover : Span 1 456252877 11880262288) : StrictGap := by
  intro m lo hi residues
  exact cover m lo hi lo hi (fun _ => residues)

theorem toClosed (cover : Span 0 261669010 456252877) : ClosedGap := by
  intro m lo hi
  exact cover m lo (Nat.lt_succ_of_le hi) lo (Nat.lt_succ_of_le hi) (by intro h; cases h)

#print axioms toStrict
#print axioms toClosed
end SixFifths
