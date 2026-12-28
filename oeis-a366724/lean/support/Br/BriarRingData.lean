import BriarSieve
import Mathlib.Algebra.Ring.MinimalAxioms
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Field.ZMod
import Mathlib.RingTheory.UniqueFactorizationDomain.Nat
import Mathlib.Data.Nat.Factorization.Basic

/- BriarRing -/
section
/-! Coordinate arithmetic for Z[τ,ω], τ³-τ²-126217560 τ-1043829712404 = 0 and
    96 ω = τ²-5143 τ-84143358. -/
namespace A366724.Briar

@[ext] structure Elm (R : Type) where
  x : R
  y : R
  z : R
deriving DecidableEq

namespace Elm

variable {R S : Type} [CommRing R] [CommRing S]

def sum (a b : Elm R) : Elm R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def prod (a b : Elm R) : Elm R :=
  ⟨a.x*b.x+84143358*a.y*b.y+6366297558*(a.y*b.z+a.z*b.y)-539361953732*a.z*b.z,
   a.x*b.y+a.y*b.x+5143*a.y*b.y+162801*(a.y*b.z+a.z*b.y)+57595571*a.z*b.z,
   a.x*b.z+a.z*b.x+96*a.y*b.y-5142*(a.y*b.z+a.z*b.y)-162802*a.z*b.z⟩

set_option maxHeartbeats 1400000 in
instance : CommRing (Elm R) := by
  letI : Add (Elm R) := ⟨sum⟩
  letI : Mul (Elm R) := ⟨prod⟩
  letI : Neg (Elm R) := ⟨fun a ↦ ⟨-a.x,-a.y,-a.z⟩⟩
  letI : Zero (Elm R) := ⟨⟨0,0,0⟩⟩
  letI : One (Elm R) := ⟨⟨1,0,0⟩⟩
  apply CommRing.ofMinimalAxioms
  · intro a b c;ext <;> exact add_assoc _ _ _
  · intro a;ext <;> exact zero_add _
  · intro a;ext <;> exact neg_add_cancel _
  · intro a b c
    change prod (prod a b) c=prod a (prod b c)
    ext <;> simp only [prod] <;> ring
  · intro a b
    change prod a b=prod b a
    ext <;> simp only [prod] <;> ring
  · intro a
    change prod ⟨1,0,0⟩ a=a
    ext <;> simp [prod]
  intro a b c
  change prod a (sum b c)=sum (prod a b) (prod a c)
  ext <;> simp only [prod,sum] <;> ring

theorem mul_def (a b : Elm R) : a*b=prod a b := rfl
theorem add_def (a b : Elm R) : a+b=sum a b := rfl
theorem neg_def (a : Elm R) : -a=⟨-a.x,-a.y,-a.z⟩ := rfl
theorem zero_def : (0:Elm R)=⟨0,0,0⟩ := rfl
theorem one_def : (1:Elm R)=⟨1,0,0⟩ := rfl
theorem sub_def (a b : Elm R) : a-b=⟨a.x-b.x,a.y-b.y,a.z-b.z⟩ := by
  simp only [sub_eq_add_neg,add_def,neg_def,sum]

def emb : R →+* Elm R where
  toFun t := ⟨t,0,0⟩
  map_zero' := rfl
  map_one' := rfl
  map_add' := by intro x y;ext <;> simp [add_def,sum]
  map_mul' := by intro x y;ext <;> simp [mul_def,prod]

theorem emb_def (t : R) : emb t=⟨t,0,0⟩ := rfl
theorem emul (t : R) (a : Elm R) : emb t*a=⟨t*a.x,t*a.y,t*a.z⟩ := by
  simp [mul_def,prod,emb_def]

theorem emb_inj : Function.Injective (emb : R →+* Elm R) :=
  fun _ _ v ↦ congrArg Elm.x v

def lift (f : R →+* S) : Elm R →+* Elm S where
  toFun a := ⟨f a.x,f a.y,f a.z⟩
  map_zero' := by simp [zero_def]
  map_one' := by simp [one_def]
  map_add' := by intro a b;simp [add_def,sum]
  map_mul' := by intro a b;simp only [mul_def,prod,map_sub,map_add,map_mul,map_ofNat]

theorem lift_def (f : R →+* S) (a : Elm R) : lift f a=⟨f a.x,f a.y,f a.z⟩ := rfl
@[simp] theorem lift_emb (f : R →+* S) (a : R) : lift f (emb a)=emb (f a) := by
  simp [lift_def,emb_def]

def tau : Elm R := ⟨0,1,0⟩
def omegaE : Elm R := ⟨0,0,1⟩
def alpha (u v : R) : Elm R := ⟨u,-v,0⟩
def F (u v : R) := u^3-u^2*v-126217560*u*v^2-1043829712404*v^3

theorem split (a : Elm R) :
    a=emb a.x+emb a.y*tau+emb a.z*omegaE := by
  rw [emul,emul]
  simp [tau,omegaE,emb_def,add_def,sum]

theorem alpha_eq (u v : R) : alpha u v=emb u-emb v*tau := by
  rw [emul]
  simp [sub_def,tau,emb_def,alpha]

end Elm
end A366724.Briar
#print axioms A366724.Briar.Elm.alpha_eq
end

/- BriarNorm -/
section
namespace A366724.Briar.Elm
variable {R S : Type} [CommRing R] [CommRing S]

def tr (a : Elm R) := 3*a.x+a.y-a.z
def adj (a : Elm R) : Elm R :=
  ⟨a.x^2+a.x*a.y-a.x*a.z-42074202*a.y^2-6366465502*a.y*a.z+269652097680*a.z^2,
    -a.x*a.y+5142*a.y^2+325603*a.y*a.z+57595571*a.z^2,
    -a.x*a.z+96*a.y^2-10285*a.y*a.z-162801*a.z^2⟩
def Nm (a : Elm R) :=
  a.x^3+a.x^2*a.y-a.x^2*a.z-126217560*a.x*a.y^2-19099060618*a.x*a.y*a.z+809014051412*a.x*a.z^2+
  1043829712404*a.y^3-57123286104192*a.y^2*a.z+11430068419038554*a.y*a.z^2+
  454479208438438950*a.z^3

theorem norm_def (a : Elm ℤ) : Nm a=norm a.x a.y a.z := rfl

theorem char (a : Elm R) : a^2-emb (tr a)*a+emb (tr (adj a))=adj a := by
  rw [emul,sq]
  ext <;> simp only [mul_def,add_def,sub_def,prod,sum,tr,adj,emb_def] <;> ring

theorem mul_adj (a : Elm R) : a*adj a=emb (Nm a) := by
  ext <;> simp only [mul_def,prod,adj,Nm,emb_def] <;> ring

set_option maxHeartbeats 1800000 in
theorem adj_mul (a b : Elm R) : adj (a*b)=adj a*adj b := by
  ext <;> simp only [adj,mul_def,prod] <;> ring

theorem Nm_mul (a b : Elm R) : Nm (a*b)=Nm a*Nm b := by
  apply emb_inj
  rw [map_mul,← mul_adj,← mul_adj,← mul_adj,adj_mul]
  ring

theorem tr_square (a : Elm R) : tr (a^2)=(tr a)^2-2*tr (adj a) := by
  rw [sq]
  simp only [tr,adj,mul_def,prod]
  ring

theorem tr2_square (a : Elm R) : tr (adj (a^2))=(tr (adj a))^2-2*tr a*Nm a := by
  rw [sq,adj_mul,← sq,tr_square]
  simp only [tr,adj,Nm]
  ring

theorem Nm_square (a : Elm R) : Nm (a^2)=(Nm a)^2 := by rw [sq,Nm_mul,sq]

theorem Nm_alpha (u v : R) : Nm (alpha u v)=F u v := by
  unfold Nm alpha F
  ring

theorem adj_alpha (u v : R) : adj (alpha u v)=
    ⟨u^2-u*v-42074202*v^2,(u+5142*v)*v,96*v^2⟩ := by
  ext <;> simp only [adj,alpha] <;> ring

theorem tr_alpha (u v : R) : tr (alpha u v)=3*u-v := by unfold tr alpha;ring
theorem tr2_alpha (u v : R) : tr (adj (alpha u v))=3*u^2-2*u*v-126217560*v^2 := by
  rw [adj_alpha];unfold tr;ring

@[simp] theorem lift_Nm (f : R →+* S) (a : Elm R) : Nm (lift f a) = f (Nm a) := by
  simp only [lift_def,Nm,map_add,map_sub,map_mul,map_pow,map_ofNat]
@[simp] theorem lift_adj (f : R →+* S) (a : Elm R) : lift f (adj a)=adj (lift f a) := by
  simp only [lift_def,adj,map_add,map_sub,map_mul,map_pow,map_ofNat,map_neg]
@[simp] theorem lift_alpha (f : R →+* S) (u v : R) : lift f (alpha u v)=alpha (f u) (f v) := by
  simp only [lift_def,alpha,map_neg,map_zero]

end A366724.Briar.Elm
#print axioms A366724.Briar.Elm.adj_mul
#print axioms A366724.Briar.Elm.Nm_mul
#print axioms A366724.Briar.Elm.tr2_square
end

/- BriarTrace -/
section
namespace A366724.Briar.Elm

variable {R : Type} [CommRing R] [IsDomain R]

theorem zero_tr {a : Elm R} (z : a^2=0) : tr a=0 := by
  have u := Nm_square a
  have v := tr2_square a
  have w := tr_square a
  rw [z,show Nm (0:Elm R)=0 by simp [Nm,zero_def]] at u
  have e := eq_zero_of_pow_eq_zero u.symm
  rw [z,show tr (adj (0:Elm R))=0 by simp [tr,zero_def,adj],e,mul_zero,sub_zero] at v
  have i := eq_zero_of_pow_eq_zero v.symm
  rw [z,show tr (0:Elm R)=0 by simp [tr,zero_def],i,mul_zero,sub_zero] at w
  exact eq_zero_of_pow_eq_zero w.symm

theorem reduced (d : (2319663707528517055348:R) ≠ 0)
    {a : Elm R} (z : a^2=0) : a=0 := by
  have u := zero_tr z
  have v := zero_tr (show (tau*a)^2=0 by rw [mul_pow,z,mul_zero])
  have w := zero_tr (show (omegaE*a)^2=0 by rw [mul_pow,z,mul_zero])
  simp only [tr,tau,omegaE,mul_def,prod] at u v w
  ext <;> rw [zero_def] <;> apply mul_left_cancel₀ d
  · linear_combination 773221236369364867272*u - 1598929042206*v - 19351495738*w
  · linear_combination -1598929042206*u + 4854084308470*v + 57297181852*w
  linear_combination -19351495738*u + 57297181852*v - 757305362*w

end A366724.Briar.Elm
#print axioms A366724.Briar.Elm.reduced
end

/- BriarBase -/
section
/-! An integral presentation of a rational point on the translated cubic. -/
namespace A366724.Briar
open Elm

structure Base where
  u : ℤ
  v : ℤ
  w : ℤ
  vp : 0 < v
  wp : 0 < w
  cop : IsCoprime u v
  square : ∃ t : ℤ, v=t^2
  eqn : F u v=w^2

def Base.g (P : Base) := Int.gcd 96 (P.u+5142*P.v)
def Base.A (P : Base) := alpha P.u P.v
def Base.alt (P : Base) := P.A+adj P.A+emb (2*P.w)

theorem Base.pos (P : Base) : 0 < P.g := Int.gcd_pos_of_ne_zero_left _ (by norm_num)
theorem Base.left (P : Base) : (P.g:ℤ) ∣ 96 := Int.gcd_dvd_left _ _
theorem Base.right (P : Base) : (P.g:ℤ) ∣ P.u+5142*P.v := Int.gcd_dvd_right _ _
theorem Base.norm_A (P : Base) : Nm P.A=P.w^2 := (Nm_alpha _ _).trans P.eqn

theorem Base.nonvanish (P : Base) {p : ℕ} [Nontrivial (ZMod p)] (e : (P.v:ZMod p)=0) :
    (P.u:ZMod p) ≠ 0 := by
  intro t
  obtain ⟨a,b,h⟩ := P.cop
  have y := congrArg (Int.castRingHom (ZMod p)) h
  simp only [map_add,map_mul,map_one,Int.coe_castRingHom,t,e,mul_zero,zero_add] at y
  exact zero_ne_one y

def Block (P : Base) (a : Elm ℤ) :=
  ∃ U V : Elm ℤ, a=P.A*U^2+emb (2*P.w)*U*V+adj P.A*V^2

structure Linked (P : Base) (a : Elm ℤ) : Prop where
  fst : ∃ b, P.A*a=b^2
  snd : ∃ b, adj P.A*a=b^2
  thr : ∃ b, P.alt*a=b^2

variable {P : Base} {a : Elm ℤ}
theorem link (h : Block P a) : Linked P a := by
  obtain ⟨U,V,rfl⟩ := h
  have y : P.A*adj P.A=(emb P.w)^2 := by rw [mul_adj,P.norm_A,map_pow]
  have w : emb (2*P.w)=2*emb P.w := by rw [map_mul,map_ofNat]
  rw [w]
  refine ⟨⟨P.A*U+emb P.w*V,?_⟩,⟨emb P.w*U+adj P.A*V,?_⟩,
    ⟨P.A*U+emb P.w*V+(emb P.w*U+adj P.A*V),?_⟩⟩
  · linear_combination V^2*y
  · linear_combination U^2*y
  rw [Base.alt,w]
  linear_combination (U-V)^2*y

end A366724.Briar
#print axioms A366724.Briar.link
end

/- BriarDerivative -/
section
namespace A366724.Briar
open Elm

variable {R : Type} [CommRing R]

theorem derivative_test (u v : R) :
    9216*2319663707528517055348*v^4=
    (2271916086*u-28185295498312*v)*F u v+
    (-757305362*u^2+9395350934558*u*v+63720358446494748*v^2)*tr (adj (alpha u v)) := by
  rw [tr2_alpha]
  unfold F
  ring

theorem mixed_test (u v : R) :
    2319663707528517055348*v^2*(u+5142*v)^2=
    (-14562252925410*u-102863277347702428*v)*F u v+
    (4854084308470*u^2+34286141087797986*u*v+364762687211534494164*v^2)*tr (adj (alpha u v)) := by
  rw [tr2_alpha]
  unfold F
  ring

theorem alt_norm (u v : R) : Nm (alpha u v+adj (alpha u v))=
    tr (adj (alpha u v))^2+
    F u v*(1+F u v+(3*u-v)^2-2*tr (adj (alpha u v))-2*(3*u-v)) := by
  rw [tr2_alpha,adj_alpha]
  simp only [alpha,add_def,sum,Nm,F]
  ring

variable (P : Base) {p : ℕ} [Fact p.Prime]
def Disc (p : ℕ) := (2319663707528517055348:ZMod p) ≠ 0

theorem Base.derivative (d : Disc p) (g : ¬p ∣ P.g) (y : (P.w:ZMod p)=0) :
    tr (adj (alpha (P.u:ZMod p) P.v)) ≠ 0 := by
  have f : F (P.u:ZMod p) P.v=0 := by
    have t := congrArg (Int.castRingHom (ZMod p)) P.eqn
    simp only [F,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,y,zero_pow (by decide : 2≠0)] at t
    exact t
  have b : (P.v:ZMod p) ≠ 0 := by
    intro k
    have n := P.nonvanish k
    simp [F,k,n] at f
  intro e
  have z := derivative_test (P.u:ZMod p) P.v
  have t := mixed_test (P.u:ZMod p) P.v
  rw [f,e,mul_zero,mul_zero,add_zero] at z t
  have w : (96:ZMod p)=0 := by
    apply eq_zero_of_pow_eq_zero (n:=2)
    have l := (mul_eq_zero.mp z).resolve_right (pow_ne_zero _ b)
    rw [show (96:ZMod p)^2=9216 by ring]
    exact (mul_eq_zero.mp l).resolve_right d
  have a : ((P.u:ZMod p)+5142*P.v)=0 :=
    eq_zero_of_pow_eq_zero ((mul_eq_zero.mp t).resolve_left (mul_ne_zero d (pow_ne_zero _ b)))
  apply g
  apply Int.dvd_gcd
  · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by push_cast;exact w)
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by push_cast;exact a)

theorem Base.nonsingular (d : Disc p) (g : ¬p ∣ P.g) :
    ((Nm P.A:ℤ):ZMod p) ≠ 0 ∨ ((Nm P.alt:ℤ):ZMod p) ≠ 0 := by
  by_cases h : (P.w:ZMod p)=0
  · right
    have z := P.derivative d g h
    change (Int.castRingHom (ZMod p)) (Nm P.alt) ≠ 0
    rw [← lift_Nm,Base.alt,Base.A,map_add,map_add,lift_adj,lift_alpha,lift_emb,
      map_mul,map_ofNat]
    simp only [Int.coe_castRingHom,h,mul_zero,map_zero,add_zero,alt_norm]
    have k : F (P.u:ZMod p) P.v=0 := by
      have t := congrArg (Int.castRingHom (ZMod p)) P.eqn
      simp only [F,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,h,zero_pow (by decide : 2≠0)] at t
      exact t
    rw [k,zero_mul,add_zero]
    exact pow_ne_zero _ z
  left
  rw [P.norm_A,Int.cast_pow]
  exact pow_ne_zero _ h

end A366724.Briar
#print axioms A366724.Briar.Base.nonsingular
end

/- BriarGood -/
section
/-! At primes outside the discriminant and the common factor, a square-class
representative and its adjugate cannot have content of valuation one. -/
namespace A366724.Briar
open Elm

def clearAt (p : ℕ) (a : Elm ℤ) :=
  decide (a.x%p=0 ∧ a.y%p=0 ∧ a.z%p=0)

def keeps (p : ℕ) (a : Elm ℤ) :=
  !(clearAt p a) || clearAt (p*p) a

def passes (g : ℕ) (a : Elm ℤ) (p : ℕ) :=
  decide (g%p=0) || (keeps p a && keeps p (adj a))

variable {a b t q : Elm ℤ} {p : ℕ} {u : ℤ} {P : Base}
abbrev reduceAt (p : ℕ) := lift (Int.castRingHom (ZMod p))

theorem clear_prop (p : ℕ) (a : Elm ℤ) :
    clearAt p a=true ↔ reduceAt p a=0 := by
  simp only [clearAt,decide_eq_true_eq,reduceAt,lift_def,zero_def,Elm.mk.injEq,
    Int.coe_castRingHom,ZMod.intCast_zmod_eq_zero_iff_dvd,Int.dvd_iff_emod_eq_zero]

theorem extract (h : reduceAt p a=0) : ∃ b, a=emb (p:ℤ)*b := by
  simp only [reduceAt,lift_def,zero_def,Elm.mk.injEq,Int.coe_castRingHom,
    ZMod.intCast_zmod_eq_zero_iff_dvd] at h
  obtain ⟨⟨x,hx⟩,⟨y,hy⟩,z,hz⟩ := h
  exact ⟨⟨x,y,z⟩,by rw [emul,← hx,← hy,← hz]⟩

theorem cancel_emb (u : ℤ) (v : u ≠ 0) (h : emb u*a=emb u*b) : a=b := by
  rw [emul,emul,Elm.mk.injEq] at h
  exact Elm.ext (mul_left_cancel₀ v h.1) (mul_left_cancel₀ v h.2.1) (mul_left_cancel₀ v h.2.2)

theorem scalar_clear (p : ℕ) (a : Elm ℤ) : reduceAt p (emb (p:ℤ)*a)=0 := by
  rw [map_mul,reduceAt,lift_emb]
  have h : Int.castRingHom (ZMod p) (p:ℤ)=0 := by
    change ((p:ℤ):ZMod p)=0
    rw [Int.cast_natCast,ZMod.natCast_self]
  rw [h,map_zero,zero_mul]

variable [Fact p.Prime]

theorem unit_cancel (d : t*q=emb u) (n : (u:ZMod p) ≠ 0)
    (z : reduceAt p (t*a)=0) : reduceAt p a=0 := by
  have h : reduceAt p (emb u*a)=0 := by
    rw [← d,mul_comm t q,mul_assoc,map_mul,z,mul_zero]
  rw [map_mul,reduceAt,lift_emb,emul,zero_def,Elm.mk.injEq] at h
  simp only [Int.coe_castRingHom] at h
  apply Elm.ext
  · exact (mul_eq_zero.mp h.1).resolve_left n
  · exact (mul_eq_zero.mp h.2.1).resolve_left n
  exact (mul_eq_zero.mp h.2.2).resolve_left n

theorem preserve (D : Disc p) (d : t*q=emb u) (n : (u:ZMod p) ≠ 0)
    (r : t*a=b^2) : keeps p a=true := by
  unfold keeps
  by_cases h : clearAt p a=true
  · rw [h];simp only [Bool.not_true,Bool.false_or]
    rw [clear_prop] at h ⊢
    have y : reduceAt p b=0 := reduced D (by rw [← map_pow,← r,map_mul,h,mul_zero])
    obtain ⟨f,hf⟩ := extract h
    obtain ⟨e,he⟩ := extract y
    have k : t*f=emb (p:ℤ)*e^2 := by
      apply cancel_emb (p:ℤ) (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
      rw [mul_left_comm,← hf,r,he]
      ring
    obtain ⟨j,hj⟩ := extract (unit_cancel (a:=f) d n (by rw [k,scalar_clear]))
    rw [hf,hj,← mul_assoc,← map_mul,← Nat.cast_mul,scalar_clear]
  simp [h]

theorem retain (D : Disc p) (n : ((Nm t:ℤ):ZMod p) ≠ 0)
    (r : ∃ b, t*a=b^2) : keeps p a && keeps p (adj a) := by
  obtain ⟨b,r⟩ := r
  rw [Bool.and_eq_true]
  refine ⟨preserve D (mul_adj t) n r,?_⟩
  apply preserve D ((mul_comm _ _).trans (mul_adj t)) n (b:=adj b)
  rw [← adj_mul,r,sq,adj_mul,sq]

theorem linked_passes (h : Linked P a) (D : Disc p) : passes P.g a p=true := by
  rw [passes,Bool.or_eq_true,decide_eq_true_eq]
  by_cases g : p ∣ P.g
  · exact .inl (Nat.mod_eq_zero_of_dvd g)
  right
  rcases P.nonsingular D g with y|y
  · exact retain D y h.fst
  exact retain D y h.thr

end A366724.Briar
#print axioms A366724.Briar.linked_passes
end

/- BriarNonzero -/
section
/-! Nondegeneracy of the norm by a single irreducible reduction. -/
namespace A366724.Briar
open Elm

local instance fact7 : Fact (Nat.Prime 7) := ⟨by decide⟩

set_option maxHeartbeats 6000000 in
theorem field7 : ∀ a b : Fin 7,
    Nm (⟨a.val,b.val,1⟩ : Elm (ZMod 7)) ≠ 0 ∧
    Nm (⟨a.val,1,0⟩ : Elm (ZMod 7)) ≠ 0 := by decide +kernel

theorem Nm_emb {R : Type} [CommRing R] (r : R) : Nm (emb r)=r^3 := by
  simp [Nm,emb_def]

theorem zero7 (v : Elm (ZMod 7)) (h : Nm v=0) : v=0 := by
  have check (a b : ZMod 7) : Nm (⟨a,b,1⟩ : Elm (ZMod 7)) ≠ 0 ∧
      Nm (⟨a,1,0⟩ : Elm (ZMod 7)) ≠ 0 := by
    simpa only [ZMod.natCast_zmod_val] using field7 ⟨_,a.val_lt⟩ ⟨_,b.val_lt⟩
  have f (t : ZMod 7) : Nm (⟨t*v.x,t*v.y,t*v.z⟩ : Elm (ZMod 7))=0 := by
    rw [← emul,Nm_mul,h,mul_zero]
  have s : v.z=0 := by
    by_contra k
    have u := f (v.z)⁻¹
    rw [inv_mul_cancel₀ k] at u
    exact (check _ _).1 u
  have l : v.y=0 := by
    by_contra k
    have u := f (v.y)⁻¹
    rw [inv_mul_cancel₀ k,s,mul_zero] at u
    exact (check _ 0).2 u
  have y : v=emb v.x := Elm.ext rfl l s
  have p := Nm_emb v.x
  rw [← y,h] at p
  exact y.trans (by rw [eq_zero_of_pow_eq_zero p.symm,map_zero])

theorem descend7 {a : Elm ℤ} (h : Nm a=0) : ∃ b : Elm ℤ, a=emb 7*b ∧ Nm b=0 := by
  have t : reduceAt 7 a=0 := zero7 _ (by simp [reduceAt,h])
  obtain ⟨b,hb⟩ := extract t
  push_cast at hb
  rw [hb,Nm_mul,Nm_emb] at h
  exact ⟨b,hb,(mul_eq_zero.mp h).resolve_left (by decide)⟩

theorem vanishing {a : Elm ℤ} (h : Nm a=0) : a=0 := by
  by_cases q : a=0
  · exact q
  obtain ⟨b,hb,u⟩ := descend7 h
  exact hb.trans (by rw [vanishing u,mul_zero])
termination_by a.x.natAbs+a.y.natAbs+a.z.natAbs
decreasing_by
  rw [emul] at hb
  have t : b.x ≠ 0 ∨ b.y ≠ 0 ∨ b.z ≠ 0 := by
    by_contra! v
    exact q (by rw [hb,v.1,v.2.1,v.2.2,zero_def];norm_num)
  rw [hb]
  simp only [Int.natAbs_mul]
  norm_num
  omega

end A366724.Briar
#print axioms A366724.Briar.vanishing
end

/- BriarContent -/
section
namespace A366724.Briar
open Elm

variable (P : Base)

theorem Base.g_w : (P.g:ℤ) ∣ P.w := by
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  rw [← P.eqn]
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  rw [show F P.u P.v = (P.u+5142*P.v)^2*(P.u-10285*P.v)-
        488404*96*(P.u+5142*P.v)*P.v^2-57595571*96^2*P.v^3 by unfold F;ring,u,v]
  exact ⟨y^2*(P.u-10285*P.v)-488404*x*y*P.v^2-57595571*x^2*P.v^3,by ring⟩

theorem Base.adj_right : ∃ z : Elm ℤ, adj P.A=emb (P.g:ℤ)*z := by
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  refine ⟨⟨y*(P.u-5143*P.v)-162801*x*P.v^2,y*P.v,x*P.v^2⟩,?_⟩
  rw [A,adj_alpha,emul,Elm.mk.injEq]
  exact ⟨by linear_combination (P.u-5143*P.v)*v-162801*P.v^2*u,
    by linear_combination P.v*v,by linear_combination P.v^2*u⟩

theorem Base.shear (q : Elm ℤ) :
    (P.g:ℤ) ∣ (P.A*q).x-5142*(P.A*q).y ∧ (P.g:ℤ) ∣ (P.A*q).z := by
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  simp only [A,alpha,mul_def,prod]
  constructor
  · refine ⟨y*(q.x-5142*q.y)-x*P.v*(325603*q.y+57595571*q.z),?_⟩
    linear_combination (q.x-5142*q.y)*v-P.v*(325603*q.y+57595571*q.z)*u
  exact ⟨y*q.z-x*P.v*q.y,by linear_combination q.z*v-P.v*q.y*u⟩

variable {P} {q b : Elm ℤ}

theorem Block.content (h : Block P q) :
    (P.g:ℤ) ∣ q.x-5142*q.y ∧ (P.g:ℤ) ∣ q.z := by
  obtain ⟨u,v,rfl⟩ := h
  obtain ⟨a,t⟩ := P.adj_right
  obtain ⟨l,e⟩ := P.g_w
  obtain ⟨⟨x,z⟩,y,w⟩ := P.shear (u^2)
  let r := emb (2*l)*u*v+a*v^2
  have k : emb (2*P.w)*u*v+adj P.A*v^2=emb (P.g:ℤ)*r := by
    unfold r
    rw [t,e,map_mul,map_mul,map_mul]
    ring
  rw [add_assoc,k,emul]
  simp only [add_def,sum]
  exact ⟨⟨x+r.x-5142*r.y,by linear_combination z⟩,⟨y+r.z,by linear_combination w⟩⟩

theorem norm_square (s : P.A*q=b^2) (u : b ≠ 0) :
    ∃ z : ℕ, 0 < z ∧ Nm q=(z:ℤ)*z := by
  have e := congrArg Nm s
  rw [Nm_square,Nm_mul,P.norm_A] at e
  have y : Nm b ≠ 0 := fun h ↦ u (vanishing h)
  have d : P.w ∣ Nm b := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp ⟨_,e.symm⟩
  obtain ⟨z,r⟩ := d
  have z0 : z ≠ 0 := by intro h;rw [h,mul_zero] at r;exact y r
  refine ⟨z.natAbs,Int.natAbs_pos.mpr z0,?_⟩
  rw [Int.natCast_natAbs,← sq,sq_abs]
  apply mul_left_cancel₀ (pow_ne_zero 2 P.wp.ne')
  rw [e,r,mul_pow]

end A366724.Briar
#print axioms A366724.Briar.Block.content
#print axioms A366724.Briar.norm_square
end

/- BriarLattice -/
section
/-! An explicit rank-three sublattice of (u-vτ,w) with index g|w|. -/
namespace A366724.Briar
open Elm

def Member (P : Base) (a : Elm ℤ) := ∃ b c : Elm ℤ, a=P.A*b+emb P.w*c

variable {P : Base} {a b : Elm ℤ}

theorem Member.sum (u : Member P a) (v : Member P b) : Member P (a+b) := by
  obtain ⟨p,q,rfl⟩ := u
  obtain ⟨i,j,rfl⟩ := v
  exact ⟨p+i,q+j,by ring⟩

theorem Member.scale (u : Member P a) (q : Elm ℤ) : Member P (q*a) := by
  obtain ⟨p,r,rfl⟩ := u
  exact ⟨q*p,q*r,by ring⟩

theorem Member.produce (u : Member P b) :
    ∃ a, Block P a ∧ P.A*a=b^2 := by
  obtain ⟨x,y,rfl⟩ := u
  refine ⟨_,⟨x,y,rfl⟩,?_⟩
  rw [map_mul,map_ofNat]
  have h : P.A*adj P.A=(emb P.w)^2 := by rw [mul_adj,P.norm_A,map_pow]
  linear_combination y^2*h

theorem Base.cow (P : Base) : IsCoprime P.v P.w := by
  have b := P.cop.symm.pow_right (n:=3)
  rw [show P.u^3=P.w^2+(P.u^2+126217560*P.u*P.v+1043829712404*P.v^2)*P.v by
    rw [← P.eqn];unfold F;ring] at b
  exact b.of_add_mul_right_right.of_isCoprime_of_dvd_right (dvd_pow_self _ (by decide))

theorem Base.tau_member (P : Base) : ∃ r : ℤ, Member P (tau-emb r) := by
  obtain ⟨x,y,h⟩ := P.cow
  refine ⟨x*P.u,-emb x,emb y*tau,?_⟩
  have e := congrArg emb h
  simp only [map_one,map_mul,map_add] at e
  rw [Base.A,alpha_eq,map_mul]
  linear_combination -tau*e

theorem tau_square : (tau:Elm ℤ)^2=emb 84143358+emb 5143*tau+emb 96*omegaE := by
  rw [sq,emul,emul]
  ext <;> simp only [mul_def,prod,sum,add_def,emb_def,tau,omegaE] <;> ring

theorem omega_times : (tau:Elm ℤ)*omegaE=emb 6366297558+emb 162801*tau-emb 5142*omegaE := by
  rw [emul,emul]
  ext <;> simp only [mul_def,prod,sum,add_def,sub_def,emb_def,tau,omegaE] <;> ring

theorem Member.pair {r : ℤ} (h : Member P (tau-emb r)) :
    Member P (emb 96*omegaE-emb (r^2-5143*r-84143358)) := by
  have e := h.scale (tau+emb r-emb 5143)
  convert e using 1
  simp only [map_sub,map_pow,map_mul]
  linear_combination -tau_square

theorem Member.linear {r : ℤ} (h : Member P (tau-emb r)) :
    Member P (emb (P.u+5142*P.v)*omegaE-emb (P.v*(6366297558+162801*r))) := by
  have k : Member P (P.A*omegaE) := ⟨omegaE,0,by ring⟩
  have e := k.sum (h.scale (emb (P.v*162801)))
  convert e using 1
  rw [Base.A,alpha_eq]
  simp only [map_mul,map_add]
  linear_combination emb P.v*omega_times

theorem Member.omega_member {r : ℤ} (h : Member P (tau-emb r)) :
    ∃ s : ℤ, Member P (emb (P.g:ℤ)*omegaE-emb s) := by
  let x := Int.gcdA 96 (P.u+5142*P.v)
  let y := Int.gcdB 96 (P.u+5142*P.v)
  have e : (P.g:ℤ)=96*x+(P.u+5142*P.v)*y := Int.gcd_eq_gcd_ab _ _
  refine ⟨x*(r^2-5143*r-84143358)+y*(P.v*(6366297558+162801*r)),?_⟩
  convert (h.pair.scale (emb x)).sum (h.linear.scale (emb y)) using 1
  simp only [e,map_add,map_mul]
  ring

def vec (P : Base) (r s x y z : ℤ) : Elm ℤ := ⟨P.w*x-r*y-s*z,y,P.g*z⟩

theorem lattice (P : Base) : ∃ r s : ℤ, ∀ x y z : ℤ, Member P (vec P r s x y z) := by
  obtain ⟨r,h⟩ := P.tau_member
  obtain ⟨s,k⟩ := h.omega_member
  refine ⟨r,s,fun x y z ↦ ?_⟩
  have a : Member P (emb P.w*emb x) := ⟨0,emb x,by ring⟩
  convert (a.sum (h.scale (emb y))).sum (k.scale (emb z)) using 1
  simp only [vec,add_def,sum,sub_def,emb_def,mul_def,prod,tau,omegaE]
  ext <;> ring

end A366724.Briar
#print axioms A366724.Briar.lattice
#print axioms A366724.Briar.Member.produce
end

/- BriarScalar -/
section
/-! Scalar images of the cubic ring at simple roots. -/
namespace A366724.Briar
open Elm

def ev (r t : ℤ) (a : Elm ℤ) := a.x+r*a.y+t*a.z

structure Chart (d r t : ℤ) : Prop where
  tau : d ∣ r^2-84143358-5143*r-96*t
  mix : d ∣ r*t-6366297558-162801*r+5142*t
  aux : d ∣ t^2+539361953732-57595571*r+162802*t

variable {d r t : ℤ}

theorem Chart.mul (h : Chart d r t) (a b : Elm ℤ) :
    d ∣ ev r t a*ev r t b - ev r t (a*b) := by
  obtain ⟨u,f⟩ := h.tau
  obtain ⟨v,g⟩ := h.mix
  obtain ⟨w,k⟩ := h.aux
  refine ⟨u*a.y*b.y+v*(a.z*b.y+a.y*b.z)+w*a.z*b.z,?_⟩
  simp only [ev,mul_def,prod]
  linear_combination a.y*b.y*f+(a.z*b.y+a.y*b.z)*g+a.z*b.z*k

theorem Chart.square (h : Chart d r t) {a b : Elm ℤ} (z : ∃ c, a*b=c^2) :
    ∃ v : ℤ, d ∣ ev r t a*ev r t b-v^2 := by
  obtain ⟨c,y⟩ := z
  refine ⟨ev r t c,?_⟩
  rw [pow_two] at y
  have q := h.mul a b
  rw [y] at q
  rw [pow_two,← sub_sub_sub_cancel_right (ev r t a*ev r t b) (ev r t c*ev r t c) (ev r t (c*c))]
  exact dvd_sub q (h.mul c c)

theorem ev_alpha (r t u v : ℤ) : ev r t (alpha u v)=u-r*v := by
  unfold ev alpha
  ring

theorem Base.vunit (P : Base) {p : ℕ} [Fact p.Prime] (y : p ∣ P.g) :
    (P.v:ZMod p) ≠ 0 := by
  have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr
    ((Int.ofNat_dvd.mpr y).trans P.right)
  push_cast at a
  intro k
  rw [k,mul_zero,add_zero] at a
  exact P.nonvanish k a

end A366724.Briar
#print axioms A366724.Briar.Chart.square
end

/- BriarEven -/
section
namespace A366724.Briar
open Elm Finset

def content (a : Elm ℤ) := a.x.natAbs.gcd (a.y.natAbs.gcd a.z.natAbs)
def clean (M n : ℕ) : Bool :=
  let q := n/(n.gcd (M^96))
  if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true

theorem power_ok {n : ℕ}
    (h : ∀ p k : ℕ, p.Prime → p^(2*k+1) ∣ n → p^(2*k+2) ∣ n) :
    n.sqrt*n.sqrt=n := by
  by_cases z : n=0
  · subst n;decide
  let w := ∏ p ∈ n.primeFactors, p^(n.factorization p/2)
  have t : n=w*w := by
    unfold w
    rw [← Finset.prod_mul_distrib]
    apply (Nat.prod_primeFactors_pow_factorization z).trans
    apply Finset.prod_congr rfl
    intro p hp
    rw [← pow_add]
    congr 1
    have q := (Nat.mem_primeFactors.mp hp).1
    have s : p^n.factorization p ∣ n := Nat.ordProj_dvd n p
    have k := Nat.pow_succ_factorization_not_dvd z q
    by_contra! f
    have e : 2*(n.factorization p/2)+1=n.factorization p := by omega
    exact k (by
      have b := h p (n.factorization p/2) q (by rwa [e])
      rwa [show 2*(n.factorization p/2)+2=n.factorization p+1 by omega] at b)
  rw [t,Nat.sqrt_eq]

theorem clean_of {M n : ℕ}
    (h : ∀ p k : ℕ, p.Prime → ¬p ∣ M → p^(2*k+1) ∣ n → p^(2*k+2) ∣ n) :
    clean M n=true := by
  let d := n.gcd (M^96)
  let q := n/d
  have a : d ∣ n := Nat.gcd_dvd_left _ _
  have b : d ∣ M^96 := Nat.gcd_dvd_right _ _
  have e : d*q=n := Nat.mul_div_cancel' a
  by_cases z : q.gcd M=1
  · have c : q.Coprime M := z
    have f : q.sqrt*q.sqrt=q := by
      apply power_ok
      intro p k hp u
      have v : p ∣ q := (dvd_pow_self p (by omega : 2*k+1 ≠ 0)).trans u
      have cp := c.of_dvd_left v
      have t := h p k hp (hp.coprime_iff_not_dvd.mp cp)
        (u.trans (dvd_trans (dvd_mul_left q d) (dvd_of_eq e)))
      exact (((cp.pow_right 96).of_dvd_right b).pow_left _).dvd_of_dvd_mul_left (by rwa [e])
    change (if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true)=true
    rw [if_pos z,decide_eq_true f]
  change (if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true)=true
  rw [if_neg z]

theorem content_factor {a : Elm ℤ} {t : ℕ} :
    t ∣ content a ↔ ∃ b, a=emb (t:ℤ)*b := by
  have lemmaD (v : ℤ) : t ∣ v.natAbs ↔ (t:ℤ) ∣ v := Int.ofNat_dvd.symm.trans Int.dvd_natAbs
  rw [content,Nat.dvd_gcd_iff,Nat.dvd_gcd_iff,lemmaD,lemmaD,lemmaD]
  constructor
  · rintro ⟨⟨x,u⟩,⟨y,v⟩,⟨z,w⟩⟩
    exact ⟨⟨x,y,z⟩,by rw [emul];exact Elm.ext u v w⟩
  rintro ⟨b,rfl⟩
  rw [emul]
  exact ⟨dvd_mul_right _ _,dvd_mul_right _ _,dvd_mul_right _ _⟩

end A366724.Briar
#print axioms A366724.Briar.clean_of
#print axioms A366724.Briar.content_factor
end

/- BriarVal -/
section
namespace A366724.Briar
open Elm

variable {a t q : Elm ℤ} {u : ℤ} {p : ℕ} {P : Base}

theorem div_content (p : ℕ) (a : Elm ℤ) :
    p ∣ content a ↔ reduceAt p a=0 := by
  rw [content_factor]
  exact ⟨fun ⟨b,s⟩ ↦ s.symm ▸ scalar_clear p b,extract⟩

theorem valuation [Fact p.Prime] (D : Disc p) (d : t*q=emb u)
    (n : (u:ZMod p) ≠ 0) (r : ∃ b, t*a=b^2) (k : ℕ)
    (h : p^(2*k+1) ∣ content a) : p^(2*k+2) ∣ content a := by
  have pp := (Fact.out : p.Prime).pos
  induction k generalizing a with
  | zero =>
    obtain ⟨b,f⟩ := r
    have v := preserve D d n f
    change p^1 ∣ content a at h
    rw [pow_one] at h
    have w := (clear_prop p a).mpr ((div_content p a).mp h)
    rw [keeps,w,Bool.not_true,Bool.false_or,clear_prop] at v
    rw [show 2*0+2=2 by decide,sq,div_content]
    exact v
  | succ k ih =>
    obtain ⟨b,hb⟩ := r
    obtain ⟨r,hr⟩ := content_factor.mp h
    let c := emb ((p:ℤ)^(2*k+1))*r
    have z : a=(emb (p:ℤ))^2*c := by
      rw [hr,Nat.cast_pow,show 2*(k+1)+1=2+(2*k+1) by omega,pow_add,map_mul,map_pow,mul_assoc]
    have y : reduceAt p b=0 := by
      apply reduced D
      rw [← map_pow,← hb,z,sq,mul_assoc,map_mul,scalar_clear,mul_zero]
    obtain ⟨f,hf⟩ := extract y
    have g : t*c=f^2 := by
      apply cancel_emb ((p:ℤ)^2) (by positivity)
      rw [map_pow,mul_left_comm,← z,hb,hf,mul_pow]
    have u₁ := ih ⟨f,g⟩ (content_factor.mpr ⟨r,by rw [Nat.cast_pow]⟩)
    obtain ⟨u,e⟩ := content_factor.mp u₁
    apply content_factor.mpr
    refine ⟨u,?_⟩
    rw [z,e,Nat.cast_pow,Nat.cast_pow,show 2*(k+1)+2=2+(2*k+2) by omega,
      pow_add (p:ℤ) 2 (2*k+2),map_mul,map_pow _ _ 2, mul_assoc]

def bad (g : ℕ) := 2319663707528517055348*g

theorem ordinary {g p : ℕ} (np : ¬p ∣ bad g) : Disc p ∧ ¬p ∣ g := by
  refine ⟨?_,fun k ↦ np (dvd_mul_of_dvd_right k _)⟩
  unfold Disc
  rw [← Nat.cast_ofNat (R:=ZMod p),ne_eq,ZMod.natCast_eq_zero_iff]
  exact fun v ↦ np (dvd_mul_of_dvd_left v _)

def ContentOk (g : ℕ) (a : Elm ℤ) :=
  clean (bad g) (content a) && clean (bad g) (content (adj a))

theorem legitimate (h : Linked P a) : ContentOk P.g a=true := by
  have tool {t : Elm ℤ} {p : ℕ} [Fact p.Prime] (D : Disc p)
      (z : ((Nm t:ℤ):ZMod p) ≠ 0) (w : ∃ b, t*a=b^2) (k : ℕ) :
      (p^(2*k+1) ∣ content a → p^(2*k+2) ∣ content a) ∧
      (p^(2*k+1) ∣ content (adj a) → p^(2*k+2) ∣ content (adj a)) := by
    refine ⟨valuation D (mul_adj t) z w k,?_⟩
    obtain ⟨b,hb⟩ := w
    apply valuation D ((mul_comm (adj t) t).trans (mul_adj t)) z _ k
    exact ⟨adj b,by rw [← adj_mul,hb,sq,adj_mul,sq]⟩
  rw [ContentOk,Bool.and_eq_true]
  constructor <;> apply clean_of <;> intro p k hp x <;>
    obtain ⟨D,g⟩ := ordinary x <;> let _ : Fact p.Prime := ⟨hp⟩
  · rcases P.nonsingular D g with v|v
    · exact (tool D v h.fst k).1
    exact (tool D v h.thr k).1
  rcases P.nonsingular D g with v|v
  · exact (tool D v h.fst k).2
  exact (tool D v h.thr k).2

end A366724.Briar
#print axioms A366724.Briar.legitimate
end
