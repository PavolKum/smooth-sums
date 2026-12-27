import GapRow28
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row30 : ∀ j, j < 25 → ∀ k, k < 17 → cell 30 j k = true := by decide +kernel
theorem row31 : ∀ j, j < 25 → ∀ k, k < 17 → cell 31 j k = true := by decide +kernel
end Plateau
