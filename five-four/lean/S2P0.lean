import S2D
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S2
theorem c1 : ClassU 5 ws 10838016 16257023 1 := by decide +kernel
theorem c3 : ClassU 5 ws 10838016 16257023 3 := by decide +kernel
theorem c5 : ClassU 5 ws 10838016 16257023 5 := by decide +kernel
theorem c7 : ClassU 5 ws 10838016 16257023 7 := by decide +kernel
theorem c9 : ClassU 5 ws 10838016 16257023 9 := by decide +kernel
theorem c11 : ClassU 5 ws 10838016 16257023 11 := by decide +kernel
theorem c13 : ClassU 5 ws 10838016 16257023 13 := by decide +kernel
theorem c15 : ClassU 5 ws 10838016 16257023 15 := by decide +kernel
theorem c17 : ClassU 5 ws 10838016 16257023 17 := by decide +kernel
theorem c19 : ClassU 5 ws 10838016 16257023 19 := by decide +kernel
theorem c21 : ClassU 5 ws 10838016 16257023 21 := by decide +kernel
theorem c23 : ClassU 5 ws 10838016 16257023 23 := by decide +kernel
theorem c25 : ClassU 5 ws 10838016 16257023 25 := by decide +kernel
theorem c27 : ClassU 5 ws 10838016 16257023 27 := by decide +kernel
theorem c29 : ClassU 5 ws 10838016 16257023 29 := by decide +kernel
theorem c31 : ClassU 5 ws 10838016 16257023 31 := by decide +kernel
theorem p0 (u0 : UptoU 5 ws 10838016 16257023 true 0) : UptoU 5 ws 10838016 16257023 true 32 := by
  have u1 : UptoU 5 ws 10838016 16257023 true 1 := skipU u0 (by decide)
  have u2 : UptoU 5 ws 10838016 16257023 true 2 := stepU u1 c1
  have u3 : UptoU 5 ws 10838016 16257023 true 3 := skipU u2 (by decide)
  have u4 : UptoU 5 ws 10838016 16257023 true 4 := stepU u3 c3
  have u5 : UptoU 5 ws 10838016 16257023 true 5 := skipU u4 (by decide)
  have u6 : UptoU 5 ws 10838016 16257023 true 6 := stepU u5 c5
  have u7 : UptoU 5 ws 10838016 16257023 true 7 := skipU u6 (by decide)
  have u8 : UptoU 5 ws 10838016 16257023 true 8 := stepU u7 c7
  have u9 : UptoU 5 ws 10838016 16257023 true 9 := skipU u8 (by decide)
  have u10 : UptoU 5 ws 10838016 16257023 true 10 := stepU u9 c9
  have u11 : UptoU 5 ws 10838016 16257023 true 11 := skipU u10 (by decide)
  have u12 : UptoU 5 ws 10838016 16257023 true 12 := stepU u11 c11
  have u13 : UptoU 5 ws 10838016 16257023 true 13 := skipU u12 (by decide)
  have u14 : UptoU 5 ws 10838016 16257023 true 14 := stepU u13 c13
  have u15 : UptoU 5 ws 10838016 16257023 true 15 := skipU u14 (by decide)
  have u16 : UptoU 5 ws 10838016 16257023 true 16 := stepU u15 c15
  have u17 : UptoU 5 ws 10838016 16257023 true 17 := skipU u16 (by decide)
  have u18 : UptoU 5 ws 10838016 16257023 true 18 := stepU u17 c17
  have u19 : UptoU 5 ws 10838016 16257023 true 19 := skipU u18 (by decide)
  have u20 : UptoU 5 ws 10838016 16257023 true 20 := stepU u19 c19
  have u21 : UptoU 5 ws 10838016 16257023 true 21 := skipU u20 (by decide)
  have u22 : UptoU 5 ws 10838016 16257023 true 22 := stepU u21 c21
  have u23 : UptoU 5 ws 10838016 16257023 true 23 := skipU u22 (by decide)
  have u24 : UptoU 5 ws 10838016 16257023 true 24 := stepU u23 c23
  have u25 : UptoU 5 ws 10838016 16257023 true 25 := skipU u24 (by decide)
  have u26 : UptoU 5 ws 10838016 16257023 true 26 := stepU u25 c25
  have u27 : UptoU 5 ws 10838016 16257023 true 27 := skipU u26 (by decide)
  have u28 : UptoU 5 ws 10838016 16257023 true 28 := stepU u27 c27
  have u29 : UptoU 5 ws 10838016 16257023 true 29 := skipU u28 (by decide)
  have u30 : UptoU 5 ws 10838016 16257023 true 30 := stepU u29 c29
  have u31 : UptoU 5 ws 10838016 16257023 true 31 := skipU u30 (by decide)
  have u32 : UptoU 5 ws 10838016 16257023 true 32 := stepU u31 c31
  exact u32
end S2
end Seg
