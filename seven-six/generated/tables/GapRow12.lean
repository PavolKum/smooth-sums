import GapRow10
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row12 : ∀ j, j < 25 → ∀ k, k < 17 → cell 12 j k = true := by decide +kernel
theorem row13 : ∀ j, j < 25 → ∀ k, k < 17 → cell 13 j k = true := by decide +kernel
end Plateau
