import GapRow34
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row36 : ∀ j, j < 25 → ∀ k, k < 17 → cell 36 j k = true := by decide +kernel
theorem row37 : ∀ j, j < 25 → ∀ k, k < 17 → cell 37 j k = true := by decide +kernel
end Plateau
