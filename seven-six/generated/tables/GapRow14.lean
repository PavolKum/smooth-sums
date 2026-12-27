import GapRow12
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row14 : ∀ j, j < 25 → ∀ k, k < 17 → cell 14 j k = true := by decide +kernel
theorem row15 : ∀ j, j < 25 → ∀ k, k < 17 → cell 15 j k = true := by decide +kernel
end Plateau
