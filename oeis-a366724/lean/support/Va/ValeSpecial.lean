import Mathlib.Tactic.NormNum.Prime
import ValeScalar
import ValeVal
import ArkValuation

namespace A366724.Vale
open Elm
open Ark (no_one level strip_factor one_step)
variable {p : ℕ} [Fact p.Prime] {P : Base} {a : Elm ℤ} {r t : ℤ}

theorem Base.simple (P : Base) {p : ℕ} [Fact p.Prime] (r t : ℤ)
    (s : ((r^2-2302224-435*r-768*t:ℤ):ZMod p)=0)
    (u : ((3*r^2-6*r-3453984:ℤ):ZMod p) ≠ 0) :
    ((ev r t P.A:ℤ):ZMod p) ≠ 0 ∨ ((ev r t (adj P.A):ℤ):ZMod p) ≠ 0 := by
  rw [Base.A,ev_alpha,adj_alpha]
  by_cases a : (P.u:ZMod p)=(r:ZMod p)*P.v
  · right
    have v : (P.v:ZMod p) ≠ 0 := by intro e;rw [e,mul_zero] at a;exact P.nonvanish e a
    simp only [ev]
    push_cast at *
    intro b
    apply mul_ne_zero u (pow_ne_zero 2 v)
    rw [a] at b
    linear_combination b+(P.v:ZMod p)^2*s
  left
  push_cast
  exact sub_ne_zero.mpr a


def twice (p : ℕ) (z : ℤ) :=
  no_one p z && (if z%p=0 then no_one p (z/(p:ℤ)^2) else true)

theorem second {t z w : ℤ} (h : (t:ZMod p) ≠ 0)
    (u : (p:ℤ)^4 ∣ t*z-w^2) : twice p z=true := by
  have a : (p:ℤ)^2 ∣ t*z-w^2 := (pow_dvd_pow _ (by decide : 2 ≤ 4)).trans u
  refine Bool.and_eq_true_iff.mpr ⟨level h ⟨w,a⟩,?_⟩
  split
  · next e =>
    obtain ⟨⟨b,rfl⟩,v,rfl⟩ := one_step h a (Int.dvd_of_emod_eq_zero e)
    have z : (p:ℤ)^2 ≠ 0 := pow_ne_zero _ (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
    rw [Int.mul_ediv_cancel_left _ z]
    apply level h
    refine ⟨b,?_⟩
    rw [show (p:ℤ)^4=(p:ℤ)^2*(p:ℤ)^2 by ring,
      show t*((p:ℤ)^2*v)-(p*b)^2=(p:ℤ)^2*(t*v-b^2) by ring] at u
    exact strip_factor z u
  rfl

theorem under (h : Chart ((p:ℤ)^4) r t) (link : Linked P a)
    (s : ((r^2-2302224-435*r-768*t:ℤ):ZMod p)=0)
    (w : ((3*r^2-6*r-3453984:ℤ):ZMod p) ≠ 0) :
    twice p (ev r t a)=true := by
  rcases P.simple _ _ s w with u|u
  · obtain ⟨x,f⟩ := h.square link.fst
    exact second u f
  obtain ⟨x,f⟩ := h.square link.snd
  exact second u f

theorem single (h : Chart ((p:ℤ)^2) r t) (link : Linked P a)
    (s : ((r^2-2302224-435*r-768*t:ℤ):ZMod p)=0)
    (w : ((3*r^2-6*r-3453984:ℤ):ZMod p) ≠ 0) :
    no_one p (ev r t a)=true := by
  rcases P.simple _ _ s w with u|u
  · exact level u (h.square link.fst)
  exact level u (h.square link.snd)

def allow (g : ℕ) (a : Elm ℤ) :=
  twice 11 (ev 7062 6353 a) && no_one 739 (ev 413770 433857 a) && ContentOk g a

local instance eleven : Fact (Nat.Prime 11) := ⟨by decide⟩
local instance seven : Fact (Nat.Prime 739) := ⟨by norm_num⟩

set_option maxRecDepth 9000 in
theorem must (v : Linked P a) : allow P.g a=true := by
  simp only [allow,Bool.and_eq_true]
  refine ⟨⟨?_,?_⟩,legitimate v⟩
  · exact under ⟨by decide,by decide,by decide⟩ v (by decide +kernel) (by decide +kernel)
  exact single ⟨by decide,by decide,by decide⟩ v (by decide +kernel) (by decide +kernel)

end A366724.Vale
#print axioms A366724.Vale.must
