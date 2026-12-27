import Reject
set_option autoImplicit false
set_option maxRecDepth 32000
set_option Elab.async false
set_option maxHeartbeats 4000000
namespace Reject.Strict69
def pool2 : List Nat := []
def rows2 : List (List Nat) := []
theorem success2 : checked 5 4 1 69 pool2 rows2 = true := by rfl
def a1 : List Nat := [54, 60, 64]
def h1 : List (List Nat) := [[64, 60], [64], []]
def pool1 := a1 ++ pool2
def rows1 := h1 ++ rows2
theorem check1 : partOK 5 4 1 69 pool2 a1 h1 = true := by decide +kernel
theorem success1 : checked 5 4 1 69 pool1 rows1 = true :=
  join check1 (by decide +kernel) success2
def a0 : List Nat := [1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 18, 20, 24, 25, 27, 30, 32, 36, 40, 45, 48, 50]
def h0 : List (List Nat) := [[], [], [], [], [6], [], [9], [10], [12], [], [16, 18], [18], [20], [24], [27, 25], [27, 30], [32, 30], [32, 36], [36], [40], [48, 45], [50, 48, 54], [54, 50], [54, 60]]
def pool0 := a0 ++ pool1
def rows0 := h0 ++ rows1
theorem check0 : partOK 5 4 1 69 pool1 a0 h0 = true := by decide +kernel
theorem success0 : checked 5 4 1 69 pool0 rows0 = true :=
  join check0 (by decide +kernel) success1
theorem hasOne : 1 ∈ pool0 := member pool0 [1] (by decide +kernel) 1 (by simp)
theorem grows2 : closed pool0 69 2 = true := by decide +kernel
theorem grows3 : closed pool0 69 3 = true := by decide +kernel
theorem grows5 : closed pool0 69 5 = true := by decide +kernel
theorem sorted : ordered pool0 = true := by decide +kernel
theorem lastFails : ¬ Fits 5 4 1 69 :=
  impossible hasOne grows2 grows3 grows5 sorted success0
#check @lastFails
#print axioms lastFails
end Reject.Strict69
