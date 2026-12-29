import PartStrictP12
set_option autoImplicit false
set_option maxRecDepth 32000
set_option Elab.async false
set_option maxHeartbeats 4000000
namespace Reject.Strict
def a2 : List Nat := [240, 243, 250, 256, 270, 288, 300, 320, 324, 360, 375, 384, 400, 405, 432, 450, 480, 486, 500, 512, 540, 576, 600, 625]
def h2 : List (List Nat) := [[243, 256, 270, 250], [288, 256, 270, 250], [256, 288, 270], [288, 270, 300], [288, 320, 300], [324, 320, 300], [324, 320], [324, 360, 375], [384, 360, 375], [384, 405, 400, 375], [400, 384, 432, 405], [432, 405, 400, 450], [432, 405, 450], [432, 480, 450], [512, 486, 480, 450, 500], [486, 512, 480, 500], [486, 512, 540, 500], [576, 512, 540, 500], [512, 576, 540], [576, 540, 600], [576, 640, 600, 625], [648, 640, 625, 600, 675], [648, 640, 675, 625], [640, 720, 675, 648, 729]]
def pool2 := a2 ++ pool3
def rows2 := h2 ++ rows3
theorem check2 : partOK 6 5 1 456252876 pool3 a2 h2 = true := by decide +kernel
theorem success2 : checked 6 5 1 456252876 pool2 rows2 = true :=
  join check2 (by decide +kernel) success3
def a1 : List Nat := [54, 60, 64, 72, 75, 80, 81, 90, 96, 100, 108, 120, 125, 128, 135, 144, 150, 160, 162, 180, 192, 200, 216, 225]
def h1 : List (List Nat) := [[64, 60], [64], [72, 75], [81, 80, 75], [81, 80], [81, 90], [96, 90], [96, 100], [108, 100], [108], [128, 120, 125], [128, 135, 125], [128, 144, 135], [144, 135, 150], [144, 160, 150], [162, 160, 150], [162, 160], [162, 180], [192, 180], [192, 200], [216, 200, 225], [216, 225], [256, 243, 240, 225, 250], [243, 256, 240, 250]]
def pool1 := a1 ++ pool2
def rows1 := h1 ++ rows2
theorem check1 : partOK 6 5 1 456252876 pool2 a1 h1 = true := by decide +kernel
theorem success1 : checked 6 5 1 456252876 pool1 rows1 = true :=
  join check1 (by decide +kernel) success2
def a0 : List Nat := [1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 18, 20, 24, 25, 27, 30, 32, 36, 40, 45, 48, 50]
def h0 : List (List Nat) := [[], [], [], [], [], [], [9], [10], [], [], [16], [18], [20], [], [27, 25], [27], [32, 30], [32], [36], [40], [45], [48, 50], [54, 50], [54]]
def pool0 := a0 ++ pool1
def rows0 := h0 ++ rows1
theorem check0 : partOK 6 5 1 456252876 pool1 a0 h0 = true := by decide +kernel
theorem success0 : checked 6 5 1 456252876 pool0 rows0 = true :=
  join check0 (by decide +kernel) success1
end Reject.Strict
