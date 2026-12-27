import S9D
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S9
theorem c1 : ClassU 6 ws 134217728 201326591 1 := by decide +kernel
theorem c3 : ClassU 6 ws 134217728 201326591 3 := by decide +kernel
theorem c5 : ClassU 6 ws 134217728 201326591 5 := by decide +kernel
theorem c7 : ClassU 6 ws 134217728 201326591 7 := by decide +kernel
theorem c9 : ClassU 6 ws 134217728 201326591 9 := by decide +kernel
theorem c11 : ClassU 6 ws 134217728 201326591 11 := by decide +kernel
theorem c13 : ClassU 6 ws 134217728 201326591 13 := by decide +kernel
theorem c15 : ClassU 6 ws 134217728 201326591 15 := by decide +kernel
theorem c17 : ClassU 6 ws 134217728 201326591 17 := by decide +kernel
theorem c19 : ClassU 6 ws 134217728 201326591 19 := by decide +kernel
theorem c21 : ClassU 6 ws 134217728 201326591 21 := by decide +kernel
theorem c23 : ClassU 6 ws 134217728 201326591 23 := by decide +kernel
theorem c25 : ClassU 6 ws 134217728 201326591 25 := by decide +kernel
theorem c27 : ClassU 6 ws 134217728 201326591 27 := by decide +kernel
theorem c29 : ClassU 6 ws 134217728 201326591 29 := by decide +kernel
theorem c31 : ClassU 6 ws 134217728 201326591 31 := by decide +kernel
theorem c33 : ClassU 6 ws 134217728 201326591 33 := by decide +kernel
theorem c35 : ClassU 6 ws 134217728 201326591 35 := by decide +kernel
theorem c37 : ClassU 6 ws 134217728 201326591 37 := by decide +kernel
theorem c39 : ClassU 6 ws 134217728 201326591 39 := by decide +kernel
theorem c41 : ClassU 6 ws 134217728 201326591 41 := by decide +kernel
theorem c43 : ClassU 6 ws 134217728 201326591 43 := by decide +kernel
theorem c45 : ClassU 6 ws 134217728 201326591 45 := by decide +kernel
theorem c47 : ClassU 6 ws 134217728 201326591 47 := by decide +kernel
theorem c49 : ClassU 6 ws 134217728 201326591 49 := by decide +kernel
theorem c51 : ClassU 6 ws 134217728 201326591 51 := by decide +kernel
theorem c53 : ClassU 6 ws 134217728 201326591 53 := by decide +kernel
theorem c55 : ClassU 6 ws 134217728 201326591 55 := by decide +kernel
theorem c57 : ClassU 6 ws 134217728 201326591 57 := by decide +kernel
theorem c59 : ClassU 6 ws 134217728 201326591 59 := by decide +kernel
theorem c61 : ClassU 6 ws 134217728 201326591 61 := by decide +kernel
theorem c63 : ClassU 6 ws 134217728 201326591 63 := by decide +kernel
theorem p0 (u0 : UptoU 6 ws 134217728 201326591 true 0) : UptoU 6 ws 134217728 201326591 true 64 := by
  have u1 : UptoU 6 ws 134217728 201326591 true 1 := skipU u0 (by decide)
  have u2 : UptoU 6 ws 134217728 201326591 true 2 := stepU u1 c1
  have u3 : UptoU 6 ws 134217728 201326591 true 3 := skipU u2 (by decide)
  have u4 : UptoU 6 ws 134217728 201326591 true 4 := stepU u3 c3
  have u5 : UptoU 6 ws 134217728 201326591 true 5 := skipU u4 (by decide)
  have u6 : UptoU 6 ws 134217728 201326591 true 6 := stepU u5 c5
  have u7 : UptoU 6 ws 134217728 201326591 true 7 := skipU u6 (by decide)
  have u8 : UptoU 6 ws 134217728 201326591 true 8 := stepU u7 c7
  have u9 : UptoU 6 ws 134217728 201326591 true 9 := skipU u8 (by decide)
  have u10 : UptoU 6 ws 134217728 201326591 true 10 := stepU u9 c9
  have u11 : UptoU 6 ws 134217728 201326591 true 11 := skipU u10 (by decide)
  have u12 : UptoU 6 ws 134217728 201326591 true 12 := stepU u11 c11
  have u13 : UptoU 6 ws 134217728 201326591 true 13 := skipU u12 (by decide)
  have u14 : UptoU 6 ws 134217728 201326591 true 14 := stepU u13 c13
  have u15 : UptoU 6 ws 134217728 201326591 true 15 := skipU u14 (by decide)
  have u16 : UptoU 6 ws 134217728 201326591 true 16 := stepU u15 c15
  have u17 : UptoU 6 ws 134217728 201326591 true 17 := skipU u16 (by decide)
  have u18 : UptoU 6 ws 134217728 201326591 true 18 := stepU u17 c17
  have u19 : UptoU 6 ws 134217728 201326591 true 19 := skipU u18 (by decide)
  have u20 : UptoU 6 ws 134217728 201326591 true 20 := stepU u19 c19
  have u21 : UptoU 6 ws 134217728 201326591 true 21 := skipU u20 (by decide)
  have u22 : UptoU 6 ws 134217728 201326591 true 22 := stepU u21 c21
  have u23 : UptoU 6 ws 134217728 201326591 true 23 := skipU u22 (by decide)
  have u24 : UptoU 6 ws 134217728 201326591 true 24 := stepU u23 c23
  have u25 : UptoU 6 ws 134217728 201326591 true 25 := skipU u24 (by decide)
  have u26 : UptoU 6 ws 134217728 201326591 true 26 := stepU u25 c25
  have u27 : UptoU 6 ws 134217728 201326591 true 27 := skipU u26 (by decide)
  have u28 : UptoU 6 ws 134217728 201326591 true 28 := stepU u27 c27
  have u29 : UptoU 6 ws 134217728 201326591 true 29 := skipU u28 (by decide)
  have u30 : UptoU 6 ws 134217728 201326591 true 30 := stepU u29 c29
  have u31 : UptoU 6 ws 134217728 201326591 true 31 := skipU u30 (by decide)
  have u32 : UptoU 6 ws 134217728 201326591 true 32 := stepU u31 c31
  have u33 : UptoU 6 ws 134217728 201326591 true 33 := skipU u32 (by decide)
  have u34 : UptoU 6 ws 134217728 201326591 true 34 := stepU u33 c33
  have u35 : UptoU 6 ws 134217728 201326591 true 35 := skipU u34 (by decide)
  have u36 : UptoU 6 ws 134217728 201326591 true 36 := stepU u35 c35
  have u37 : UptoU 6 ws 134217728 201326591 true 37 := skipU u36 (by decide)
  have u38 : UptoU 6 ws 134217728 201326591 true 38 := stepU u37 c37
  have u39 : UptoU 6 ws 134217728 201326591 true 39 := skipU u38 (by decide)
  have u40 : UptoU 6 ws 134217728 201326591 true 40 := stepU u39 c39
  have u41 : UptoU 6 ws 134217728 201326591 true 41 := skipU u40 (by decide)
  have u42 : UptoU 6 ws 134217728 201326591 true 42 := stepU u41 c41
  have u43 : UptoU 6 ws 134217728 201326591 true 43 := skipU u42 (by decide)
  have u44 : UptoU 6 ws 134217728 201326591 true 44 := stepU u43 c43
  have u45 : UptoU 6 ws 134217728 201326591 true 45 := skipU u44 (by decide)
  have u46 : UptoU 6 ws 134217728 201326591 true 46 := stepU u45 c45
  have u47 : UptoU 6 ws 134217728 201326591 true 47 := skipU u46 (by decide)
  have u48 : UptoU 6 ws 134217728 201326591 true 48 := stepU u47 c47
  have u49 : UptoU 6 ws 134217728 201326591 true 49 := skipU u48 (by decide)
  have u50 : UptoU 6 ws 134217728 201326591 true 50 := stepU u49 c49
  have u51 : UptoU 6 ws 134217728 201326591 true 51 := skipU u50 (by decide)
  have u52 : UptoU 6 ws 134217728 201326591 true 52 := stepU u51 c51
  have u53 : UptoU 6 ws 134217728 201326591 true 53 := skipU u52 (by decide)
  have u54 : UptoU 6 ws 134217728 201326591 true 54 := stepU u53 c53
  have u55 : UptoU 6 ws 134217728 201326591 true 55 := skipU u54 (by decide)
  have u56 : UptoU 6 ws 134217728 201326591 true 56 := stepU u55 c55
  have u57 : UptoU 6 ws 134217728 201326591 true 57 := skipU u56 (by decide)
  have u58 : UptoU 6 ws 134217728 201326591 true 58 := stepU u57 c57
  have u59 : UptoU 6 ws 134217728 201326591 true 59 := skipU u58 (by decide)
  have u60 : UptoU 6 ws 134217728 201326591 true 60 := stepU u59 c59
  have u61 : UptoU 6 ws 134217728 201326591 true 61 := skipU u60 (by decide)
  have u62 : UptoU 6 ws 134217728 201326591 true 62 := stepU u61 c61
  have u63 : UptoU 6 ws 134217728 201326591 true 63 := skipU u62 (by decide)
  have u64 : UptoU 6 ws 134217728 201326591 true 64 := stepU u63 c63
  exact u64
end S9
end Seg
