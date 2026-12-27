import StrictSupply
set_option autoImplicit false
set_option maxRecDepth 8192

namespace Oct.StrictCases
open Oct
def w : Nat → Nat
  | 0 => 6973568802
  | 1 => 7644119040
  | 2 => 8153726976
  | 3 => 8589934592
  | 4 => 9216000000
  | 5 => 10192158720
  | 6 => 10737418240
  | 7 => 11796480000
  | 8 => 13060694016
  | _ => 0

def x : Nat → Nat
  | 0 => 163543946657
  | 1 => 178043026635
  | 2 => 195867189143
  | 3 => 206446194073
  | 4 => 226239061277
  | 5 => 244020294722
  | 6 => 263469501753
  | 7 => 288027920643
  | 8 => 313980038405
  | _ => 0

def y : Nat → Nat
  | 0 => 180280511782
  | 1 => 196388912332
  | 2 => 215436133886
  | 3 => 227062037095
  | 4 => 248357461278
  | 5 => 268481475651
  | 6 => 289239305530
  | 7 => 316339472644
  | 8 => 345325704045
  | _ => 0

def T2 : Nat := 13947137604
theorem two (B D : Nat) (_hd : 0 < D) (lo : 13947137604*D ≤ B) (hi : B ≤ 3*13947137604*D) : TwoB 11999999 10000000 B D := by
  by_cases h0 : B ≤ 14946778125*D
  · exact ⟨14946778125, 16142520375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 16142520375*D
  · exact ⟨16142520375, 17433922005, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 17433922005*D
  · exact ⟨17433922005, 18310546875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 18310546875*D
  · exact ⟨18310546875, 19775390625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 19775390625*D
  · exact ⟨19775390625, 21357421875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 21357421875*D
  · exact ⟨21357421875, 23066015625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 23066015625*D
  · exact ⟨23066015625, 24911296875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 24911296875*D
  · exact ⟨24911296875, 26904200625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 26904200625*D
  · exact ⟨26904200625, 29056536675, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 29056536675*D
  · exact ⟨29056536675, 30517578125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 30517578125*D
  · exact ⟨30517578125, 31381059609, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 31381059609*D
  · exact ⟨31381059609, 32958984375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 32958984375*D
  · exact ⟨32958984375, 35595703125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 35595703125*D
  · exact ⟨35595703125, 38443359375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 38443359375*D
  · exact ⟨38443359375, 41518828125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 41518828125*D
  · exact ⟨41518828125, 44840334375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 44840334375*D
  · exact ⟨44840334375, 48427561125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one0 (B D : Nat) (_hd : 0 < D) (lo : 15288238080*D ≤ B) (hi : B ≤ 3*15288238080*D) : OneB (11999999*6973568802) (10000000*7644119040) B D := by
  by_cases h0 : B ≤ 16142520375*D
  · exact ⟨16142520375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 17433922005*D
  · exact ⟨17433922005, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 18310546875*D
  · exact ⟨18310546875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 19775390625*D
  · exact ⟨19775390625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 21357421875*D
  · exact ⟨21357421875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one1 (B D : Nat) (_hd : 0 < D) (lo : 16307453952*D ≤ B) (hi : B ≤ 3*16307453952*D) : OneB (11999999*7644119040) (10000000*8153726976) B D := by
  by_cases h0 : B ≤ 17433922005*D
  · exact ⟨17433922005, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 18310546875*D
  · exact ⟨18310546875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 19775390625*D
  · exact ⟨19775390625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 21357421875*D
  · exact ⟨21357421875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one2 (B D : Nat) (_hd : 0 < D) (lo : 17179869184*D ≤ B) (hi : B ≤ 3*17179869184*D) : OneB (11999999*8153726976) (10000000*8589934592) B D := by
  by_cases h0 : B ≤ 17433922005*D
  · exact ⟨17433922005, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 18310546875*D
  · exact ⟨18310546875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 19775390625*D
  · exact ⟨19775390625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 21357421875*D
  · exact ⟨21357421875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one3 (B D : Nat) (_hd : 0 < D) (lo : 18432000000*D ≤ B) (hi : B ≤ 3*18432000000*D) : OneB (11999999*8589934592) (10000000*9216000000) B D := by
  by_cases h0 : B ≤ 19775390625*D
  · exact ⟨19775390625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 21357421875*D
  · exact ⟨21357421875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one4 (B D : Nat) (_hd : 0 < D) (lo : 20384317440*D ≤ B) (hi : B ≤ 3*20384317440*D) : OneB (11999999*9216000000) (10000000*10192158720) B D := by
  by_cases h0 : B ≤ 21357421875*D
  · exact ⟨21357421875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one5 (B D : Nat) (_hd : 0 < D) (lo : 21474836480*D ≤ B) (hi : B ≤ 3*21474836480*D) : OneB (11999999*10192158720) (10000000*10737418240) B D := by
  by_cases h0 : B ≤ 23066015625*D
  · exact ⟨23066015625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one6 (B D : Nat) (_hd : 0 < D) (lo : 23592960000*D ≤ B) (hi : B ≤ 3*23592960000*D) : OneB (11999999*10737418240) (10000000*11796480000) B D := by
  by_cases h0 : B ≤ 24911296875*D
  · exact ⟨24911296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one7 (B D : Nat) (_hd : 0 < D) (lo : 26121388032*D ≤ B) (hi : B ≤ 3*26121388032*D) : OneB (11999999*11796480000) (10000000*13060694016) B D := by
  by_cases h0 : B ≤ 26904200625*D
  · exact ⟨26904200625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem one8 (B D : Nat) (_hd : 0 < D) (lo : 27894275208*D ≤ B) (hi : B ≤ 3*27894275208*D) : OneB (11999999*13060694016) (10000000*13947137604) B D := by
  by_cases h0 : B ≤ 29056536675*D
  · exact ⟨29056536675, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h1 : B ≤ 30517578125*D
  · exact ⟨30517578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h2 : B ≤ 31381059609*D
  · exact ⟨31381059609, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h3 : B ≤ 32958984375*D
  · exact ⟨32958984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h4 : B ≤ 35595703125*D
  · exact ⟨35595703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h5 : B ≤ 38443359375*D
  · exact ⟨38443359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h6 : B ≤ 41518828125*D
  · exact ⟨41518828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h7 : B ≤ 44840334375*D
  · exact ⟨44840334375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h8 : B ≤ 48427561125*D
  · exact ⟨48427561125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h9 : B ≤ 52301766015*D
  · exact ⟨52301766015, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h10 : B ≤ 54931640625*D
  · exact ⟨54931640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h11 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h12 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h13 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h14 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h15 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h16 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
def cw : Nat := 14946778125
end Oct.StrictCases
