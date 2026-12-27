import Low54P0
import Low54P1
import Low54P2
import Low54P3
import Low54P4
import Low54P5
import Low54P6
import Low54P7
set_option autoImplicit false
set_option maxRecDepth 16384
set_option Elab.async false
namespace E54.Low54
open Close
open E54.Lower54 (E)

theorem all0 : Cov 1 1794522 := part0
theorem all1 : Cov 1 2339289 := join all0 (show Cov (1794522+1) 2339289 from part1)
theorem all2 : Cov 1 2975402 := join all1 (show Cov (2339289+1) 2975402 from part2)
theorem all3 : Cov 1 3517397 := join all2 (show Cov (2975402+1) 3517397 from part3)
theorem all4 : Cov 1 3799582 := join all3 (show Cov (3517397+1) 3799582 from part4)
theorem all5 : Cov 1 4112186 := join all4 (show Cov (3799582+1) 4112186 from part5)
theorem all6 : Cov 1 4337339 := join all5 (show Cov (4112186+1) 4337339 from part6)
theorem all7 : Cov 1 4820631 := join all6 (show Cov (4337339+1) 4820631 from part7)

/-- Every positive integer up to 4820631 that is not a listed exception is representable. -/
theorem low (m : Nat) (pos : 0 < m) (top : m ≤ 4820631) (ne : E.testBit m = false) : Weak m 5 4 :=
  all7 m pos top ne
#print axioms low
end E54.Low54
