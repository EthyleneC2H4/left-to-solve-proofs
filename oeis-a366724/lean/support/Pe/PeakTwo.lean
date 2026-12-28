import PeakBinary
import PeakBoxStep
namespace A366724.Peak.Binary
open Elm
variable {a : Elm ℤ} {P : Base}

def ok (a : Elm ℤ) := probe 2 (fst a) (snd a)

theorem valid (h : Linked P a) : ok a=true := by
  have y := image h.fst
  have u := units P
  unfold unitCondition at u
  have e := ZMod.val_intCast (n:=64) P.u
  have f := ZMod.val_intCast (n:=64) P.v
  have q : P.u%4=1 ∨ (P.u%8=2 ∧ P.v%8=1) ∨ (P.u%8=4 ∧ P.v%8=1) := by omega
  have s := ZMod.val_intCast (n:=16) (fst P.A)
  have t := ZMod.val_intCast (n:=16) (snd P.A)
  rcases q with q|q|q
  · have j : Fits (fst P.A) (snd P.A) := by
      left
      simp only [fst,snd,Base.A,alpha,A,B] at s t ⊢
      omega
    exact probe_sound j (y.narrow (by decide))
  · have j : Fits (fst P.A) (snd P.A) := by
      right;left
      simp only [fst,snd,Base.A,alpha,A,B] at s t ⊢
      omega
    exact probe_sound j (y.narrow (by decide))
  have j : Fits (↑(fst P.A/4:ℤ)) (↑(snd P.A/4:ℤ)) := by
    right;right
    have a := ZMod.val_intCast (n:=16) (fst P.A/4)
    have b := ZMod.val_intCast (n:=16) (snd P.A/4)
    simp only [fst,snd,Base.A,alpha,A,B] at a b ⊢
    omega
  have k : fst P.A=4*(fst P.A/4) ∧ snd P.A=4*(snd P.A/4) := by
    simp only [fst,snd,Base.A,alpha,A,B]
    omega
  apply probe_sound j
  apply Square.descend
  have l := y.narrow (show (4*(4^2*16):ℤ) ∣ 2^10 by decide)
  rw [k.1,k.2,show ∀ a b x y : ℤ, left (4*x) (4*y) a b=4*left x y a b by
    intros;unfold left;ring,show ∀ a b x y : ℤ, right (4*x) (4*y) a b=4*right x y a b by
    intros;unfold right;ring] at l
  exact l

end A366724.Peak.Binary
#print axioms A366724.Peak.Binary.valid
