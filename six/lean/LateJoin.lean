import Descend
import Late0To3
import Late3To6
import Late6To9
import Late9To12
import Late12To15
import Late15To18
import Late18To21
import Late21To24
import Late24To27
import Late27To30
import Late30To33
import Late33To36
import Late36To39
import Late39To42
import Late42To45
import Late45To48
import Late48To51
import Late51To54
import Late54To57
import Late57To60
import Late60To63

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace Descent
open Reject.Many

theorem exactSeeds : seeds =
    Late0To3.targets ++
    Late3To6.targets ++
    Late6To9.targets ++
    Late9To12.targets ++
    Late12To15.targets ++
    Late15To18.targets ++
    Late18To21.targets ++
    Late21To24.targets ++
    Late24To27.targets ++
    Late27To30.targets ++
    Late30To33.targets ++
    Late33To36.targets ++
    Late36To39.targets ++
    Late39To42.targets ++
    Late42To45.targets ++
    Late45To48.targets ++
    Late48To51.targets ++
    Late51To54.targets ++
    Late54To57.targets ++
    Late57To60.targets ++
    Late60To63.targets := by decide +kernel

def Misses (xs : List Nat) : Prop := ∀ n ∈ xs, ¬ Reject.Fits 7 6 0 n

theorem both {xs ys : List Nat} (a : Misses xs) (b : Misses ys) : Misses (xs ++ ys) := by
  intro n hn
  rcases List.mem_append.mp hn with hx | hy
  · exact a n hx
  · exact b n hy

theorem all63 : ∀ n ∈ seeds, ¬ Reject.Fits 7 6 0 n := by
  have hLate0To3 : Misses Late0To3.targets := Late0To3.expanded
  have hLate3To6 : Misses Late3To6.targets := Late3To6.expanded
  have hLate6To9 : Misses Late6To9.targets := Late6To9.expanded
  have hLate9To12 : Misses Late9To12.targets := Late9To12.expanded
  have hLate12To15 : Misses Late12To15.targets := Late12To15.expanded
  have hLate15To18 : Misses Late15To18.targets := Late15To18.expanded
  have hLate18To21 : Misses Late18To21.targets := Late18To21.expanded
  have hLate21To24 : Misses Late21To24.targets := Late21To24.expanded
  have hLate24To27 : Misses Late24To27.targets := Late24To27.expanded
  have hLate27To30 : Misses Late27To30.targets := Late27To30.expanded
  have hLate30To33 : Misses Late30To33.targets := Late30To33.expanded
  have hLate33To36 : Misses Late33To36.targets := Late33To36.expanded
  have hLate36To39 : Misses Late36To39.targets := Late36To39.expanded
  have hLate39To42 : Misses Late39To42.targets := Late39To42.expanded
  have hLate42To45 : Misses Late42To45.targets := Late42To45.expanded
  have hLate45To48 : Misses Late45To48.targets := Late45To48.expanded
  have hLate48To51 : Misses Late48To51.targets := Late48To51.expanded
  have hLate51To54 : Misses Late51To54.targets := Late51To54.expanded
  have hLate54To57 : Misses Late54To57.targets := Late54To57.expanded
  have hLate57To60 : Misses Late57To60.targets := Late57To60.expanded
  have hLate60To63 : Misses Late60To63.targets := Late60To63.expanded
  have joined := both hLate0To3 (both hLate3To6 (both hLate6To9 (both hLate9To12 (both hLate12To15 (both hLate15To18 (both hLate18To21 (both hLate21To24 (both hLate24To27 (both hLate27To30 (both hLate30To33 (both hLate33To36 (both hLate36To39 (both hLate39To42 (both hLate42To45 (both hLate45To48 (both hLate48To51 (both hLate51To54 (both hLate54To57 (both hLate57To60 (hLate60To63))))))))))))))))))))
  exact joined

theorem all149 : ∀ n ∈ derived, ¬ Reject.Fits 7 6 0 n :=
  reduced all63

#check all63
#check all149
#print axioms all63
#print axioms all149
end Descent
