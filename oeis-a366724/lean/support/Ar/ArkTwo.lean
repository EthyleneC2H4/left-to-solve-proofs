import ArkBoxStep
namespace A366724.Ark
open Elm

theorem Base.eight (P : Base) (d : 2 ∣ P.g) : 8 ∣ P.g := by
  have y := solve512 P d
  apply Int.dvd_gcd
  · decide
  omega

theorem Base.parity (P : Base) (d : 2 ∣ P.g) : P.v%8=1 := by
  have e := P.vunit d
  have z : ¬(2:ℤ) ∣ P.v := fun v ↦ e ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by simpa using v))
  obtain ⟨t,u⟩ := P.square
  have j : P.v%8=(t%8)^2%8 := by rw [u,pow_two,pow_two,Int.mul_emod]
  have w : t%8 < 8 := Int.emod_lt_of_pos _ (by decide)
  have v : 0 ≤ t%8 := Int.emod_nonneg _ (by decide)
  generalize t%8=x at j w v
  have k : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 := by omega
  rcases k with (rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl) <;> norm_num at j <;> omega

theorem Base.odd (P : Base) (d : ¬2 ∣ P.g) : P.u%2=1 := by
  by_contra v
  exact d (Int.dvd_gcd (by decide) (by omega))

namespace Binary

variable {P : Base} {a : Elm ℤ}

theorem odd_case (d : ¬2 ∣ P.g) : Shape false (fst P.A) (snd P.A) := by
  have e := P.odd d
  have u := ZMod.val_intCast (n:=16) (fst P.A)
  have v := ZMod.val_intCast (n:=16) (snd P.A)
  change ((fst P.A:Z).val%2=1 ∧ (snd P.A:Z).val%8=0)
  simp only [fst,snd,Base.A,alpha,A,B] at *
  omega

theorem even_case (d : 2 ∣ P.g) :
    Shape true (↑(fst P.A/8:ℤ)) (↑(snd P.A/8:ℤ)) ∧ 8 ∣ fst P.A ∧ 8 ∣ snd P.A := by
  have e := P.parity d
  have j := solve512 P d
  have u := ZMod.val_intCast (n:=16) (fst P.A/8)
  have v := ZMod.val_intCast (n:=16) (snd P.A/8)
  simp only [Shape,if_true,fst,snd,Base.A,alpha,A,B] at *
  omega

def ok (g : ℕ) (a : Elm ℤ) : Bool :=
  if g%2=0 then probe true 8 (fst a/8) (snd a/8)
  else probe false 8 (fst a) (snd a)

theorem follows (h : Linked P a) (s : (P.g:ℤ) ∣ a.x-54*a.y) (t : (P.g:ℤ) ∣ a.z) :
    ok P.g a=true := by
  have w := image h.fst
  rw [ok]
  split
  · next d =>
    have q := Nat.dvd_of_mod_eq_zero d
    obtain ⟨v,e1,e2⟩ := even_case q
    have u := Int.ofNat_dvd.mpr (P.eight q)
    have e3 : (8:ℤ) ∣ fst a := by have := u.trans s;unfold fst A;omega
    have e4 : (8:ℤ) ∣ snd a := by have := u.trans t;unfold snd B;omega
    apply probe_sound v
    let r (x : ℤ) := x/8
    have m : ∀ x : ℤ, 8 ∣ x → x=8*r x := by intro x j;unfold r;omega
    have l := w.narrow (show (4*(4*(4*(4^8*16))):ℤ) ∣ 2^30 by decide)
    rw [m _ e1,m _ e2,m _ e3,m _ e4] at l
    rw [show ∀ a b x y, left (8*a) (8*b) (8*x) (8*y)=4*(4*(4*left a b x y)) by
      intros;unfold left;ring,show ∀ a b x y, right (8*a) (8*b) (8*x) (8*y)=4*(4*(4*right a b x y)) by
      intros;unfold right;ring] at l
    exact l.descend.descend.descend
  next d =>
    exact probe_sound (odd_case (fun p ↦ d (Nat.mod_eq_zero_of_dvd p)))
      (w.narrow (by decide))

end Binary
end A366724.Ark
#print axioms A366724.Ark.Binary.follows
