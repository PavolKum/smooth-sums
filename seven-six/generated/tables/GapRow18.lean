import GapRow16
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row18 : ∀ j, j < 25 → ∀ k, k < 17 → cell 18 j k = true := by decide +kernel
theorem row19 : ∀ j, j < 25 → ∀ k, k < 17 → cell 19 j k = true := by decide +kernel
end Plateau
