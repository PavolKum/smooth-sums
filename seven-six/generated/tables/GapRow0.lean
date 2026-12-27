import GapDefs
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row0 : ∀ j, j < 25 → ∀ k, k < 17 → cell 0 j k = true := by decide +kernel
theorem row1 : ∀ j, j < 25 → ∀ k, k < 17 → cell 1 j k = true := by decide +kernel
end Plateau
