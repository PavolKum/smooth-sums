import Ribbon
set_option autoImplicit false
set_option maxHeartbeats 2400000
namespace Oct.Ribbon

/- A leaf may contain a few bits extending into the next tile. Every leaf
   contributes to the reconstructed set by OR, so even malformed overlaps
   cannot give an unearned positive bit. -/
inductive Tree where
  | leaf : Nat → Tree
  | fork : Nat → Tree → Tree → Tree

def Tree.join : Tree → Nat
  | .leaf z => z
  | .fork w l r => l.join ||| (r.join <<< w)

def Tree.read : Tree → Nat → Nat
  | .leaf z, u => z >>> u
  | .fork w l r, u => if u < w then l.read u else r.read (u-w)

theorem read_sound (t : Tree) {u i : Nat} (h : (t.read u).testBit i = true) :
    t.join.testBit (u+i) = true := by
  induction t generalizing u with
  | leaf z => simpa [Tree.read,Tree.join,Nat.testBit_shiftRight] using h
  | fork w l r hl hr =>
    rw [Tree.join,Nat.testBit_or,Bool.or_eq_true]
    rw [Tree.read] at h
    split at h
    · exact Or.inl (hl h)
    · right
      rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq]
      exact ⟨by omega,by rw [show u+i-w=u-w+i by omega];exact hr h⟩

def Tree.slide (t : Tree) (q a : Nat) : Nat :=
  if a ≤ q then t.read (q-a) else t.read 0 <<< (a-q)

theorem slide_sound {t : Tree} {q a i : Nat} (h : (t.slide q a).testBit i = true) :
    ∃ b, t.join.testBit b = true ∧ b+a = q+i := by
  unfold Tree.slide at h
  split at h
  · exact ⟨_,read_sound t h,by omega⟩
  · rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at h
    exact ⟨_,read_sound t h.2,by omega⟩

structure Entry (gs : Group) (d : Nat) where
  g : Nat × List Nat
  mem : g ∈ gs
  t : Tree
  cert : t.join = bitmap d g.2
  nd : (baseOf d g.2).Nodup
  es : List Nat
  eq : es = suppOf d g.2
  ne : es.Nodup

variable {gs : Group} {d : Nat}

def Entry.shift (e : Entry gs d) (r q k : Nat) : Nat :=
  let s := (choose e.es k).sum
  if s%d = r then e.t.slide q (s/d) else 0

theorem shift_sound {e : Entry gs d} {r q k i : Nat} (h : (e.shift r q k).testBit i = true) :
    Hit gs (d*(q+i)+r) := by
  simp only [Entry.shift] at h
  split at h
  · rename_i congr
    obtain ⟨u,hb,eq⟩ := slide_sound h
    rw [e.cert] at hb
    have sub := subset e.es k
    refine ⟨e.g,e.mem,fromQR (canon (d:=d) e.g.2) (q:=u) (r:=(choose e.es k).sum) ?_
      (bitmap_sound e.nd hb) ⟨_,sub.nodup e.ne,?_,rfl⟩⟩
    · rw [← eq, Nat.mul_add, Nat.add_assoc, ← congr, Nat.div_add_mod]
    · intro v hv; rw [← e.eq]; exact sub.subset hv
  · simp at h

abbrev Batch (gs : Group) (d : Nat) := List (Entry gs d × List Nat)
def cover (q length r : Nat) (ps : Batch gs d) : Bool :=
  (unite (fun p => unite (p.1.shift r q) p.2) ps &&& mask length) == mask length

theorem cover_sound {q length r : Nat} {ps : Batch gs d}
    (h : cover q length r ps = true) {i : Nat} (hi : i < length) : Hit gs (d*(q+i)+r) := by
  obtain ⟨p,_,h₁⟩ := unite_bit (filled (beq_iff_eq.mp h) hi)
  obtain ⟨m,_,h₂⟩ := unite_bit h₁
  exact shift_sound h₂

def run (q length : Nat) : Nat → List (Batch gs d) → Bool
  | _, [] => true
  | r, p::ps => cover q length r p && run q length (r+1) ps

def Rectangle (gs : Group) (d q length a b : Nat) : Prop :=
  ∀ r, a ≤ r → r < b → ∀ i, i < length → Hit gs (d*(q+i)+r)

theorem run_sound {q length a : Nat} {ps : List (Batch gs d)}
    (h : run q length a ps = true) : Rectangle gs d q length a (a+ps.length) := by
  induction ps generalizing a with
  | nil =>
    intro r hr hr'
    simp only [List.length_nil, Nat.add_zero] at hr'
    exact False.elim (by omega)
  | cons p ps ih =>
    rw [run,Bool.and_eq_true] at h
    intro r hr hr' i hi
    by_cases he : r=a
    · subst r; exact cover_sound h.1 hi
    · rw [List.length_cons] at hr'
      exact ih h.2 r (by omega) (by omega) i hi

theorem block {q length a b : Nat} {ps : List (Batch gs d)}
    (len : a+ps.length=b) (h : run q length a ps = true) :
    Rectangle gs d q length a b := by subst b; exact run_sound h

theorem glue {a b c q length : Nat} (x : Rectangle gs d q length a b)
    (y : Rectangle gs d q length b c) : Rectangle gs d q length a c := by
  intro r l h
  by_cases hr : r < b
  · exact x r l hr
  · exact y r (by omega) h

theorem consecutive {q length : Nat} (hd : 0 < d) (h : Rectangle gs d q length 0 d)
    (m : Nat) (lo : d*q ≤ m) (hi : m < d*(q+length)) : Hit gs m := by
  have l : q ≤ m/d := (Nat.le_div_iff_mul_le hd).mpr (by rwa [Nat.mul_comm])
  have u : m/d < q+length := (Nat.div_lt_iff_lt_mul hd).mpr (by rwa [Nat.mul_comm])
  have z := h (m%d) (Nat.zero_le _) (Nat.mod_lt _ hd) (m/d-q) (by omega)
  rwa [Nat.add_sub_of_le l,Nat.div_add_mod] at z

example : (Tree.fork 4 (.leaf 35) (.leaf 2)).join = 35 := by decide +kernel
example : (Tree.fork 4 (.leaf 35) (.leaf 4)).join ≠ 35 := by decide +kernel
#print axioms shift_sound
#print axioms block
#print axioms consecutive
end Oct.Ribbon
