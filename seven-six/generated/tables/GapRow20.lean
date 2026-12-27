import GapRow18
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row20 : ∀ j, j < 25 → ∀ k, k < 17 → cell 20 j k = true := by decide +kernel
theorem row21 : ∀ j, j < 25 → ∀ k, k < 17 → cell 21 j k = true := by decide +kernel
end Plateau
