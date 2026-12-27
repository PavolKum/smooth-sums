import Lower54
import Seg
set_option autoImplicit false
/-! Counting the set bits of `E` inside the kernel, 8,192 positions per declaration.
Written by the proof lead, 26 December 2026, after the classification was joined. -/
namespace E54.Count
open E54.Lower54 (E)

/-- how many i < n have f i -/
def cnt (f : Nat → Bool) : Nat → Nat
 | 0 => 0
 | n+1 => cnt f n + (if f n then 1 else 0)

theorem cntCongr {f g : Nat → Bool} : ∀ {n : Nat}, (∀ i, i < n → f i = g i) → cnt f n = cnt g n
 | 0, _ => rfl
 | n+1, h => by
   rw [cnt, cnt, cntCongr (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]

theorem cntExt (f : Nat → Bool) (a : Nat) :
    ∀ b : Nat, cnt f (a+b) = cnt f a + cnt (fun i => f (a+i)) b
 | 0 => rfl
 | b+1 => by
   show cnt f (a+b) + (if f (a+b) then 1 else 0)
      = cnt f a + (cnt (fun i => f (a+i)) b + (if f (a+b) then 1 else 0))
   rw [cntExt f a b, Nat.add_assoc]

theorem cntZero {g : Nat → Bool} : ∀ {b : Nat}, (∀ i, i < b → g i = false) → cnt g b = 0
 | 0, _ => rfl
 | b+1, h => by
   rw [cnt, cntZero (fun i hi => h i (Nat.lt_succ_of_lt hi)), h b (Nat.lt_succ_self b)]
   rfl

/-- the length of a filtered range is the count -/
theorem lenFilter (f : Nat → Bool) : ∀ n : Nat, ((List.range n).filter f).length = cnt f n
 | 0 => rfl
 | n+1 => by
   rw [List.range_succ, List.filter_append, List.length_append, lenFilter f n, cnt]
   congr 1
   cases h : f n <;> simp [h]

/-- set bits among the low w·k bits of x, w at a time; each slice is evaluated to a numeral first -/
def cntBlock (w x : Nat) : Nat → Nat
 | 0 => 0
 | k+1 => cntBlock w x k +
     Seg.force ((x >>> (w*k)) % 2^w) (fun s => cnt (fun i => s.testBit i) w)

theorem cntBlock_eq (w x : Nat) : ∀ k : Nat, cntBlock w x k = cnt (fun i => x.testBit i) (w*k)
 | 0 => rfl
 | k+1 => by
   rw [cntBlock, Seg.force_eq, cntBlock_eq w x k, Nat.mul_add_one,
     cntExt (fun i => x.testBit i) (w*k) w]
   congr 1
   apply cntCongr
   intro i hi
   show ((x >>> (w*k)) % 2^w).testBit i = x.testBit (w*k + i)
   rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
   simp [hi]

/-- one block of w·k positions of `E` -/
theorem stepCnt {a s c w k : Nat} (h1 : cnt (fun n => E.testBit n) a = s)
    (h2 : cntBlock w (E >>> a) k = c) : cnt (fun n => E.testBit n) (a + w*k) = s + c := by
  rw [cntExt (fun n => E.testBit n) a (w*k), h1]
  congr 1
  rw [← h2, cntBlock_eq]
  apply cntCongr
  intro i _
  show E.testBit (a + i) = (E >>> a).testBit i
  rw [Nat.testBit_shiftRight]
/-- the same with the two sums supplied as separate, trivially checkable equations -/
theorem stepCnt' {a s c w k a' s' : Nat} (h1 : cnt (fun n => E.testBit n) a = s)
    (h2 : cntBlock w (E >>> a) k = c) (ha : a + w*k = a') (hs : s + c = s') :
    cnt (fun n => E.testBit n) a' = s' := by
  rw [← ha, ← hs]
  exact stepCnt h1 h2
#print axioms stepCnt
#print axioms lenFilter
end E54.Count
