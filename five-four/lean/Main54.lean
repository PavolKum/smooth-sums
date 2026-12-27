import Statement54
import Chain54
import Last54
import Lower54
import Low54

set_option autoImplicit false
/-! Below the cutoff, membership is unconditional. Full54 supplies the two finite hypotheses
for the classification. Count54 proves the count and Final54 combines the results. -/
namespace E54
open Close
open E54.Lower54 (E)

/-- Below the cutoff the classification is unconditional. -/
theorem below (n : Nat) (pos : 0 < n) (top : n ≤ 4820631) : Fits n ↔ E.testBit n = false := by
  rw [specification n pos]
  constructor
  · intro w
    cases h : E.testBit n with
    | false => rfl
    | true => exact absurd w (Lower54.fails n h)
  · exact Low54.low n pos top

/-- `E` has no bit at or above 4,820,632. -/
theorem E_above (n : Nat) (big : 4820632 ≤ n) : E.testBit n = false := by
  have h : (E >>> 4820632).testBit (n - 4820632) = E.testBit (4820632 + (n - 4820632)) := by
    rw [Nat.testBit_shiftRight]
  rw [Lower54.E_lt, Nat.zero_testBit, show 4820632 + (n - 4820632) = n by omega] at h
  exact h.symm

/-- 4,820,631 is not a sum of distinct 5-smooth numbers with largest ≤ 5/4 smallest. Unconditional. -/
theorem last_fails : ¬ Fits 4820631 :=
  fun f => Lower54.fails 4820631 Lower54.E_top ((specification 4820631 (by decide)).mp f)

/-- The same fact by the stand-alone single-target proof. -/
theorem last_fails' : ¬ Fits 4820631 :=
  fun f => Last54.fails ((specification 4820631 (by decide)).mp f)

/-- From opus1's launch band (L = 184,320,000 = 2^15·3^2·5^4) upward, everything is representable. -/
theorem above_opus1 (band : PlainBand 184320000 2589760945 6056373058)
    (m : Nat) (lo : 2589760945 ≤ m) : Fits m :=
  (specification m (by omega)).mpr (launch_opus1 (plain band) m lo)

/-- The same from the lead's launch band (L = 632,812,500 = 2^2·3^4·5^9). -/
theorem above_lead (band : PlainBand 632812500 9568611947 20882812500)
    (m : Nat) (lo : 9568611947 ≤ m) : Fits m :=
  (specification m (by omega)).mpr (launch_lead (plain band) m lo)

/-- The finite bridge: every integer from 4,820,632 up to just below the launch band is representable. -/
def Bridge (x : Nat) : Prop := ∀ m : Nat, 4820632 ≤ m → m < x → Fits m

/-- The closed statement about the cutoff, conditional on exactly two finite facts. -/
theorem cutoff_if (band : PlainBand 184320000 2589760945 6056373058) (bridge : Bridge 2589760945) :
    (∀ n : Nat, 4820632 ≤ n → Fits n) ∧ ¬ Fits 4820631 := by
  refine ⟨?_,last_fails⟩
  intro n h
  by_cases c : n < 2589760945
  · exact bridge n h c
  · exact above_opus1 band n (by omega)

/-- The same with the lead's band and its longer bridge. -/
theorem cutoff_if_lead (band : PlainBand 632812500 9568611947 20882812500) (bridge : Bridge 9568611947) :
    (∀ n : Nat, 4820632 ≤ n → Fits n) ∧ ¬ Fits 4820631 := by
  refine ⟨?_,last_fails⟩
  intro n h
  by_cases c : n < 9568611947
  · exact bridge n h c
  · exact above_lead band n (by omega)

/-- The full classification, conditional on the same two finite facts. -/
theorem classification_if (band : PlainBand 184320000 2589760945 6056373058) (bridge : Bridge 2589760945)
    (n : Nat) (pos : 0 < n) : Fits n ↔ E.testBit n = false := by
  by_cases top : n ≤ 4820631
  · exact below n pos top
  · have a := (cutoff_if band bridge).1 n (by omega)
    have b := E_above n (by omega)
    exact ⟨fun _ => b, fun _ => a⟩

#print Fits
#print PlainBand
#print Bridge
#check @below
#check @last_fails
#check @above_opus1
#check @above_lead
#check @cutoff_if
#check @cutoff_if_lead
#check @classification_if
#print axioms below
#print axioms last_fails
#print axioms last_fails'
#print axioms above_opus1
#print axioms above_lead
#print axioms cutoff_if
#print axioms cutoff_if_lead
#print axioms classification_if
end E54
