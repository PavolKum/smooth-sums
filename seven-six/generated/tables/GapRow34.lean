import GapRow32
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row34 : ∀ j, j < 25 → ∀ k, k < 17 → cell 34 j k = true := by decide +kernel
theorem row35 : ∀ j, j < 25 → ∀ k, k < 17 → cell 35 j k = true := by decide +kernel
end Plateau
