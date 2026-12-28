import OrchidThread

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

structure Invariant (p f g l r : Poly) : Prop where
  rule : Rule f g l r
  prime : Prime p
  x : 0 < dx p
  y : 0 < dy p
  div : p ∣ cross p f g

variable {p f g l r A B C D : Poly}

theorem Invariant.cancel (h : Invariant p f g l r) {z : Poly} (u : p ∣ py p^2*z) :
    p ∣ z :=
  (h.prime.dvd_mul.mp u).resolve_left fun v ↦ miss_py h.y (h.prime.dvd_of_dvd_pow v)

theorem Invariant.key (h : Invariant p f g l r) : p ∣ brace p f l r := by
  have q : p ∣ 2*px p*brace p f l r := by
    rw [brace_id h.rule]
    exact dvd_sub (dvd_mul_of_dvd_right (moves h.div) _) (dvd_mul_of_dvd_right h.div _)
  apply (h.prime.dvd_mul.mp q).resolve_left
  intro z
  have m := (h.prime.dvd_mul.mp z).resolve_right (miss_px h.x)
  apply h.prime.not_dvd_one
  have e : (2:Poly) * Polynomial.C (Polynomial.C (1/2:ℚ))=1 := by
    have t := congrArg (fun a : ℚ ↦ (Polynomial.C (Polynomial.C a) : Poly))
      (by norm_num : (2:ℚ)*(1/2)=1)
    simpa only [map_mul,map_ofNat,map_one] using t
  rw [← e]
  exact dvd_mul_of_dvd_left m _

theorem Invariant.turn (h : Invariant p f g l r) (u : p ∣ evenRel p f A B) :
    p ∣ oddRel p (toLeft g r A B) (toRight f l A B) := by
  apply h.cancel
  rw [turn_id h.rule]
  exact dvd_sub (dvd_add (dvd_sub (dvd_mul_of_dvd_right (moves u) _)
    (dvd_mul_of_dvd_right u _)) (dvd_mul_of_dvd_left h.key _))
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right h.div _) _)

theorem Invariant.back (h : Invariant p f g l r) (u : p ∣ oddRel p C D) :
    p ∣ evenRel p f (toBase f g l r C D) (toPair C D) := by
  apply h.cancel
  rw [back_id]
  exact dvd_sub (dvd_add (dvd_add (dvd_mul_of_dvd_right (moves u) _)
    (dvd_mul_of_dvd_right u _)) (dvd_mul_of_dvd_left h.key _))
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right h.div _) _)

theorem Invariant.base {R : Type} [CommRing R] [IsDomain R] (h : Invariant p f g l r)
    (u : p ∣ evenRel p f A B) (z : Poly →+* R) (t : z p=0) (q : z f=0) : z A=0 := by
  have e : p ∣ A^2-f*g*B^2 := by
    apply h.cancel
    rw [recover_id]
    exact dvd_add (dvd_mul_of_dvd_right u _) (dvd_mul_of_dvd_right h.div _)
  have := map_dvd z e
  simpa [t,q] using this

end
end A366724.Orchid
#print axioms A366724.Orchid.Invariant.key
#print axioms A366724.Orchid.Invariant.turn
#print axioms A366724.Orchid.Invariant.back
#print axioms A366724.Orchid.Invariant.base
