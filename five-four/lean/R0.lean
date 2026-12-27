import Seg
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace R0
def w : List Nat := [27337500, 27648000, 27993600, 28125000, 28311552, 28343520, 28697814, 28800000, 29160000, 29296875, 29491200, 29524500, 29859840, 30000000, 30233088, 30375000, 30720000, 31104000, 31250000, 31457280, 31492800, 31640625, 31850496, 31886460, 32000000, 32400000, 32768000, 32805000, 33177600, 33554432, 33592320, 33750000, 34012224, 34171875]
def b : List Nat := [864000, 874800, 884736, 885735, 900000, 911250, 921600, 933120, 937500, 944784, 960000, 972000, 983040, 984150, 995328, 1000000, 1012500, 1024000, 1036800, 1048576, 1049760, 1062882]
def D : List (List Nat) := [[29296875, 31640625, 34171875], [14348907], [6834375, 7381125, 7971615], [3515625, 3796875, 4100625], [1953125, 2109375]]
theorem c0 : Class b D 511134529 535696072 0 := by decide +kernel
theorem c1 : Class b D 511134529 535696072 1 := by decide +kernel
theorem c2 : Class b D 511134529 535696072 2 := by decide +kernel
theorem c3 : Class b D 511134529 535696072 3 := by decide +kernel
theorem c4 : Class b D 511134529 535696072 4 := by decide +kernel
theorem c5 : Class b D 511134529 535696072 5 := by decide +kernel
theorem c6 : Class b D 511134529 535696072 6 := by decide +kernel
theorem c7 : Class b D 511134529 535696072 7 := by decide +kernel
theorem c8 : Class b D 511134529 535696072 8 := by decide +kernel
theorem c9 : Class b D 511134529 535696072 9 := by decide +kernel
theorem c10 : Class b D 511134529 535696072 10 := by decide +kernel
theorem c11 : Class b D 511134529 535696072 11 := by decide +kernel
theorem c12 : Class b D 511134529 535696072 12 := by decide +kernel
theorem c13 : Class b D 511134529 535696072 13 := by decide +kernel
theorem c14 : Class b D 511134529 535696072 14 := by decide +kernel
theorem c15 : Class b D 511134529 535696072 15 := by decide +kernel
theorem c16 : Class b D 511134529 535696072 16 := by decide +kernel
theorem c17 : Class b D 511134529 535696072 17 := by decide +kernel
theorem c18 : Class b D 511134529 535696072 18 := by decide +kernel
theorem c19 : Class b D 511134529 535696072 19 := by decide +kernel
theorem c20 : Class b D 511134529 535696072 20 := by decide +kernel
theorem c21 : Class b D 511134529 535696072 21 := by decide +kernel
theorem c22 : Class b D 511134529 535696072 22 := by decide +kernel
theorem c23 : Class b D 511134529 535696072 23 := by decide +kernel
theorem c24 : Class b D 511134529 535696072 24 := by decide +kernel
theorem c25 : Class b D 511134529 535696072 25 := by decide +kernel
theorem c26 : Class b D 511134529 535696072 26 := by decide +kernel
theorem c27 : Class b D 511134529 535696072 27 := by decide +kernel
theorem c28 : Class b D 511134529 535696072 28 := by decide +kernel
theorem c29 : Class b D 511134529 535696072 29 := by decide +kernel
theorem c30 : Class b D 511134529 535696072 30 := by decide +kernel
theorem c31 : Class b D 511134529 535696072 31 := by decide +kernel
theorem p0 (u0 : Upto b D 511134529 535696072 0) : Upto b D 511134529 535696072 32 := by
  have u1 : Upto b D 511134529 535696072 1 := step u0 c0
  have u2 : Upto b D 511134529 535696072 2 := step u1 c1
  have u3 : Upto b D 511134529 535696072 3 := step u2 c2
  have u4 : Upto b D 511134529 535696072 4 := step u3 c3
  have u5 : Upto b D 511134529 535696072 5 := step u4 c4
  have u6 : Upto b D 511134529 535696072 6 := step u5 c5
  have u7 : Upto b D 511134529 535696072 7 := step u6 c6
  have u8 : Upto b D 511134529 535696072 8 := step u7 c7
  have u9 : Upto b D 511134529 535696072 9 := step u8 c8
  have u10 : Upto b D 511134529 535696072 10 := step u9 c9
  have u11 : Upto b D 511134529 535696072 11 := step u10 c10
  have u12 : Upto b D 511134529 535696072 12 := step u11 c11
  have u13 : Upto b D 511134529 535696072 13 := step u12 c12
  have u14 : Upto b D 511134529 535696072 14 := step u13 c13
  have u15 : Upto b D 511134529 535696072 15 := step u14 c14
  have u16 : Upto b D 511134529 535696072 16 := step u15 c15
  have u17 : Upto b D 511134529 535696072 17 := step u16 c16
  have u18 : Upto b D 511134529 535696072 18 := step u17 c17
  have u19 : Upto b D 511134529 535696072 19 := step u18 c18
  have u20 : Upto b D 511134529 535696072 20 := step u19 c19
  have u21 : Upto b D 511134529 535696072 21 := step u20 c20
  have u22 : Upto b D 511134529 535696072 22 := step u21 c21
  have u23 : Upto b D 511134529 535696072 23 := step u22 c22
  have u24 : Upto b D 511134529 535696072 24 := step u23 c23
  have u25 : Upto b D 511134529 535696072 25 := step u24 c24
  have u26 : Upto b D 511134529 535696072 26 := step u25 c25
  have u27 : Upto b D 511134529 535696072 27 := step u26 c26
  have u28 : Upto b D 511134529 535696072 28 := step u27 c27
  have u29 : Upto b D 511134529 535696072 29 := step u28 c28
  have u30 : Upto b D 511134529 535696072 30 := step u29 c29
  have u31 : Upto b D 511134529 535696072 31 := step u30 c30
  have u32 : Upto b D 511134529 535696072 32 := step u31 c31
  exact u32
theorem band : Covers w 511134529 535696072 := split (by decide +kernel) (p0 upto0)
#print axioms band
end R0
end Seg
