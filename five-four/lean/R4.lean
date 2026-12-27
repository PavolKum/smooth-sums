import R4P0
import R4P1
import R4P2
import R4P3
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace R4
theorem band : Covers w 1394121523 2629419426 := split (by decide +kernel) (p384 (p256 (p128 (p0 upto0))))
#print axioms band
end R4
end Seg
