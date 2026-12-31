import JuncoFacts
import JuncoLocal

/- JuncoWalk -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}

theorem walk_eq (f : ℕ → Bool) (n l q : ℕ) :
    walk f n l q=Ark.walk f n l q := by
  induction n generalizing l q with
  | zero => rfl
  | succ n i =>
    rw [walk,Ark.walk]
    split
    · rfl
    simp only [i]
    rfl

theorem live_square {u v : ℤ} (x : Fen.Live u v) : ∃ y : ℤ, form u v=y^2 := by
  obtain ⟨w,b,k,e,_⟩ := x.res
  refine ⟨w,?_⟩
  rw [e]
  unfold form Fen.cubic Fen.X7 Fen.Y7
  ring

theorem live_gcd {u v : ℤ} (x : Fen.Live u v) :
    14171911163362429494286265164800 % (Int.gcd u v) = 0 := by
  apply Nat.dvd_iff_mod_eq_zero.mp
  apply Int.natCast_dvd_natCast.mp
  have h := x.possible.test
  rw [show (-246040124363931067609136548:ℤ)*240^2 =
      -(↑(14171911163362429494286265164800:ℕ):ℤ) by decide,dvd_neg] at h
  exact h

theorem hit_live {xs : Hits} (x : Fen.Live (uAt (z+M*j)) (vAt t))
    (h : hit xs t z j=true) : (t,z+M*j) ∈ xs := by
  obtain ⟨w,e⟩ := live_square x
  have k := live_gcd x
  rw [sq] at e
  simpa only [hit,e,Int.natAbs_mul,Nat.sqrt_eq,k,and_self,if_true,
    List.contains_iff_mem] using h

end
end A366724.Junco
#print axioms A366724.Junco.walk_eq
#print axioms A366724.Junco.live_square
#print axioms A366724.Junco.live_gcd
#print axioms A366724.Junco.hit_live
end

/- JuncoRepresent -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

open Ark (reduce read_mod mod_lt)

theorem nat_cut (hq : 0 < q) (x y : ℕ) :
    (((x+q-y%q)%q : ℕ) : ZMod q)=(x:ZMod q)-y := by
  rw [ZMod.natCast_mod, Nat.cast_sub (by have := Nat.mod_lt y hq;omega),
    Nat.cast_add,ZMod.natCast_self, add_zero,ZMod.natCast_mod]

theorem rcast (_hp : 0<p) (hq : 0<q) (d : p∣q) (u : ℤ) :
    (reduce q u : ZMod p)=(u:ZMod p) := by
  obtain ⟨n,e⟩ := d
  have k : (q:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr ⟨n,e⟩
  unfold reduce
  rw [← Int.cast_natCast,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),
    Int.emod_def,Int.cast_sub,Int.cast_mul,Int.cast_natCast,k,zero_mul,sub_zero]

theorem wp_eq (h : 0 < q) (a b k l m i j : ℤ) :
    (wp q (reduce q a) (reduce q b) (reduce q k) (reduce q l)
      (reduce q m) (reduce q i) (reduce q j):ZMod q)=
      (↑(Fen.V a b k l m i j:ℤ):ZMod q) := by
  rw [wp,nat_cut h]
  unfold Fen.V
  push_cast
  simp only [read_mod _ h]
  ring

theorem xp_eq (h : 0 < p) (hq : 0 < q) (d : p ∣ q) (a b k l m i j : ℤ) :
    (xp p (reduce q a) (reduce q b) (reduce q k) (reduce q l)
      (reduce q m) (reduce q i) (reduce q j):ZMod p)=
      (↑(Fen.U a b k l m i j:ℤ):ZMod p) := by
  rw [xp,nat_cut h]
  unfold Fen.U
  push_cast
  simp only [rcast h hq d]
  ring

end
end A366724.Junco
#print axioms A366724.Junco.nat_cut
#print axioms A366724.Junco.rcast
#print axioms A366724.Junco.wp_eq
#print axioms A366724.Junco.xp_eq
end

/- JuncoSoluble -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

theorem rel_val (h : 0<q) (y : ℤ) (a : ℕ) (i : a<q) (e : (a:ZMod q)=(y:ZMod q)) :
    a=reduce q y := by
  have g := (ZMod.natCast_eq_natCast_iff' a (reduce q y) q).mp (e.trans (read_mod _ h).symm)
  rwa [Nat.mod_eq_of_lt i,Nat.mod_eq_of_lt (mod_lt _ h)] at g

theorem square_mask (h : 0<q) (x : ℕ) (y : ℤ) (i : x<q)
    (e : (x:ZMod q)=(↑(y^2):ZMod q)) : (Ark.squares q).testBit x=true := by
  have g : x=reduce q y * reduce q y % q := by
    have b : (x:ZMod q)=↑(reduce q y*reduce q y) := by
      rw [e,Int.cast_pow,Nat.cast_mul,read_mod _ h,sq]
    simpa only [Nat.mod_eq_of_lt i] using (ZMod.natCast_eq_natCast_iff' _ _ _).mp b
  rw [g,Ark.square_bit h]

theorem together (hp : 1 < p) (d : IsCoprime U V)
    (e : (U:ZMod p)=0) (s : (V:ZMod p)=0) : False := by
  obtain ⟨x,y,j⟩ := d
  have z := congrArg (Int.cast (R:=ZMod p)) j
  push_cast at z
  rw [e,s,mul_zero,mul_zero,add_zero] at z
  have h : p∣1 := (ZMod.natCast_eq_zero_iff _ _).mp (by rw [Nat.cast_one,z])
  exact hp.not_ge (Nat.le_of_dvd (by decide) h)

theorem soluble (hp : 1 < p) (hq : 0 < q) (d : p ∣ q) (u : Fen.Sol A B C D E) :
    obstruct p q (reduce q A) (reduce q B) (reduce q C)
      (reduce q D) (reduce q E) ≠ true := by
  obtain ⟨r,t,b,s,f⟩ := u
  intro h
  have i := every_at (every_at h _ (mod_lt r hq)) _ (mod_lt t hq)
  let z := wp q (reduce q A) (reduce q B) (reduce q C)
    (reduce q D) (reduce q E) (reduce q r) (reduce q t)
  have l : z<q := Nat.mod_lt _ hq
  have g : (z:ZMod q)=(↑(Fen.V A B C D E r t:ℤ):ZMod q) := wp_eq hq _ _ _ _ _ _ _
  have a := square_mask hq z b l (by rw [g,s])
  change (! (Ark.squares q).testBit z || (decide (z%p=0) && _))=true at i
  simp only [a,Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq] at i
  apply together hp f
  · rw [← rcast (by omega) hq d,← rel_val hq _ z l g]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr (Nat.dvd_iff_mod_eq_zero.mpr i.1)
  rw [← xp_eq (by omega) hq d,i.2,Nat.cast_zero]

end
end A366724.Junco
#print axioms A366724.Junco.rel_val
#print axioms A366724.Junco.square_mask
#print axioms A366724.Junco.together
#print axioms A366724.Junco.soluble
end

/- JuncoPhase -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

theorem phase_one (hq : 0<q) (h : Fen.Reduced Fen.X7 Fen.Y7 A B C D E) :
    first q (reduce q A) (reduce q B) (reduce q C) (reduce q D) (reduce q E)=true := by
  have g : A*E+3*C^2=B*D+C+209025574 := by
    have u := h.left
    unfold Fen.X7 at u
    linarith only [u]
  rw [first,decide_eq_true_eq,← ZMod.natCast_eq_natCast_iff']
  have t := congrArg (Int.cast (R:=ZMod q)) g
  push_cast at t ⊢
  simpa only [read_mod _ hq] using t

theorem phase_two (hq : 0<q) (h : Fen.Reduced Fen.X7 Fen.Y7 A B C D E) :
    second q (reduce q A) (reduce q B) (reduce q C) (reduce q D) (reduce q E)=true := by
  have g : (B^2+A)*E+4*C^3+A*D^2+181137341905445=
      4*A*C*E+C^2+2*B*C*D := by
    have u := h.right
    unfold Fen.Y7 at u
    linarith only [u]
  rw [second,decide_eq_true_eq,← ZMod.natCast_eq_natCast_iff']
  have t := congrArg (Int.cast (R:=ZMod q)) g
  push_cast at t ⊢
  simpa only [read_mod _ hq] using t

theorem live_local (hp : 1 < p) (hq : 0 < q) (d : p ∣ q)
    (w : ∀ a < q, checkAll p q r a=true) (y : Fen.Live U V) :
    r.testBit (reduce q V*q+reduce q U)=true := by
  obtain ⟨b,k,l,m,f,g,i⟩ := y
  have t := broken (w _ (mod_lt V hq)) (mod_lt b hq) (mod_lt k hq) (mod_lt l hq)
    (mod_lt m hq) (phase_one hq f) (phase_two hq f) (soluble hp hq d g)
  have j : base q (reduce q V) (reduce q b) (reduce q k)=reduce q U := by
    apply rel_val hq _ _ (Nat.mod_lt _ hq)
    rw [nat_cut hq,i]
    push_cast
    simp only [read_mod _ hq]
    ring
  rwa [slotOk,j] at t

end
end A366724.Junco
#print axioms A366724.Junco.phase_one
#print axioms A366724.Junco.phase_two
#print axioms A366724.Junco.live_local
end
