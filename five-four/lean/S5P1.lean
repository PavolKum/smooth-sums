import S5D
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S5
theorem c127 : ClassU 7 ws 36573184 54857727 127 := by decide +kernel
theorem p1 (u126 : UptoU 7 ws 36573184 54857727 true 126) : UptoU 7 ws 36573184 54857727 true 128 := by
  have u127 : UptoU 7 ws 36573184 54857727 true 127 := skipU u126 (by decide)
  have u128 : UptoU 7 ws 36573184 54857727 true 128 := stepU u127 c127
  exact u128
end S5
end Seg
