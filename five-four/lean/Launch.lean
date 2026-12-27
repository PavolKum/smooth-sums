import Data
import P0
import P1
import P2
import P3
import P4
import P5
import P6
import P7
import P8
import P9
import P10
import P11
import P12
import P13
import P14
import P15
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
theorem band : Covers w 2589760945 6056373058 := split (by decide +kernel) (p15 (p14 (p13 (p12 (p11 (p10 (p9 (p8 (p7 (p6 (p5 (p4 (p3 (p2 (p1 (p0 upto0))))))))))))))))
def es : List (Nat × Nat × Nat) := [(15,2,4), (0,10,5), (11,6,3), (5,1,9), (22,2,1), (7,10,2), (1,5,8), (18,6,0), (3,14,1), (12,1,6), (8,5,5), (2,0,11), (19,1,3), (4,9,4), (15,5,2), (0,13,3), (9,0,8), (26,1,0), (11,9,1), (5,4,7), (7,13,0), (16,0,5), (1,8,6), (12,4,4), (23,0,2), (8,8,3), (2,3,9), (19,4,1), (4,12,2), (15,8,0), (0,16,1), (9,3,6), (5,7,5), (16,3,3), (1,11,4), (12,7,2), (6,2,8), (23,3,0), (8,11,1), (2,6,7), (4,15,0), (13,2,5)]
/-- the statement in plain terms, no checker definitions in it -/
theorem launch (m : Nat) (h1 : 2589760945 ≤ m) (h2 : m ≤ 6056373058) :
    ∃ ys : List Nat, ys.Nodup ∧ ys.sum = m ∧
      (∀ v ∈ ys, ∃ i j k : Nat, v = 2^i * 3^j * 5^k) ∧ (∀ v ∈ ys, 184320000 ≤ v ∧ 4*v ≤ 5*184320000) := by
  obtain ⟨ys,nd,mem,e⟩ := band m h1 h2
  have win : w.all (fun v => decide (184320000 ≤ v ∧ 4*v ≤ 5*184320000)) = true := by decide +kernel
  have sm : w = es.map (fun t => 2^t.1 * 3^t.2.1 * 5^t.2.2) := by decide +kernel
  refine ⟨ys,nd,e,?_,fun v hv => by simpa using List.all_eq_true.mp win v (mem v hv)⟩
  intro v hv
  have h := mem v hv
  rw [sm] at h
  obtain ⟨t,_,rfl⟩ := List.mem_map.mp h
  exact ⟨t.1,t.2.1,t.2.2,rfl⟩
#print axioms launch
#check @launch
end Seg
