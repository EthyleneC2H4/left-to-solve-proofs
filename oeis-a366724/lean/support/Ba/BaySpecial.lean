import BayScalar
import ArkValuation
namespace A366724.Bay
open Elm
open A366724.Ark (no_one level acceptedUnit descent scalar_descent one_step strip_factor)

variable {P : Base} {a : Elm ℤ} {p : ℕ} [Fact p.Prime] {r t : ℤ}

theorem at_simple (h : Chart ((p:ℤ)^2) r t) (link : Linked P a)
    (s : ((r^2-412782-215*r-48*t:ℤ):ZMod p)=0)
    (w : ((3*r^2-2*r-619256:ℤ):ZMod p) ≠ 0) :
    no_one p (ev r t a)=true := by
  rcases P.simple _ _ s w with u|u
  · exact level u (h.square link.fst)
  exact level u (h.square link.snd)

theorem residue_at (g : p ∣ P.g) (u : (-(214:ZMod p)-r)=2) :
    ((ev r t P.A:ℤ):ZMod p)=2*P.v := by
  have q := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr ((Int.ofNat_dvd.mpr g).trans P.right)
  rw [Base.A,ev_alpha]
  push_cast at q ⊢
  linear_combination q+(P.v:ZMod p)*u

theorem nonresidue (g : p ∣ P.g) (u : (-(214:ZMod p)-r)=2)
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

theorem odd_obstruct (g : p ∣ P.g) (u : (-(214:ZMod p)-r)=2)
    (ban : ∀ i j : Fin p, (i.val:ZMod p) ≠ 0 → (j.val:ZMod p)^2 ≠ 2*i.val^2)
    (tp : (2:ZMod p) ≠ 0) (h : Chart ((p:ℤ)^(2*6+1)) r t) (link : Linked P a) :
    descent p 6 (ev r t a)=true := by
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

def along (p : ℕ) : ℕ → ℤ → Bool
  | 0,_ => true
  | i+1,x => if x%p=0 then decide (x%(p:ℤ)^2=0) && along p i (x/(p:ℤ)^2) else true

theorem many {x y z : ℤ} {n : ℕ} (h : (z:ZMod p) ≠ 0)
    (u : (p:ℤ)^(2*n) ∣ z*x-y^2) : along p n x=true := by
  induction n generalizing x y with
  | zero => rfl
  | succ n ih =>
    rw [along]
    split
    · next d =>
      have j := one_step h ((pow_dvd_pow _ (by omega : 2 ≤ 2*(n+1))).trans u) (Int.dvd_of_emod_eq_zero d)
      obtain ⟨⟨a,rfl⟩,b,l⟩ := j
      have w : (p:ℤ)^2 ≠ 0 := pow_ne_zero _ (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
      rw [l,Int.emod_eq_zero_of_dvd (dvd_mul_right _ _),decide_eq_true rfl,Bool.true_and,
        Int.mul_ediv_cancel_left _ w]
      apply ih (y:=a)
      rw [l,show 2*(n+1)=2+2*n by omega,pow_add,
        show z*((p:ℤ)^2*b)-(p*a)^2=(p:ℤ)^2*(z*b-a^2) by ring] at u
      exact strip_factor w u
    rfl

local instance fact5 : Fact (Nat.Prime 5) := ⟨by decide⟩
local instance fact17 : Fact (Nat.Prime 17) := ⟨by decide⟩

theorem at_five (h : Linked P a) :
    along 5 5 (ev 4632530 4107691 a)=true := by
  have v : Chart ((5:ℤ)^(2*5)) 4632530 4107691 := ⟨by decide,by decide,by decide⟩
  rcases P.simple (p:=5) 4632530 4107691 (by decide) (by decide) with k|k
  · obtain ⟨j,t⟩ := v.square h.fst
    exact many k t
  obtain ⟨j,t⟩ := v.square h.snd
  exact many k t

def smallOk (g : ℕ) (a : Elm ℤ) : Bool :=
  (if g%3=0 then descent 3 6 (ev 1453356 1288225 a) else true) &&
  along 5 5 (ev 4632530 4107691 a) && no_one 17 (ev 212 21 a)

theorem small_ok (v : Linked P a) : smallOk P.g a=true := by
  simp only [smallOk,Bool.and_eq_true]
  refine ⟨⟨?_,at_five v⟩,?_⟩
  · split
    · next h =>
      exact odd_obstruct (Nat.dvd_of_mod_eq_zero h) (by decide) (by decide +kernel) (by decide)
        ⟨by decide,by decide,by decide⟩ v
    rfl
  exact at_simple ⟨by decide,by decide,by decide⟩ v (by decide) (by decide)

end A366724.Bay
#print axioms A366724.Bay.small_ok
