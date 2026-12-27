import Lean
import Tiles
open Lean Elab Term

/- This expression generator only supplies numeral arguments to leaf and fork.
   A separate Lean proof requires the combined bits to be exactly the true bitmap. -/
def tiledDigits (z step : Nat) : Nat → Expr
  | 0 => mkApp (mkConst ``Oct.Ribbon.Tree.leaf) (mkRawNatLit (z &&& ((1 <<< (2*step))-1)))
  | n+1 =>
    let w := step <<< n
    mkApp3 (mkConst ``Oct.Ribbon.Tree.fork) (mkRawNatLit w)
      (tiledDigits z step n) (tiledDigits (z >>> w) step n)

syntax "tiles% " num num num " [" num,* "]" : term
elab_rules : term
  | `(tiles% $step:num $depth:num $d:num [ $xs:num,* ]) => do
    let mut b : Nat := 1
    for x in xs.getElems do
      let v := x.getNat
      if v % d.getNat == 0 then
        b := b ||| (b <<< (v/d.getNat))
    return tiledDigits b step.getNat depth.getNat

example : (tiles% 2 2 3 [3,6,9,13]).join = 127 := by decide +kernel
