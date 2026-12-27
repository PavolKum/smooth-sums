import Zone120_386748051_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_386748051_2097152
theorem rectangle : Rect 120 386748051 2097152 0 120 := Zone120_386748051_2097152_0_120.covered
theorem covered : Span 46409766120 46661424360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_386748051_2097152
