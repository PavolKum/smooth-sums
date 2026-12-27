import GapRow4
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row6 : ∀ j, j < 25 → ∀ k, k < 17 → cell 6 j k = true := by decide +kernel
theorem row7 : ∀ j, j < 25 → ∀ k, k < 17 → cell 7 j k = true := by decide +kernel
end Plateau
