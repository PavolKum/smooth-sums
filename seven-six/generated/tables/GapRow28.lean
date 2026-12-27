import GapRow26
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row28 : ∀ j, j < 25 → ∀ k, k < 17 → cell 28 j k = true := by decide +kernel
theorem row29 : ∀ j, j < 25 → ∀ k, k < 17 → cell 29 j k = true := by decide +kernel
end Plateau
