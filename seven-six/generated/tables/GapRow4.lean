import GapRow2
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row4 : ∀ j, j < 25 → ∀ k, k < 17 → cell 4 j k = true := by decide +kernel
theorem row5 : ∀ j, j < 25 → ∀ k, k < 17 → cell 5 j k = true := by decide +kernel
end Plateau
