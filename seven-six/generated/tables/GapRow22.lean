import GapRow20
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row22 : ∀ j, j < 25 → ∀ k, k < 17 → cell 22 j k = true := by decide +kernel
theorem row23 : ∀ j, j < 25 → ∀ k, k < 17 → cell 23 j k = true := by decide +kernel
end Plateau
