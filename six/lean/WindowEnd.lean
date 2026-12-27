import WindowCases
import Half
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace Oct.Windows

theorem level (w : Nat → Nat) (k i : Nat) (hi : i < 9) :
    lev 9 w (9*k+i+9) = 2^(k+1) * w i := by
  unfold lev
  rw [show (9*k+i+9)/9 = k+1 by omega, show (9*k+i+9)%9 = i by omega]

theorem decompose (n : Nat) : ∃ k i, i < 9 ∧ n = 9*k+i :=
  ⟨n/9, n%9, by omega, by omega⟩

theorem two (n : Nat) : Pair (lev 9 lo (n+9)) (lev 9 hi (n+9)) := by
  obtain ⟨k,i,h,rfl⟩ := decompose n
  rw [level lo k i h, level hi k i h]
  have rise : 2^1 ≤ 2^(k+1) := Nat.pow_le_pow_right (by decide) (by omega)
  have bottom : ∀ i, i < 9 → 26843545600 ≤ hi i := by decide
  have span : ∀ i, i < 9 → 8019 * hi i ≤ 8125 * lo i := by decide
  have wide := Nat.mul_le_mul_left (2^(k+1)) (span i h)
  rw [Nat.mul_left_comm _ 8019, Nat.mul_left_comm _ 8125] at wide
  obtain ⟨a,b,ab,sa,oa,sb,ob,l,u⟩ := twoAll 729 625 53687091200 (by decide)
    supplyTwo (2^(k+1)*hi i) (Nat.mul_le_mul rise (bottom i h))
  exact ⟨a,b,ab,⟨sa,oa,l,by omega⟩,⟨sb,ob,by omega,by omega⟩⟩

theorem commonBoth {a b d e : Nat} (h1 : a ≤ d) (h2 : b ≤ e)
    (existsC : ∃ c, Common a e c) : ∃ c, Common a b c ∧ Common d e c := by
  obtain ⟨c,s,o,l,u⟩ := existsC
  exact ⟨c,⟨s,o,by omega,u⟩,⟨s,o,l,by omega⟩⟩

theorem contact (n : Nat) :
    ∃ c, Common (lev 9 lo (n+9)) (lev 9 hi (n+9)) c ∧
         Common (lev 9 lo (n+1+9)) (lev 9 hi (n+1+9)) c := by
  obtain ⟨k,i,h,rfl⟩ := decompose n
  rw [level lo k i h, level hi k i h]
  by_cases t : i < 8
  · rw [show 9*k+i+1+9 = 9*k+(i+1)+9 by omega, level lo k (i+1) (by omega),
        level hi k (i+1) (by omega)]
    have order : ∀ j, j < 8 → lo j ≤ lo (j+1) ∧ hi j ≤ hi (j+1) := by decide
    apply commonBoth (Nat.mul_le_mul_left _ (order i t).1) (Nat.mul_le_mul_left _ (order i t).2)
    have r : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
    rcases r with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact contact0 (k+1) (by omega)
    · exact contact1 (k+1) (by omega)
    · exact contact2 (k+1) (by omega)
    · exact contact3 (k+1) (by omega)
    · exact contact4 (k+1) (by omega)
    · exact contact5 (k+1) (by omega)
    · exact contact6 (k+1) (by omega)
    · exact contact7 (k+1) (by omega)
  · have eq : i = 8 := by omega
    subst i
    rw [show 9*k+8+1+9 = 9*(k+1)+0+9 by omega,
        level lo (k+1) 0 (by decide), level hi (k+1) 0 (by decide),
        Nat.pow_succ 2 (k+1), Nat.mul_assoc _ 2 (lo 0), Nat.mul_assoc _ 2 (hi 0)]
    exact commonBoth (Nat.mul_le_mul_left _ (by decide)) (Nat.mul_le_mul_left _ (by decide))
      (contact8 (k+1) (by omega))

def valid (i : Nat) (g : Nat × List Nat) : Bool :=
  decide (lo i ≤ g.1) && decide (g.1 ≤ hi i) &&
  g.2.all (fun a => mark 80 a && decide (g.1 ≤ a) && decide (11*a ≤ 13*g.1))

theorem lists : ∀ i, i < 9 → (groups i).all (valid i) = true := by decide +kernel

/-- Every target in each nominated band uses terms from a single listed window. -/
def FiniteBands : Prop :=
  ∀ i, i < 9 → ∀ m, x i ≤ m → m ≤ y i → ∃ g ∈ groups i, From g.2 m

theorem tail (bands : FiniteBands) (m : Nat) (hm : 654776039446 ≤ m) : Rep 13 11 m := by
  refine forever 9 (by decide) lo hi x y ?_ (by decide) two contact ?_ ?_ ?_ m hm (by omega)
  · intro i h t l r
    obtain ⟨g,hg,xs,d,sub,s⟩ := bands i h t l r
    have ok := List.all_eq_true.mp (lists i h) g hg
    simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at ok
    refine ⟨g.1,ok.1.1,ok.1.2,xs,d,?_,s⟩
    intro a ha
    have good := List.all_eq_true.mp ok.2 a (sub a ha)
    simp only [Bool.and_eq_true,decide_eq_true_eq] at good
    exact ⟨marked good.1.1,good.1.2,good.2⟩
  · have w : ∀ a, a < 9 → 2*13*lo a + 11*x a ≤ 11*y a := by decide
    exact w
  · have w : ∀ a, a < 8 → x (a+1) ≤ y a := by decide
    exact fun a h => w a (by omega)
  · exact ⟨initialOdd,⟨marked (k:=80) (by decide +kernel), by decide, by decide, by decide⟩, by decide⟩

#print axioms tail
end Oct.Windows
