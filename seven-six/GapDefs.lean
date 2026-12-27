import Join
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
open Oct

def Allowed (s t : Nat) : Prop :=
  (6*s ≤ 7*t → 625*s ≤ 729*t) ∧
  (s ≤ 11880262287 → t ≤ 11880262287 → 4096000*s < 4782969*t → 6*s ≤ 7*t)

def passes (s t : Nat) : Bool :=
  (decide (7*t < 6*s) || decide (625*s ≤ 729*t)) &&
  (decide (11880262287 < s) || decide (11880262287 < t) ||
   decide (4782969*t ≤ 4096000*s) || decide (6*s ≤ 7*t))
def both (s t : Nat) : Bool := passes s t && passes t s

def cell (i j k : Nat) : Bool :=
  let a := 2^i
  let b := 3^j
  let c := 5^k
  both (a*b*c) 1 && both (a*b) c && both (a*c) b && both a (b*c)

/- Check one binary exponent at a time to keep the kernel below the memory cap. -/
end Plateau
