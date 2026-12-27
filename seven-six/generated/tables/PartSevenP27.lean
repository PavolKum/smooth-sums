import PartSevenP26
set_option autoImplicit false
set_option maxRecDepth 32000
set_option Elab.async false
set_option maxHeartbeats 4000000
namespace Reject.Seven
def a1 : List Nat := [54, 60, 64, 72, 75, 80, 81, 90, 96, 100, 108, 120, 125, 128, 135, 144, 150, 160, 162, 180, 192, 200, 216, 225]
def h1 : List (List Nat) := [[60], [64], [72], [81, 80, 75], [81, 80], [81, 90], [90], [96, 100], [108, 100], [108], [120, 125], [128, 135, 125], [128, 144, 135], [144, 135], [144, 150], [162, 160, 150], [162, 160], [162, 180], [180], [192, 200], [216, 200], [216, 225], [243, 240, 225, 250], [243, 256, 240, 250]]
def pool1 := a1 ++ pool2
def rows1 := h1 ++ rows2
theorem check1 : partOK 7 6 0 11880262287 pool2 a1 h1 = true := by decide +kernel
theorem success1 : checked 7 6 0 11880262287 pool1 rows1 = true :=
  join check1 (by decide +kernel) success2
def a0 : List Nat := [1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 18, 20, 24, 25, 27, 30, 32, 36, 40, 45, 48, 50]
def h0 : List (List Nat) := [[], [], [], [], [], [], [9], [10], [], [], [16], [18], [20], [], [27, 25], [27], [30], [32], [36], [40], [45], [48, 50], [54, 50], [54]]
def pool0 := a0 ++ pool1
def rows0 := h0 ++ rows1
theorem check0 : partOK 7 6 0 11880262287 pool1 a0 h0 = true := by decide +kernel
theorem success0 : checked 7 6 0 11880262287 pool0 rows0 = true :=
  join check0 (by decide +kernel) success1
end Reject.Seven
