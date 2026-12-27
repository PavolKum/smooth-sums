import GapRow14
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row16 : ∀ j, j < 25 → ∀ k, k < 17 → cell 16 j k = true := by decide +kernel
theorem row17 : ∀ j, j < 25 → ∀ k, k < 17 → cell 17 j k = true := by decide +kernel
end Plateau
