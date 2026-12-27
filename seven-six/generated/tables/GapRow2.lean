import GapRow0
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row2 : ∀ j, j < 25 → ∀ k, k < 17 → cell 2 j k = true := by decide +kernel
theorem row3 : ∀ j, j < 25 → ∀ k, k < 17 → cell 3 j k = true := by decide +kernel
end Plateau
