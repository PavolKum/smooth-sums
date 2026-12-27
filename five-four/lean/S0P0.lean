import S0D
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S0
theorem c0 : ClassU 4 ws 4820632 7225343 0 := by decide +kernel
theorem c1 : ClassU 4 ws 4820632 7225343 1 := by decide +kernel
theorem c2 : ClassU 4 ws 4820632 7225343 2 := by decide +kernel
theorem c3 : ClassU 4 ws 4820632 7225343 3 := by decide +kernel
theorem c4 : ClassU 4 ws 4820632 7225343 4 := by decide +kernel
theorem c5 : ClassU 4 ws 4820632 7225343 5 := by decide +kernel
theorem c6 : ClassU 4 ws 4820632 7225343 6 := by decide +kernel
theorem c7 : ClassU 4 ws 4820632 7225343 7 := by decide +kernel
theorem c8 : ClassU 4 ws 4820632 7225343 8 := by decide +kernel
theorem c9 : ClassU 4 ws 4820632 7225343 9 := by decide +kernel
theorem c10 : ClassU 4 ws 4820632 7225343 10 := by decide +kernel
theorem c11 : ClassU 4 ws 4820632 7225343 11 := by decide +kernel
theorem c12 : ClassU 4 ws 4820632 7225343 12 := by decide +kernel
theorem c13 : ClassU 4 ws 4820632 7225343 13 := by decide +kernel
theorem c14 : ClassU 4 ws 4820632 7225343 14 := by decide +kernel
theorem c15 : ClassU 4 ws 4820632 7225343 15 := by decide +kernel
theorem p0 (u0 : UptoU 4 ws 4820632 7225343 false 0) : UptoU 4 ws 4820632 7225343 false 16 := by
  have u1 : UptoU 4 ws 4820632 7225343 false 1 := stepU u0 c0
  have u2 : UptoU 4 ws 4820632 7225343 false 2 := stepU u1 c1
  have u3 : UptoU 4 ws 4820632 7225343 false 3 := stepU u2 c2
  have u4 : UptoU 4 ws 4820632 7225343 false 4 := stepU u3 c3
  have u5 : UptoU 4 ws 4820632 7225343 false 5 := stepU u4 c4
  have u6 : UptoU 4 ws 4820632 7225343 false 6 := stepU u5 c5
  have u7 : UptoU 4 ws 4820632 7225343 false 7 := stepU u6 c6
  have u8 : UptoU 4 ws 4820632 7225343 false 8 := stepU u7 c7
  have u9 : UptoU 4 ws 4820632 7225343 false 9 := stepU u8 c8
  have u10 : UptoU 4 ws 4820632 7225343 false 10 := stepU u9 c9
  have u11 : UptoU 4 ws 4820632 7225343 false 11 := stepU u10 c10
  have u12 : UptoU 4 ws 4820632 7225343 false 12 := stepU u11 c11
  have u13 : UptoU 4 ws 4820632 7225343 false 13 := stepU u12 c12
  have u14 : UptoU 4 ws 4820632 7225343 false 14 := stepU u13 c13
  have u15 : UptoU 4 ws 4820632 7225343 false 15 := stepU u14 c14
  have u16 : UptoU 4 ws 4820632 7225343 false 16 := stepU u15 c15
  exact u16
end S0
end Seg
