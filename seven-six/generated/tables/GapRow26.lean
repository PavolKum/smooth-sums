import GapRow24
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
namespace Plateau
theorem row26 : ∀ j, j < 25 → ∀ k, k < 17 → cell 26 j k = true := by decide +kernel
theorem row27 : ∀ j, j < 25 → ∀ k, k < 17 → cell 27 j k = true := by decide +kernel
end Plateau
