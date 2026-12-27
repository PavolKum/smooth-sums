import Std
set_option autoImplicit false
/-! Two ways to check a window. The bitset argument comes from the 4/3 proof in Shared.lean.
The second approach splits the check into residue classes. -/
namespace Seg

def bits : List Nat → Nat
 | [] => 1
 | x::xs => let t := bits xs; t ||| (t <<< x)

/-- m is a sum of distinct members of xs -/
def Has (xs : List Nat) (m : Nat) : Prop :=
  ∃ ys : List Nat, ys.Nodup ∧ (∀ v ∈ ys, v ∈ xs) ∧ ys.sum = m

/-- the common target of both routes -/
def Covers (w : List Nat) (lo hi : Nat) : Prop := ∀ m : Nat, lo ≤ m → m ≤ hi → Has w m

theorem sub {xs : List Nat} (nd : xs.Nodup) {m : Nat}
    (h : (bits xs).testBit m = true) : Has xs m := by
  induction xs generalizing m with
  | nil =>
    change (2^0 : Nat).testBit m = true at h
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
    exact ⟨[],by simp,by simp,by simpa using h⟩
  | cons x xs ih =>
    obtain ⟨nx,ns⟩ := List.nodup_cons.mp nd
    simp only [bits,Nat.testBit_or,Nat.testBit_shiftLeft,Bool.or_eq_true,
      Bool.and_eq_true,decide_eq_true_eq] at h
    rcases h with skip | ⟨le,take⟩
    · obtain ⟨ys,hy,mem,e⟩ := ih ns skip
      exact ⟨ys,hy,fun v hv => List.mem_cons_of_mem x (mem v hv),e⟩
    obtain ⟨ys,hy,mem,e⟩ := ih ns take
    refine ⟨x::ys,List.nodup_cons.mpr ⟨fun hx => nx (mem x hx),hy⟩,?_,?_⟩
    · intro v hv
      rcases List.mem_cons.mp hv with rfl | a
      · simp
      · exact List.mem_cons_of_mem x (mem v a)
    · rw [List.sum_cons,e];omega

/-- `1 <<< w` instead of `2^w`: the kernel's fast power stops at exponent 2^24 -/
def fills (x l h : Nat) : Prop :=
  (x >>> l) % (1 <<< (h+1-l)) = (1 <<< (h+1-l))-1
instance (x l h : Nat) : Decidable (fills x l h) := by unfold fills;infer_instance

theorem filled {x l h m : Nat} (f : fills x l h) (lo : l≤m) (hi : m≤h) :
    x.testBit m = true := by
  unfold fills at f
  simp only [Nat.shiftLeft_eq,Nat.one_mul] at f
  have z := congrArg (fun y : Nat => y.testBit (m-l)) f
  simp only [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,Nat.testBit_two_pow_sub_one,
    show l+(m-l)=m by omega,decide_eq_true (show m-l<h+1-l by omega),Bool.true_and] at z
  exact z

/-- Route A: one bitset for everything -/
theorem plain {w : List Nat} {lo hi : Nat} (nd : w.Nodup) (f : fills (bits w) lo hi) :
    Covers w lo hi := fun _ a b => sub nd (filled f a b)

/- Route B: one bitset per residue class. -/

/-- evaluate n to a numeral before using it, so equal cells are equal terms and are computed once -/
def force (n : Nat) (f : Nat → Nat) : Nat := match n with
 | 0 => f 0
 | k+1 => f (k+1)
theorem force_eq (n : Nat) (f : Nat → Nat) : force n f = f n := by cases n <;> rfl

def sums : List Nat → List Nat
 | [] => [0]
 | x::xs => sums xs ++ (sums xs).map (fun s => x+s)

/-- one parent cell, shifted into place. M is the parent modulus. -/
def cell (M r : Nat) (f : Nat → Nat) (s : Nat) : Nat :=
  force (((r+(2*M-1)*s)/2)%M) (fun p => f p <<< ((s+2*p-r)/(2*M)))

def orAll (g : Nat → Nat) : List Nat → Nat
 | [] => 0
 | [s] => g s
 | s::t::ss => g s ||| orAll g (t::ss)

/-- bit q of `cls base Ds r` set means 2^(length Ds) * q + r is a subset sum of `flat base Ds` -/
def cls (base : List Nat) : List (List Nat) → Nat → Nat
 | [], _ => bits base
 | D::Ds, r => orAll (cell (2^Ds.length) r (cls base Ds)) ((sums D).filter (fun s => s%2 == r%2))

def flat (base : List Nat) : List (List Nat) → List Nat
 | [] => base
 | D::Ds => D ++ (flat base Ds).map (fun v => v+v)

theorem sumCat (a b : List Nat) : (a++b).sum = a.sum+b.sum := by
  induction a with
  | nil => simp
  | cons x a ih => simp only [List.cons_append,List.sum_cons,ih,Nat.add_assoc]
theorem twiceSum (xs : List Nat) : (xs.map (fun v => v+v)).sum = xs.sum+xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons, List.sum_cons,ih]; omega

theorem sums_has {D : List Nat} (nd : D.Nodup) {s : Nat} (h : s ∈ sums D) : Has D s := by
  induction D generalizing s with
  | nil => simp [sums] at h; exact ⟨[],by simp,by simp,by simp [h]⟩
  | cons x xs ih =>
    obtain ⟨nx,ns⟩ := List.nodup_cons.mp nd
    rw [sums,List.mem_append,List.mem_map] at h
    rcases h with h | ⟨t,ht,rfl⟩
    · obtain ⟨ys,hy,mem,e⟩ := ih ns h
      exact ⟨ys,hy,fun v hv => List.mem_cons_of_mem x (mem v hv),e⟩
    obtain ⟨ys,hy,mem,e⟩ := ih ns ht
    refine ⟨x::ys,List.nodup_cons.mpr ⟨fun hx => nx (mem x hx),hy⟩,?_,by rw [List.sum_cons,e]⟩
    intro v hv
    rcases List.mem_cons.mp hv with rfl | a
    · simp
    · exact List.mem_cons_of_mem x (mem v a)

theorem orAll_bit {g : Nat → Nat} {ss : List Nat} {q : Nat}
    (h : (orAll g ss).testBit q = true) : ∃ s ∈ ss, (g s).testBit q = true := by
  induction ss with
  | nil => simp [orAll] at h
  | cons s ss ih =>
    cases ss with
    | nil => exact ⟨s,by simp,h⟩
    | cons t ts =>
      rw [orAll,Nat.testBit_or,Bool.or_eq_true] at h
      rcases h with h | h
      · exact ⟨s,by simp,h⟩
      obtain ⟨u,hu,e⟩ := ih h
      exact ⟨u,List.mem_cons_of_mem s hu,e⟩

/-- the index arithmetic of one step, isolated from the bitsets -/
theorem index {M r s q : Nat} (pos : 0 < M) (hr : r < 2*M) (par : s%2 = r%2)
    (hq : (s+2*(((r+(2*M-1)*s)/2)%M)-r)/(2*M) ≤ q) :
    s + 2*(M*(q-(s+2*(((r+(2*M-1)*s)/2)%M)-r)/(2*M)) + ((r+(2*M-1)*s)/2)%M) = 2*M*q+r := by
  have e1 : (2*M-1)*s + s = 2*(M*s) := by
    rw [← Nat.succ_mul,show (2*M-1).succ = 2*M by omega,Nat.mul_assoc]
  generalize hx : (2*M-1)*s = x at *
  generalize hy : M*s = y at *
  have dm := Nat.div_add_mod ((r+x)/2) M
  have lt := Nat.mod_lt ((r+x)/2) pos
  generalize hp : ((r+x)/2)%M = p at *
  generalize hk : ((r+x)/2)/M = k at *
  have half : 2*((r+x)/2) = r+x := by omega
  -- s + 2p = r + 2M(s-k)
  have key : s+2*p+2*(M*k) = r+2*y := by omega
  have ks : k ≤ s := by
    apply Nat.le_of_not_lt; intro lt'
    have : M*(s+1) ≤ M*k := Nat.mul_le_mul_left M lt'
    rw [Nat.mul_add,hy] at this; omega
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le ks
  rw [Nat.mul_add] at hy
  have e2 : k+d+2*p-r = 2*M*d := by rw [Nat.mul_assoc]; omega
  have e3 : (k+d+2*p-r)/(2*M) = d := by rw [e2]; exact Nat.mul_div_cancel_left d (by omega)
  rw [e3] at hq ⊢
  obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le hq
  rw [show d+c-d=c by omega,Nat.mul_assoc,Nat.mul_add M d c]
  omega

def good (base : List Nat) (Ds : List (List Nat)) : Bool :=
  decide base.Nodup && Ds.all (fun D => decide D.Nodup && D.all (fun v => v%2 == 1))

theorem cls_sound {base : List Nat} {Ds : List (List Nat)} (g : good base Ds = true)
    {r q : Nat} (hr : r < 2^Ds.length) (h : (cls base Ds r).testBit q = true) :
    Has (flat base Ds) (2^Ds.length*q+r) := by
  induction Ds generalizing r q with
  | nil =>
    simp only [good,List.all_nil,Bool.and_true,decide_eq_true_eq] at g
    have : r = 0 := by simpa using hr
    subst this
    simpa [flat] using sub g h
  | cons D Ds ih =>
    simp only [good,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at g
    obtain ⟨gb,⟨gd,go⟩,gs⟩ := g
    have g' : good base Ds = true := by
      simp only [good,Bool.and_eq_true,decide_eq_true_eq]; exact ⟨gb,gs⟩
    have pos : 0 < 2^Ds.length := Nat.two_pow_pos _
    have len : 2^(D::Ds).length = 2*2^Ds.length := by
      rw [List.length_cons,Nat.pow_succ,Nat.mul_comm]
    rw [len] at hr ⊢
    rw [cls] at h
    obtain ⟨s,hs,b⟩ := orAll_bit h
    obtain ⟨sD,par⟩ := List.mem_filter.mp hs
    simp only [beq_iff_eq] at par
    rw [cell,force_eq,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at b
    obtain ⟨xs,nd,mem,e⟩ := ih g' (Nat.mod_lt _ pos) b.2
    obtain ⟨ys,ny,my,ey⟩ := sums_has gd sD
    refine ⟨ys ++ xs.map (fun v => v+v),List.nodup_append.mpr ⟨ny,?_,?_⟩,?_,?_⟩
    · apply List.pairwise_map.mpr
      exact List.Pairwise.imp (fun {a b} h => by omega) nd
    · intro a ha b hb
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp hb
      have := List.all_eq_true.mp go a (my a ha)
      simp only [beq_iff_eq] at this
      omega
    · intro a ha
      rw [flat]
      rcases List.mem_append.mp ha with h|h
      · exact List.mem_append_left _ (my a h)
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp h
      exact List.mem_append_right _ (List.mem_map.mpr ⟨v,mem v hv,rfl⟩)
    · rw [sumCat,twiceSum,ey,e,← Nat.two_mul]
      exact index pos hr par b.1

/-- everything class r has to show: the q with lo ≤ M*q+r ≤ hi are all present -/
def Class (base : List Nat) (Ds : List (List Nat)) (lo hi r : Nat) : Prop :=
  fills (cls base Ds r) ((lo+(2^Ds.length-1)-r)/2^Ds.length) ((hi-r)/2^Ds.length)
instance (b D l h r) : Decidable (Class b D l h r) := by unfold Class;infer_instance

/-- collects the classes one at a time, so no declaration sees two bitsets -/
def Upto (base : List Nat) (Ds : List (List Nat)) (lo hi k : Nat) : Prop :=
  ∀ r, r < k → Class base Ds lo hi r
theorem upto0 {b D l h} : Upto b D l h 0 := fun _ h => absurd h (Nat.not_lt_zero _)
theorem step {b D l h k} (u : Upto b D l h k) (c : Class b D l h k) : Upto b D l h (k+1) := by
  intro r hr
  by_cases e : r = k
  · rw [e]; exact c
  · exact u r (by omega)

theorem split {w base : List Nat} {Ds : List (List Nat)} {lo hi : Nat}
    (g : (good base Ds && (flat base Ds).all (fun v => w.contains v)) = true)
    (u : Upto base Ds lo hi (2^Ds.length)) : Covers w lo hi := by
  intro m a b
  rw [Bool.and_eq_true] at g
  have pos : 0 < 2^Ds.length := Nat.two_pow_pos _
  have lt := Nat.mod_lt m pos
  have dm := Nat.div_add_mod m (2^Ds.length)
  have c := u _ lt
  have t : (cls base Ds (m%2^Ds.length)).testBit (m/2^Ds.length) = true := by
    apply filled c
    · rw [Nat.div_le_iff_le_mul_add_pred pos]
      generalize 2^Ds.length*(m/2^Ds.length) = z at *; omega
    · rw [Nat.le_div_iff_mul_le pos,Nat.mul_comm]
      generalize 2^Ds.length*(m/2^Ds.length) = z at *; omega
  obtain ⟨xs,nd,mem,e⟩ := cls_sound g.1 lt t
  rw [dm] at e
  exact ⟨xs,nd,fun v hv => by simpa using List.all_eq_true.mp g.2 v (mem v hv),e⟩

#print axioms plain
#print axioms split
end Seg
