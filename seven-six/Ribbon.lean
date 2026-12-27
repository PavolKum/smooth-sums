import Split
import SevenEnd
set_option autoImplicit false
set_option maxHeartbeats 2400000
namespace Oct.Ribbon

/- A small accepted mask is only a sufficient witness. The checker may
   under-report available sums, but a set bit always carries one legal sum. -/
def bits : List Nat → Nat
 | [] => 1
 | x::xs => let t := bits xs; t ||| (t <<< x)

theorem bits_sound {xs : List Nat} (nd : xs.Nodup) {m : Nat}
    (h : (bits xs).testBit m = true) : From xs m := by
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
    obtain ⟨ys,ny,mem,e⟩ := ih ns take
    refine ⟨x::ys,List.nodup_cons.mpr ⟨fun hx => nx (mem x hx),ny⟩,?_,?_⟩
    · intro v hv
      rcases List.mem_cons.mp hv with rfl | a
      · simp
      · exact List.mem_cons_of_mem x (mem v a)
    · rw [List.sum_cons,e];omega

def bitmap (d : Nat) (ws : List Nat) := bits (baseOf d ws).reverse

theorem bitmap_sound {ws : List Nat} {d m : Nat}
    (nd : (baseOf d ws).Nodup) (h : (bitmap d ws).testBit m = true) : From (baseOf d ws) m := by
  have hr : (baseOf d ws).reverse.Nodup := (List.reverse_perm _).nodup_iff.mpr nd
  obtain ⟨ys,n,s,e⟩ := bits_sound hr h
  exact ⟨ys,n,fun v hv => List.mem_reverse.mp (s v hv),e⟩

def choose : List Nat → Nat → List Nat
  | [], _ => []
  | v::vs,k => let xs := choose vs (k/2); if k%2=1 then v::xs else xs

theorem subset (xs : List Nat) (k : Nat) : (choose xs k).Sublist xs := by
  induction xs generalizing k with
  | nil => exact List.Sublist.slnil
  | cons v vs ih =>
    simp only [choose]
    split
    · exact List.Sublist.cons₂ v (ih (k/2))
    · exact List.Sublist.cons v (ih (k/2))

def move (z q a : Nat) : Nat := if a ≤ q then z >>> (q-a) else z <<< (a-q)
theorem move_bit {z q a i : Nat} (bit : (move z q a).testBit i = true) :
    ∃ b, z.testBit b = true ∧ b+a = q+i := by
  unfold move at bit
  split at bit
  · rw [Nat.testBit_shiftRight] at bit
    exact ⟨_,bit,by omega⟩
  · rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at bit
    exact ⟨_,bit.2,by omega⟩

def unite {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | v::vs => f v ||| unite f vs

theorem unite_bit {α : Type} {f : α → Nat} {xs : List α} {i : Nat}
    (h : (unite f xs).testBit i = true) : ∃ v ∈ xs, (f v).testBit i = true := by
  induction xs with
  | nil => simp [unite] at h
  | cons v vs ih =>
    rw [unite,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with hit|rest
    · exact ⟨v,by simp,hit⟩
    · obtain ⟨u,hu,bit⟩ := ih rest
      exact ⟨u,List.mem_cons_of_mem v hu,bit⟩

def useMask (d r q z : Nat) (es : List Nat) (k : Nat) : Nat :=
  let s := (choose es k).sum
  if s%d = r then move z q (s/d) else 0

def row (d r q : Nat) (ws masks : List Nat) : Nat :=
  if (baseOf d ws).Nodup ∧ (suppOf d ws).Nodup then
    unite (useMask d r q (bitmap d ws) (suppOf d ws)) masks
  else 0

theorem row_sound {d r q i : Nat} {ws masks : List Nat}
    (hit : (row d r q ws masks).testBit i = true) : From ws (d*(q+i)+r) := by
  unfold row at hit
  split at hit
  · rename_i nd
    obtain ⟨k,_,b⟩ := unite_bit hit
    simp only [useMask] at b
    split at b
    · rename_i congr
      obtain ⟨u,hb,eq⟩ := move_bit b
      have sub := subset (suppOf d ws) k
      refine fromQR (canon (d:=d) ws) (q:=u) (r:=(choose (suppOf d ws) k).sum) ?_
        (bitmap_sound nd.1 hb) ⟨_,sub.nodup nd.2,fun _ hv => sub.subset hv,rfl⟩
      rw [← eq, Nat.mul_add, Nat.add_assoc, ← congr, Nat.div_add_mod]
    · simp at b
  · simp at hit

abbrev Group := List (Nat × List Nat)
def Hit (gs : Group) (n : Nat) := ∃ g ∈ gs, From g.2 n

def groupRow (gs : Group) (d r q : Nat) (p : Nat × List Nat) : Nat :=
  match gs[p.1]? with
  | none => 0
  | some g => row d r q g.2 p.2

theorem groupRow_sound {gs : Group} {d r q i : Nat} {p : Nat × List Nat}
    (hit : (groupRow gs d r q p).testBit i = true) : Hit gs (d*(q+i)+r) := by
  unfold groupRow at hit
  split at hit
  · simp at hit
  · rename_i g hg
    exact ⟨g,List.mem_of_getElem? hg,row_sound hit⟩

def mask (length : Nat) := (1 <<< length : Nat)-1

theorem filled {z length i : Nat} (h : z &&& mask length = mask length)
    (hi : i < length) : z.testBit i = true := by
  have bit : (mask length).testBit i = true := by
    simp [mask,Nat.shiftLeft_eq,Nat.testBit_two_pow_sub_one,hi]
  have e := congrArg (fun y : Nat => y.testBit i) h
  simp only [Nat.testBit_and,bit,Bool.and_true] at e
  exact e

abbrev Plan := List (Nat × List Nat)
def check (gs : Group) (d r q length : Nat) (ps : Plan) : Bool :=
  (unite (groupRow gs d r q) ps &&& mask length) == mask length

theorem sound {gs : Group} {d r q length : Nat} {ps : Plan}
    (h : check gs d r q length ps = true) (i : Nat) (hi : i < length) :
    Hit gs (d*(q+i)+r) := by
  obtain ⟨p,_,hit⟩ := unite_bit (filled (beq_iff_eq.mp h) hi)
  exact groupRow_sound hit

/- Both lists are legal separately. Combining their terms would falsely certify 7. -/
example : check [(3,[3]), (4,[4])] 1 0 7 1 [(0,[0]),(1,[0])] = false := by decide +kernel
example : check [(3,[3])] 3 0 2 1 [(0,[0])] = false := by decide +kernel
example : check [(3,[3])] 3 1 1 1 [(0,[0])] = false := by decide +kernel
example : check [(3,[3])] 3 0 1 1 [(0,[0])] = true := by decide +kernel

#print axioms sound
end Oct.Ribbon
