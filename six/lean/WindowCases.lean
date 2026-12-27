import Windows

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

namespace Oct.Windows

def lo : Nat → Nat
  | 0 => 26542080000
  | 1 => 28665446400
  | 2 => 31250000000
  | 3 => 33554432000
  | 4 => 35831808000
  | 5 => 39062500000
  | 6 => 42467328000
  | 7 => 45562500000
  | 8 => 50000000000
  | _ => 0

def hi : Nat → Nat
  | 0 => 26843545600
  | 1 => 28665446400
  | 2 => 31250000000
  | 3 => 33726063462
  | 4 => 35831808000
  | 5 => 39338080422
  | 6 => 42714843750
  | 7 => 45916502400
  | 8 => 50000000000
  | _ => 0

def x : Nat → Nat
  | 0 => 654776039446
  | 1 => 712694070170
  | 2 => 779524978471
  | 3 => 819279546432
  | 4 => 891979906186
  | 5 => 952021706503
  | 6 => 1043374146663
  | 7 => 1142808804949
  | 8 => 1247776830073
  | _ => 0

def y : Nat → Nat
  | 0 => 718224419956
  | 1 => 780448761662
  | 2 => 853388614836
  | 3 => 898590022070
  | 4 => 976673270550
  | 5 => 1044351251959
  | 6 => 1144336504619
  | 7 => 1251338719713
  | 8 => 1365958648255
  | _ => 0

def group0 : List (Nat × List Nat) := [
  (26843545600, [26843545600, 26873856000, 26904200625, 27000000000, 27179089920, 27209779200, 27337500000, 27518828544, 27549901440, 27648000000, 27679218750, 27894275208, 27993600000, 28125000000, 28311552000, 28343520000, 28476562500, 28665446400, 28697814000, 28800000000, 28991029248, 29023764480, 29056536675, 29160000000, 29296875000, 29386561536, 29491200000, 29524500000, 29859840000, 29893556250, 30000000000, 30198988800, 30233088000, 30375000000, 30517578125, 30576476160, 30611001600, 30720000000, 30754687500, 30958682112, 30993639120, 31104000000, 31250000000, 31381059609, 31457280000, 31492800000, 31640625000]),
  (26542080000, [26542080000, 26572050000, 26843545600, 26873856000, 26904200625, 27000000000, 27179089920, 27209779200, 27337500000, 27518828544, 27549901440, 27648000000, 27679218750, 27894275208, 27993600000, 28125000000, 28311552000, 28343520000, 28476562500, 28665446400, 28697814000, 28800000000, 28991029248, 29023764480, 29056536675, 29160000000, 29296875000, 29386561536, 29491200000, 29524500000, 29859840000, 29893556250, 30000000000, 30198988800, 30233088000, 30375000000, 30517578125, 30576476160, 30611001600, 30720000000, 30754687500, 30958682112, 30993639120, 31104000000, 31250000000])]

def group1 : List (Nat × List Nat) := [
  (28665446400, [28665446400, 28697814000, 28800000000, 28991029248, 29023764480, 29056536675, 29160000000, 29296875000, 29386561536, 29491200000, 29524500000, 29859840000, 29893556250, 30000000000, 30198988800, 30233088000, 30375000000, 30517578125, 30576476160, 30611001600, 30720000000, 30754687500, 30958682112, 30993639120, 31104000000, 31250000000, 31381059609, 31457280000, 31492800000, 31640625000, 31850496000, 31886460000, 32000000000, 32212254720, 32248627200, 32285040750, 32400000000, 32614907904, 32651735040, 32768000000, 32805000000, 32958984375, 33059881728, 33177600000, 33215062500, 33554432000, 33592320000, 33750000000])]

def group2 : List (Nat × List Nat) := [
  (31250000000, [31250000000, 31381059609, 31457280000, 31492800000, 31640625000, 31850496000, 31886460000, 32000000000, 32212254720, 32248627200, 32285040750, 32400000000, 32614907904, 32651735040, 32768000000, 32805000000, 32958984375, 33059881728, 33177600000, 33215062500, 33554432000, 33592320000, 33750000000, 33973862400, 34012224000, 34171875000, 34359738368, 34398535680, 34437376800, 34560000000, 34828517376, 34867844010, 34992000000, 35156250000, 35389440000, 35429400000, 35595703125, 35831808000, 35872267500, 36000000000, 36238786560, 36279705600, 36450000000, 36621093750, 36691771392, 36733201920, 36864000000, 36905625000])]

def group3 : List (Nat × List Nat) := [
  (33554432000, [33554432000, 33592320000, 33750000000, 33973862400, 34012224000, 34171875000, 34359738368, 34398535680, 34437376800, 34560000000, 34828517376, 34867844010, 34992000000, 35156250000, 35389440000, 35429400000, 35595703125, 35831808000, 35872267500, 36000000000, 36238786560, 36279705600, 36450000000, 36621093750, 36691771392, 36733201920, 36864000000, 36905625000, 37192366944, 37324800000, 37500000000, 37748736000, 37791360000, 37968750000, 38220595200, 38263752000, 38400000000, 38443359375, 38654705664, 38698352640, 38742048900, 38880000000, 39062500000, 39182082048, 39321600000, 39366000000, 39550781250]),
  (33726063462, [33750000000, 33973862400, 34012224000, 34171875000, 34359738368, 34398535680, 34437376800, 34560000000, 34828517376, 34867844010, 34992000000, 35156250000, 35389440000, 35429400000, 35595703125, 35831808000, 35872267500, 36000000000, 36238786560, 36279705600, 36450000000, 36621093750, 36691771392, 36733201920, 36864000000, 36905625000, 37192366944, 37324800000, 37500000000, 37748736000, 37791360000, 37968750000, 38220595200, 38263752000, 38400000000, 38443359375, 38654705664, 38698352640, 38742048900, 38880000000, 39062500000, 39182082048, 39321600000, 39366000000, 39550781250, 39813120000, 39858075000])]

def group4 : List (Nat × List Nat) := [
  (35831808000, [35831808000, 35872267500, 36000000000, 36238786560, 36279705600, 36450000000, 36621093750, 36691771392, 36733201920, 36864000000, 36905625000, 37192366944, 37324800000, 37500000000, 37748736000, 37791360000, 37968750000, 38220595200, 38263752000, 38400000000, 38443359375, 38654705664, 38698352640, 38742048900, 38880000000, 39062500000, 39182082048, 39321600000, 39366000000, 39550781250, 39813120000, 39858075000, 40000000000, 40265318400, 40310784000, 40500000000, 40768634880, 40814668800, 40960000000, 41006250000, 41278242816, 41324852160, 41472000000, 41518828125, 41841412812, 41943040000, 41990400000, 42187500000])]

def group5 : List (Nat × List Nat) := [
  (39062500000, [39062500000, 39182082048, 39321600000, 39366000000, 39550781250, 39813120000, 39858075000, 40000000000, 40265318400, 40310784000, 40500000000, 40768634880, 40814668800, 40960000000, 41006250000, 41278242816, 41324852160, 41472000000, 41518828125, 41841412812, 41943040000, 41990400000, 42187500000, 42467328000, 42515280000, 42714843750, 42949672960, 42998169600, 43046721000, 43200000000, 43486543872, 43535646720, 43740000000, 43945312500, 44079842304, 44236800000, 44286750000, 44789760000, 44840334375, 45000000000, 45298483200, 45349632000, 45562500000, 45864714240, 45916502400, 46080000000, 46132031250]),
  (39293711912, [39321600000, 39366000000, 39550781250, 39813120000, 39858075000, 40000000000, 40265318400, 40310784000, 40500000000, 40768634880, 40814668800, 40960000000, 41006250000, 41278242816, 41324852160, 41472000000, 41518828125, 41841412812, 41943040000, 41990400000, 42187500000, 42467328000, 42515280000, 42714843750, 42949672960, 42998169600, 43046721000, 43200000000, 43486543872, 43535646720, 43740000000, 43945312500, 44079842304, 44236800000, 44286750000, 44789760000, 44840334375, 45000000000, 45298483200, 45349632000, 45562500000, 45864714240, 45916502400, 46080000000, 46132031250, 46438023168]),
  (39338080422, [39366000000, 39550781250, 39813120000, 39858075000, 40000000000, 40265318400, 40310784000, 40500000000, 40768634880, 40814668800, 40960000000, 41006250000, 41278242816, 41324852160, 41472000000, 41518828125, 41841412812, 41943040000, 41990400000, 42187500000, 42467328000, 42515280000, 42714843750, 42949672960, 42998169600, 43046721000, 43200000000, 43486543872, 43535646720, 43740000000, 43945312500, 44079842304, 44236800000, 44286750000, 44789760000, 44840334375, 45000000000, 45298483200, 45349632000, 45562500000, 45864714240, 45916502400, 46080000000, 46132031250, 46438023168, 46490458680])]

def group6 : List (Nat × List Nat) := [
  (42714843750, [42714843750, 42949672960, 42998169600, 43046721000, 43200000000, 43486543872, 43535646720, 43740000000, 43945312500, 44079842304, 44236800000, 44286750000, 44789760000, 44840334375, 45000000000, 45298483200, 45349632000, 45562500000, 45864714240, 45916502400, 46080000000, 46132031250, 46438023168, 46490458680, 46656000000, 46875000000, 47185920000, 47239200000, 47460937500, 47775744000, 47829690000, 48000000000, 48318382080, 48372940800, 48427561125, 48600000000, 48828125000, 48922361856, 48977602560, 49152000000, 49207500000, 49589822592, 49766400000, 49822593750, 50000000000, 50331648000, 50388480000]),
  (42467328000, [42467328000, 42515280000, 42714843750, 42949672960, 42998169600, 43046721000, 43200000000, 43486543872, 43535646720, 43740000000, 43945312500, 44079842304, 44236800000, 44286750000, 44789760000, 44840334375, 45000000000, 45298483200, 45349632000, 45562500000, 45864714240, 45916502400, 46080000000, 46132031250, 46438023168, 46490458680, 46656000000, 46875000000, 47185920000, 47239200000, 47460937500, 47775744000, 47829690000, 48000000000, 48318382080, 48372940800, 48427561125, 48600000000, 48828125000, 48922361856, 48977602560, 49152000000, 49207500000, 49589822592, 49766400000, 49822593750, 50000000000])]

def group7 : List (Nat × List Nat) := [
  (45916502400, [45916502400, 46080000000, 46132031250, 46438023168, 46490458680, 46656000000, 46875000000, 47185920000, 47239200000, 47460937500, 47775744000, 47829690000, 48000000000, 48318382080, 48372940800, 48427561125, 48600000000, 48828125000, 48922361856, 48977602560, 49152000000, 49207500000, 49589822592, 49766400000, 49822593750, 50000000000, 50331648000, 50388480000, 50625000000, 50960793600, 51018336000, 51200000000, 51257812500, 51539607552, 51597803520, 51656065200, 51840000000, 52242776064, 52301766015, 52428800000, 52488000000, 52734375000, 53084160000, 53144100000, 53687091200, 53747712000, 53808401250, 54000000000]),
  (45562500000, [45562500000, 45864714240, 45916502400, 46080000000, 46132031250, 46438023168, 46490458680, 46656000000, 46875000000, 47185920000, 47239200000, 47460937500, 47775744000, 47829690000, 48000000000, 48318382080, 48372940800, 48427561125, 48600000000, 48828125000, 48922361856, 48977602560, 49152000000, 49207500000, 49589822592, 49766400000, 49822593750, 50000000000, 50331648000, 50388480000, 50625000000, 50960793600, 51018336000, 51200000000, 51257812500, 51539607552, 51597803520, 51656065200, 51840000000, 52242776064, 52301766015, 52428800000, 52488000000, 52734375000, 53084160000, 53144100000, 53687091200, 53747712000, 53808401250])]

def group8 : List (Nat × List Nat) := [
  (50000000000, [50000000000, 50331648000, 50388480000, 50625000000, 50960793600, 51018336000, 51200000000, 51257812500, 51539607552, 51597803520, 51656065200, 51840000000, 52242776064, 52301766015, 52428800000, 52488000000, 52734375000, 53084160000, 53144100000, 53687091200, 53747712000, 53808401250, 54000000000, 54358179840, 54419558400, 54675000000, 54931640625, 55037657088, 55099802880, 55296000000, 55358437500, 55788550416, 55987200000, 56250000000, 56623104000, 56687040000, 56953125000, 57330892800, 57395628000, 57600000000, 57982058496, 58047528960, 58113073350, 58320000000, 58593750000, 58773123072, 58982400000, 59049000000])]

def groups : Nat → List (Nat × List Nat)
  | 0 => group0
  | 1 => group1
  | 2 => group2
  | 3 => group3
  | 4 => group4
  | 5 => group5
  | 6 => group6
  | 7 => group7
  | 8 => group8
  | _ => []

def initialOdd : Nat := 54931640625

theorem supplyTwo (B D : Nat) (_hd : 0 < D) (lo : 53687091200*D ≤ B) (hi : B ≤ 3*53687091200*D) : TwoB 729 625 B D := by
  by_cases h192 : B ≤ 54931640625*D
  · exact ⟨54931640625, 59326171875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h193 : B ≤ 59326171875*D
  · exact ⟨59326171875, 64072265625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h194 : B ≤ 64072265625*D
  · exact ⟨64072265625, 69198046875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h195 : B ≤ 69198046875*D
  · exact ⟨69198046875, 74733890625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h196 : B ≤ 74733890625*D
  · exact ⟨74733890625, 80712601875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h197 : B ≤ 80712601875*D
  · exact ⟨80712601875, 87169610025, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, 91552734375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, 94143178827, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, 98876953125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, 106787109375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, 115330078125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, 124556484375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, 134521003125, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, 145282683375, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, 152587890625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, 156905298045, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, 164794921875, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, 177978515625, by decide, marked (k:=80) (by decide +kernel), by decide, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega

theorem available0 (B D : Nat) (_hd : 0 < D) (lo : 57330892800*D ≤ B) (hi : B ≤ 3*57330892800*D) : OneB 345047040000 315319910400 B D := by
  by_cases h193 : B ≤ 59326171875*D
  · exact ⟨59326171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h194 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h195 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h196 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h197 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact0 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 26542080000) (2^k * 28665446400) c := by
  apply across (T:=57330892800) (by decide) (by decide) available0
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 28665446400 h)

theorem available1 (B D : Nat) (_hd : 0 < D) (lo : 62500000000*D ≤ B) (hi : B ≤ 3*62500000000*D) : OneB 372650803200 343750000000 B D := by
  by_cases h194 : B ≤ 64072265625*D
  · exact ⟨64072265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h195 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h196 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h197 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact1 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 28665446400) (2^k * 31250000000) c := by
  apply across (T:=62500000000) (by decide) (by decide) available1
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 31250000000 h)

theorem available2 (B D : Nat) (_hd : 0 < D) (lo : 67452126924*D ≤ B) (hi : B ≤ 3*67452126924*D) : OneB 406250000000 370986698082 B D := by
  by_cases h195 : B ≤ 69198046875*D
  · exact ⟨69198046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h196 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h197 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h212 : B ≤ 207594140625*D
  · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact2 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 31250000000) (2^k * 33726063462) c := by
  apply across (T:=67452126924) (by decide) (by decide) available2
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 33726063462 h)

theorem available3 (B D : Nat) (_hd : 0 < D) (lo : 71663616000*D ≤ B) (hi : B ≤ 3*71663616000*D) : OneB 436207616000 394149888000 B D := by
  by_cases h196 : B ≤ 74733890625*D
  · exact ⟨74733890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h197 : B ≤ 80712601875*D
  · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h212 : B ≤ 207594140625*D
  · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h213 : B ≤ 224201671875*D
  · exact ⟨224201671875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact3 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 33554432000) (2^k * 35831808000) c := by
  apply across (T:=71663616000) (by decide) (by decide) available3
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 35831808000 h)

theorem available4 (B D : Nat) (_hd : 0 < D) (lo : 2639933889061060608*D ≤ B) (hi : B ≤ 3*2639933889061060608*D) : OneB 465813504000 432718884642 B D := by
  by_cases h541 : B ≤ 2682209014892578125*D
  · exact ⟨2682209014892578125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h542 : B ≤ 2758100942197265625*D
  · exact ⟨2758100942197265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h543 : B ≤ 2896785736083984375*D
  · exact ⟨2896785736083984375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h544 : B ≤ 2978749017573046875*D
  · exact ⟨2978749017573046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h545 : B ≤ 3128528594970703125*D
  · exact ⟨3128528594970703125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h546 : B ≤ 3217048938978890625*D
  · exact ⟨3217048938978890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h547 : B ≤ 3378810882568359375*D
  · exact ⟨3378810882568359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h548 : B ≤ 3474412854097201875*D
  · exact ⟨3474412854097201875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h549 : B ≤ 3649115753173828125*D
  · exact ⟨3649115753173828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h550 : B ≤ 3752365882424978025*D
  · exact ⟨3752365882424978025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h551 : B ≤ 3941045013427734375*D
  · exact ⟨3941045013427734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h552 : B ≤ 4052555153018976267*D
  · exact ⟨4052555153018976267, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h553 : B ≤ 4256328614501953125*D
  · exact ⟨4256328614501953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h554 : B ≤ 4470348358154296875*D
  · exact ⟨4470348358154296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h555 : B ≤ 4596834903662109375*D
  · exact ⟨4596834903662109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h556 : B ≤ 4827976226806640625*D
  · exact ⟨4827976226806640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h557 : B ≤ 4964581695955078125*D
  · exact ⟨4964581695955078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h558 : B ≤ 5214214324951171875*D
  · exact ⟨5214214324951171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h559 : B ≤ 5361748231631484375*D
  · exact ⟨5361748231631484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h560 : B ≤ 5631351470947265625*D
  · exact ⟨5631351470947265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h561 : B ≤ 5790688090162003125*D
  · exact ⟨5790688090162003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h562 : B ≤ 6081859588623046875*D
  · exact ⟨6081859588623046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h563 : B ≤ 6253943137374963375*D
  · exact ⟨6253943137374963375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h564 : B ≤ 6568408355712890625*D
  · exact ⟨6568408355712890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h565 : B ≤ 6754258588364960445*D
  · exact ⟨6754258588364960445, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h566 : B ≤ 7093881024169921875*D
  · exact ⟨7093881024169921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h567 : B ≤ 7450580596923828125*D
  · exact ⟨7450580596923828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h568 : B ≤ 7661391506103515625*D
  · exact ⟨7661391506103515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h569 : B ≤ 8046627044677734375*D
  · exact ⟨8046627044677734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact4 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 35831808000) (2^k * 39338080422) c := by
  by_cases early : k < 26
  · have h : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 ∨ k = 18 ∨ k = 19 ∨ k = 20 ∨ k = 21 ∨ k = 22 ∨ k = 23 ∨ k = 24 ∨ k = 25 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨80712601875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨320361328125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨672605015625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1307544150375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨2541865828329, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨5189853515625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨10089075234375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨20599365234375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨43248779296875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨84075626953125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨163443018796875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨333709716796875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨648731689453125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1362025156640625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨2647776904509375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨5406097412109375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨10509453369140625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨21457672119140625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨41713714599609375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨83385908498332845, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨170253144580078125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨330972113063671875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨675762176513671875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1350851717672992089, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
  apply across (T:=2639933889061060608) (by decide) (by decide) available4
  have h : 2^26 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 39338080422 h)

theorem available5 (B D : Nat) (_hd : 0 < D) (lo : 85429687500*D ≤ B) (hi : B ≤ 3*85429687500*D) : OneB 507812500000 469863281250 B D := by
  by_cases h198 : B ≤ 87169610025*D
  · exact ⟨87169610025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h199 : B ≤ 91552734375*D
  · exact ⟨91552734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h212 : B ≤ 207594140625*D
  · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h213 : B ≤ 224201671875*D
  · exact ⟨224201671875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h214 : B ≤ 242137805625*D
  · exact ⟨242137805625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h215 : B ≤ 261508830075*D
  · exact ⟨261508830075, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact5 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 39062500000) (2^k * 42714843750) c := by
  apply across (T:=85429687500) (by decide) (by decide) available5
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 42714843750 h)

theorem available6 (B D : Nat) (_hd : 0 < D) (lo : 91833004800*D ≤ B) (hi : B ≤ 3*91833004800*D) : OneB 552075264000 505081526400 B D := by
  by_cases h200 : B ≤ 94143178827*D
  · exact ⟨94143178827, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h201 : B ≤ 98876953125*D
  · exact ⟨98876953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h202 : B ≤ 106787109375*D
  · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h212 : B ≤ 207594140625*D
  · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h213 : B ≤ 224201671875*D
  · exact ⟨224201671875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h214 : B ≤ 242137805625*D
  · exact ⟨242137805625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h215 : B ≤ 261508830075*D
  · exact ⟨261508830075, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h216 : B ≤ 274658203125*D
  · exact ⟨274658203125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h217 : B ≤ 282429536481*D
  · exact ⟨282429536481, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact6 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 42467328000) (2^k * 45916502400) c := by
  apply across (T:=91833004800) (by decide) (by decide) available6
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 45916502400 h)

theorem available7 (B D : Nat) (_hd : 0 < D) (lo : 3355443200000000000*D ≤ B) (hi : B ≤ 3*3355443200000000000*D) : OneB 592312500000 550000000000 B D := by
  by_cases h547 : B ≤ 3378810882568359375*D
  · exact ⟨3378810882568359375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h548 : B ≤ 3474412854097201875*D
  · exact ⟨3474412854097201875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h549 : B ≤ 3649115753173828125*D
  · exact ⟨3649115753173828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h550 : B ≤ 3752365882424978025*D
  · exact ⟨3752365882424978025, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h551 : B ≤ 3941045013427734375*D
  · exact ⟨3941045013427734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h552 : B ≤ 4052555153018976267*D
  · exact ⟨4052555153018976267, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h553 : B ≤ 4256328614501953125*D
  · exact ⟨4256328614501953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h554 : B ≤ 4470348358154296875*D
  · exact ⟨4470348358154296875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h555 : B ≤ 4596834903662109375*D
  · exact ⟨4596834903662109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h556 : B ≤ 4827976226806640625*D
  · exact ⟨4827976226806640625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h557 : B ≤ 4964581695955078125*D
  · exact ⟨4964581695955078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h558 : B ≤ 5214214324951171875*D
  · exact ⟨5214214324951171875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h559 : B ≤ 5361748231631484375*D
  · exact ⟨5361748231631484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h560 : B ≤ 5631351470947265625*D
  · exact ⟨5631351470947265625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h561 : B ≤ 5790688090162003125*D
  · exact ⟨5790688090162003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h562 : B ≤ 6081859588623046875*D
  · exact ⟨6081859588623046875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h563 : B ≤ 6253943137374963375*D
  · exact ⟨6253943137374963375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h564 : B ≤ 6568408355712890625*D
  · exact ⟨6568408355712890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h565 : B ≤ 6754258588364960445*D
  · exact ⟨6754258588364960445, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h566 : B ≤ 7093881024169921875*D
  · exact ⟨7093881024169921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h567 : B ≤ 7450580596923828125*D
  · exact ⟨7450580596923828125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h568 : B ≤ 7661391506103515625*D
  · exact ⟨7661391506103515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h569 : B ≤ 8046627044677734375*D
  · exact ⟨8046627044677734375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h570 : B ≤ 8274302826591796875*D
  · exact ⟨8274302826591796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h571 : B ≤ 8690357208251953125*D
  · exact ⟨8690357208251953125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h572 : B ≤ 8936247052719140625*D
  · exact ⟨8936247052719140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h573 : B ≤ 9385585784912109375*D
  · exact ⟨9385585784912109375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h574 : B ≤ 9651146816936671875*D
  · exact ⟨9651146816936671875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h575 : B ≤ 10136432647705078125*D
  · exact ⟨10136432647705078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact7 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 45562500000) (2^k * 50000000000) c := by
  by_cases early : k < 26
  · have h : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 ∨ k = 18 ∨ k = 19 ∨ k = 20 ∨ k = 21 ∨ k = 22 ∨ k = 23 ∨ k = 24 ∨ k = 25 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨106787109375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨403563009375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨823974609375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1601806640625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨3363025078125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨6537720751875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨13348388671875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨25949267578125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨54481006265625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨102996826171875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨205891132094649, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨420378134765625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨858306884765625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1668548583984375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨3503151123046875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨6810125783203125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨13238884522546875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨27030487060546875, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨52547266845703125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨107288360595703125, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨214469929265259375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨437893890380859375, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨851265722900390625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
    · exact ⟨1738071441650390625, marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩
  apply across (T:=3355443200000000000) (by decide) (by decide) available7
  have h : 2^26 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 50000000000 h)

theorem available8 (B D : Nat) (_hd : 0 < D) (lo : 107374182400*D ≤ B) (hi : B ≤ 3*107374182400*D) : OneB 650000000000 590558003200 B D := by
  by_cases h203 : B ≤ 115330078125*D
  · exact ⟨115330078125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h204 : B ≤ 124556484375*D
  · exact ⟨124556484375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h205 : B ≤ 134521003125*D
  · exact ⟨134521003125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h206 : B ≤ 145282683375*D
  · exact ⟨145282683375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h207 : B ≤ 152587890625*D
  · exact ⟨152587890625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h208 : B ≤ 156905298045*D
  · exact ⟨156905298045, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h209 : B ≤ 164794921875*D
  · exact ⟨164794921875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h210 : B ≤ 177978515625*D
  · exact ⟨177978515625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h211 : B ≤ 192216796875*D
  · exact ⟨192216796875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h212 : B ≤ 207594140625*D
  · exact ⟨207594140625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h213 : B ≤ 224201671875*D
  · exact ⟨224201671875, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h214 : B ≤ 242137805625*D
  · exact ⟨242137805625, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h215 : B ≤ 261508830075*D
  · exact ⟨261508830075, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h216 : B ≤ 274658203125*D
  · exact ⟨274658203125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h217 : B ≤ 282429536481*D
  · exact ⟨282429536481, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h218 : B ≤ 296630859375*D
  · exact ⟨296630859375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h219 : B ≤ 320361328125*D
  · exact ⟨320361328125, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  by_cases h220 : B ≤ 345990234375*D
  · exact ⟨345990234375, marked (k:=80) (by decide +kernel), by decide, by omega, by omega⟩
  omega
theorem contact8 (k : Nat) (hk : 1 ≤ k) : ∃ c, Common (2^k * 50000000000) (2^k * 53687091200) c := by
  apply across (T:=107374182400) (by decide) (by decide) available8
  have h : 2^1 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (by decide) (Nat.mul_le_mul_right 53687091200 h)

end Oct.Windows

