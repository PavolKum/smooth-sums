import GapRow22
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row24 : ∀ j, j < 25 → ∀ k, k < 17 → cell 24 j k = true := by decide +kernel
theorem row25 : ∀ j, j < 25 → ∀ k, k < 17 → cell 25 j k = true := by decide +kernel
end Plateau
