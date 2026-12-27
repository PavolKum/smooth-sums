import Reject
set_option autoImplicit false
set_option maxRecDepth 32000
set_option Elab.async false
set_option maxHeartbeats 4000000
namespace Reject.TightRej
def pool4 : List Nat := []
def rows4 : List (List Nat) := []
theorem success4 : checked 729 625 1 1354 pool4 rows4 = true := by rfl
def a3 : List Nat := [640, 648, 675, 720, 729, 750, 768, 800, 810, 864, 900, 960, 972, 1000, 1024, 1080, 1125, 1152, 1200, 1215, 1250, 1280, 1296, 1350]
def h3 : List (List Nat) := [[720, 675, 648, 729], [729, 720, 675, 750], [729, 768, 720, 750], [800, 729, 768, 810, 750], [768, 810, 800, 750], [800, 768, 864, 810], [864, 810, 800], [864, 810, 900], [864, 900], [972, 960, 900, 1000], [972, 1024, 960, 1000], [972, 1024, 1080, 1000], [1024, 1080, 1000, 1125], [1024, 1152, 1080, 1125], [1152, 1080, 1125], [1152, 1215, 1200, 1125, 1250], [1215, 1250, 1280, 1200, 1152, 1296], [1296, 1215, 1280, 1200, 1250], [1296, 1215, 1280, 1350, 1250], [1296, 1280, 1350, 1250], [1296, 1280, 1350], [1296, 1350], [1350], []]
def pool3 := a3 ++ pool4
def rows3 := h3 ++ rows4
theorem check3 : partOK 729 625 1 1354 pool4 a3 h3 = true := by decide +kernel
theorem success3 : checked 729 625 1 1354 pool3 rows3 = true :=
  join check3 (by decide +kernel) success4
def a2 : List Nat := [240, 243, 250, 256, 270, 288, 300, 320, 324, 360, 375, 384, 400, 405, 432, 450, 480, 486, 500, 512, 540, 576, 600, 625]
def h2 : List (List Nat) := [[243, 256, 270, 250], [256, 270, 250], [256, 288, 270], [288, 270], [288, 300], [324, 320, 300], [324, 320], [324, 360], [360, 375], [384, 405, 400, 375], [400, 384, 432, 405], [432, 405, 400], [432, 405, 450], [432, 450], [486, 480, 450, 500], [486, 512, 480, 500], [486, 512, 540, 500], [512, 540, 500], [512, 576, 540], [576, 540], [576, 600, 625], [648, 640, 600, 625], [648, 640, 675, 625], [648, 640, 720, 675]]
def pool2 := a2 ++ pool3
def rows2 := h2 ++ rows3
theorem check2 : partOK 729 625 1 1354 pool3 a2 h2 = true := by decide +kernel
theorem success2 : checked 729 625 1 1354 pool2 rows2 = true :=
  join check2 (by decide +kernel) success3
def a1 : List Nat := [54, 60, 64, 72, 75, 80, 81, 90, 96, 100, 108, 120, 125, 128, 135, 144, 150, 160, 162, 180, 192, 200, 216, 225]
def h1 : List (List Nat) := [[60], [64], [72], [81, 80, 75], [81, 80], [81, 90], [90], [96, 100], [108, 100], [108], [120, 125], [128, 135, 125], [128, 144, 135], [144, 135], [144, 150], [162, 160, 150], [162, 160], [162, 180], [180], [192, 200], [216, 200], [216, 225], [243, 240, 225, 250], [243, 256, 240, 250]]
def pool1 := a1 ++ pool2
def rows1 := h1 ++ rows2
theorem check1 : partOK 729 625 1 1354 pool2 a1 h1 = true := by decide +kernel
theorem success1 : checked 729 625 1 1354 pool1 rows1 = true :=
  join check1 (by decide +kernel) success2
def a0 : List Nat := [1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 18, 20, 24, 25, 27, 30, 32, 36, 40, 45, 48, 50]
def h0 : List (List Nat) := [[], [], [], [], [], [], [9], [10], [], [], [16], [18], [20], [], [27, 25], [27], [30], [32], [36], [40], [45], [48, 50], [54, 50], [54]]
def pool0 := a0 ++ pool1
def rows0 := h0 ++ rows1
theorem check0 : partOK 729 625 1 1354 pool1 a0 h0 = true := by decide +kernel
theorem success0 : checked 729 625 1 1354 pool0 rows0 = true :=
  join check0 (by decide +kernel) success1
theorem hasOne : 1 ∈ pool0 := member pool0 [1] (by decide +kernel) 1 (by simp)
theorem grows2 : closed pool0 1354 2 = true := by decide +kernel
theorem grows3 : closed pool0 1354 3 = true := by decide +kernel
theorem grows5 : closed pool0 1354 5 = true := by decide +kernel
theorem sorted : ordered pool0 = true := by decide +kernel
theorem lastFails : ¬ Fits 729 625 1 1354 :=
  impossible hasOne grows2 grows3 grows5 sorted success0
#check @lastFails
#print axioms lastFails
end Reject.TightRej
