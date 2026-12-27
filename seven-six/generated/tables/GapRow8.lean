import GapRow6
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row8 : ∀ j, j < 25 → ∀ k, k < 17 → cell 8 j k = true := by decide +kernel
theorem row9 : ∀ j, j < 25 → ∀ k, k < 17 → cell 9 j k = true := by decide +kernel
end Plateau
