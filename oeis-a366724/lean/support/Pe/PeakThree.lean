import PeakScalar
import ArkValuation
namespace A366724.Peak
open Elm
open A366724.Ark (descent scalar_descent acceptedUnit)
variable {p : ℕ} [Fact p.Prime] {r t : ℤ} {P : Base} {a : Elm ℤ}
theorem residue_at (g : p ∣ P.g) (u : (-(4:ZMod p)-r)=2) :
    ((ev r t P.A:ℤ):ZMod p)=2*P.v := by
  have q := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr ((Int.ofNat_dvd.mpr g).trans P.right)
  rw [Base.A,ev_alpha]
  push_cast at q ⊢
  linear_combination q+(P.v:ZMod p)*u

theorem nonresidue (g : p ∣ P.g) (u : (-(4:ZMod p)-r)=2)
    (ban : ∀ i j : Fin p, (i.val:ZMod p) ≠ 0 → (j.val:ZMod p)^2 ≠ 2*i.val^2)
    {x y : ℤ} (h : (p:ℤ) ∣ ev r t P.A*x-y^2) :
    ¬∃ j : ZMod p, j ≠ 0 ∧ (x:ZMod p)=j^2 := by
  rintro ⟨j,v,w⟩
  have r1 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h
  rw [Int.cast_sub,Int.cast_mul,residue_at g u,w,Int.cast_pow,sub_eq_zero] at r1
  obtain ⟨d,de⟩ := P.square
  have z := P.vunit g
  rw [de,Int.cast_pow] at z r1
  have i := mul_ne_zero (show (d:ZMod p) ≠ 0 from fun k ↦ z (by rw [k];ring)) v
  have l := ban ⟨((d:ZMod p)*j).val,ZMod.val_lt _⟩ ⟨(y:ZMod p).val,ZMod.val_lt _⟩
  simp only [ZMod.natCast_zmod_val] at l
  apply l i
  rw [← r1,mul_pow,mul_assoc]

theorem odd_obstruct (g : p ∣ P.g) (u : (-(4:ZMod p)-r)=2)
    (ban : ∀ i j : Fin p, (i.val:ZMod p) ≠ 0 → (j.val:ZMod p)^2 ≠ 2*i.val^2)
    (tp : (2:ZMod p) ≠ 0) (h : Chart ((p:ℤ)^(2*4+1)) r t) (link : Linked P a) :
    descent p 4 (ev r t a)=true := by
  obtain ⟨w,d⟩ := h.square link.fst
  have y : ((ev r t P.A:ℤ):ZMod p) ≠ 0 := by
    rw [residue_at g u]
    exact mul_ne_zero tp (P.vunit g)
  apply scalar_descent y _ d
  intro x b h0
  have i := nonresidue g u ban h0
  rw [acceptedUnit,decide_eq_true_eq]
  have e : ((x%p:ℤ):ZMod p)=(x:ZMod p) := ZMod.intCast_mod _ _
  constructor
  · intro v
    rw [v,Int.cast_one] at e
    exact i ⟨1,one_ne_zero,by rw [← e];ring⟩
  right
  intro v
  rw [v,Int.cast_ofNat] at e
  exact i ⟨2,tp,by rw [← e];ring⟩


def smallOk (g : ℕ) (a : Elm ℤ) :=
  if g%3=0 then descent 3 4 (ev 87 15113 a) else true

theorem small_ok (v : Linked P a) : smallOk P.g a=true := by
  rw [smallOk]
  split
  · next h =>
    exact odd_obstruct (Nat.dvd_of_mod_eq_zero h) (by decide) (by decide +kernel)
      (by decide) ⟨by decide,by decide,by decide⟩ v
  rfl

end A366724.Peak
#print axioms A366724.Peak.small_ok
