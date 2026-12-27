import GapRow8
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row10 : ∀ j, j < 25 → ∀ k, k < 17 → cell 10 j k = true := by decide +kernel
theorem row11 : ∀ j, j < 25 → ∀ k, k < 17 → cell 11 j k = true := by decide +kernel
end Plateau
