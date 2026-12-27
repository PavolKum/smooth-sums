import S6D
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S6
theorem c111 : ClassU 7 ws 54857728 82284543 111 := by decide +kernel
theorem c113 : ClassU 7 ws 54857728 82284543 113 := by decide +kernel
theorem c115 : ClassU 7 ws 54857728 82284543 115 := by decide +kernel
theorem c117 : ClassU 7 ws 54857728 82284543 117 := by decide +kernel
theorem c119 : ClassU 7 ws 54857728 82284543 119 := by decide +kernel
theorem c121 : ClassU 7 ws 54857728 82284543 121 := by decide +kernel
theorem c123 : ClassU 7 ws 54857728 82284543 123 := by decide +kernel
theorem c125 : ClassU 7 ws 54857728 82284543 125 := by decide +kernel
theorem c127 : ClassU 7 ws 54857728 82284543 127 := by decide +kernel
theorem p1 (u110 : UptoU 7 ws 54857728 82284543 true 110) : UptoU 7 ws 54857728 82284543 true 128 := by
  have u111 : UptoU 7 ws 54857728 82284543 true 111 := skipU u110 (by decide)
  have u112 : UptoU 7 ws 54857728 82284543 true 112 := stepU u111 c111
  have u113 : UptoU 7 ws 54857728 82284543 true 113 := skipU u112 (by decide)
  have u114 : UptoU 7 ws 54857728 82284543 true 114 := stepU u113 c113
  have u115 : UptoU 7 ws 54857728 82284543 true 115 := skipU u114 (by decide)
  have u116 : UptoU 7 ws 54857728 82284543 true 116 := stepU u115 c115
  have u117 : UptoU 7 ws 54857728 82284543 true 117 := skipU u116 (by decide)
  have u118 : UptoU 7 ws 54857728 82284543 true 118 := stepU u117 c117
  have u119 : UptoU 7 ws 54857728 82284543 true 119 := skipU u118 (by decide)
  have u120 : UptoU 7 ws 54857728 82284543 true 120 := stepU u119 c119
  have u121 : UptoU 7 ws 54857728 82284543 true 121 := skipU u120 (by decide)
  have u122 : UptoU 7 ws 54857728 82284543 true 122 := stepU u121 c121
  have u123 : UptoU 7 ws 54857728 82284543 true 123 := skipU u122 (by decide)
  have u124 : UptoU 7 ws 54857728 82284543 true 124 := stepU u123 c123
  have u125 : UptoU 7 ws 54857728 82284543 true 125 := skipU u124 (by decide)
  have u126 : UptoU 7 ws 54857728 82284543 true 126 := stepU u125 c125
  have u127 : UptoU 7 ws 54857728 82284543 true 127 := skipU u126 (by decide)
  have u128 : UptoU 7 ws 54857728 82284543 true 128 := stepU u127 c127
  exact u128
end S6
end Seg
