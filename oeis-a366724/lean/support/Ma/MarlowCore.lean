import AuraAnalysis
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.IntervalCases
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Push
import Mathlib.Algebra.Field.ZMod

/- MarlowPoint -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}

def knots (r : ℕ) (M : Finset ℕ) := insert 1 (insert r M)

structure Plan (p n r : ℕ) (M : Finset ℕ) : Prop where
  length : 1 ≤ n
  prime : p.Prime
  high : 13 ≤ p
  step : 1<r
  unit : ¬ p ∣ r
  off : (r:ZMod p)^2 ≠ 1
  count : M.card=n
  mult : ∀ x ∈ M, p ∣ x
  free : ∀ x ∈ M, ((x/p:ℕ):ZMod p) ≠ 0
  spread : ∀ x ∈ M, ∀ y ∈ M, x≠y →
    ((x/p:ℕ):ZMod p)^2 ≠ ((y/p:ℕ):ZMod p)^2

namespace Plan
variable (z : Plan p n r M)
include z

theorem un : ¬p ∣ 1 := fun e ↦ z.prime.ne_one (Nat.dvd_one.mp e)

theorem first : 1 ∉ M := fun h ↦ z.un (z.mult _ h)

theorem second : r ∉ M := fun h ↦ z.unit (z.mult _ h)

theorem clean : 1 ∉ insert r M :=
  fun h ↦ (mem_insert.mp h).elim z.step.ne z.first

theorem size : (knots r M).card=n+2 := by
  rw [knots,card_insert_of_notMem z.clean,card_insert_of_notMem z.second,z.count]

theorem pos (h : x ∈ knots r M) : 0<x := by
  rcases mem_insert.mp h with f|h
  · omega
  rcases mem_insert.mp h with f|h
  · have := z.step;omega
  exact Nat.pos_of_ne_zero fun i ↦ z.free x h (by rw [i];simp)

theorem erase (h : x ∈ M) :
    (knots r M).erase x=insert 1 (insert r (M.erase x)) := by
  have w : x≠r := fun e ↦ z.second (e ▸ h)
  have v : x≠1 := fun e ↦ z.first (e ▸ h)
  ext t
  simp only [knots,mem_erase,mem_insert]
  constructor
  · rintro ⟨u,d|d|d⟩
    · exact .inl d
    · exact .inr (.inl d)
    exact .inr (.inr ⟨u,d⟩)
  rintro (rfl|rfl|⟨u,q⟩)
  · exact ⟨v.symm,.inl rfl⟩
  · exact ⟨w.symm,.inr (.inl rfl)⟩
  exact ⟨u,.inr (.inr q)⟩

end Plan

end
end A366724.Marlow
#print axioms A366724.Marlow.Plan.size
#print axioms A366724.Marlow.Plan.pos
#print axioms A366724.Marlow.Plan.erase
end

/- MarlowClear -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}

def delta (p x y : ℕ) : ℤ :=
  if p∣x ∧ p∣y then ((x/p:ℕ):ℤ)^2-((y/p:ℕ):ℤ)^2
  else (x:ℤ)^2-(y:ℤ)^2

def den (p : ℕ) (S : Finset ℕ) (x : ℕ) : ℤ :=
  ∏ y ∈ S.erase x, delta p x y

def plain (S : Finset ℕ) (x : ℕ) : ℤ :=
  ∏ y ∈ S.erase x, ((x:ℤ)^2-(y:ℤ)^2)

def num (p n x : ℕ) : ℤ :=
  if p∣x then (p:ℤ)*((x/p:ℕ):ℤ)^(2*n-1) else (x:ℤ)^(2*n-1)

def weight (p n : ℕ) (S : Finset ℕ) (x : ℕ) : ℤ :=
  num p n x * ∏ y ∈ S.erase x, den p S y

theorem bridge (a : p ∣ x) (b : p ∣ y) :
    (x:ℤ)^2-(y:ℤ)^2=(p:ℤ)^2*delta p x y := by
  have u : ((x/p:ℕ):ℤ)*p=x := by exact_mod_cast Nat.div_mul_cancel a
  have v : ((y/p:ℕ):ℤ)*p=y := by exact_mod_cast Nat.div_mul_cancel b
  rw [delta,if_pos ⟨a,b⟩,mul_sub,mul_comm ((p:ℤ)^2),mul_comm ((p:ℤ)^2),
    ← mul_pow,← mul_pow,u,v]

variable (z : Plan p n r M)
include z

theorem portion (h : x∈M) :
    plain (knots r M) x=((p:ℤ)^2)^(n-1)*den p (knots r M) x := by
  have i : r ∉ M.erase x := fun k ↦ z.second (mem_of_mem_erase k)
  have j : 1 ∉ insert r (M.erase x) := by
    intro e
    rcases mem_insert.mp e with e|e
    · exact z.step.ne e
    exact z.first (mem_of_mem_erase e)
  have t : (∏ y ∈ M.erase x, ((x:ℤ)^2-(y:ℤ)^2)) =
      ((p:ℤ)^2)^(n-1)*∏ y ∈ M.erase x, delta p x y := by
    rw [show n-1=(M.erase x).card by rw [card_erase_of_mem h,z.count],
      ← prod_const,← prod_mul_distrib]
    exact prod_congr rfl (fun y l ↦ bridge (z.mult _ h) (z.mult _ (mem_of_mem_erase l)))
  rw [plain,den,z.erase h,prod_insert j,prod_insert i,prod_insert j,prod_insert i,t,
    show delta p x 1=(x:ℤ)^2-(1:ℕ)^2 by
      rw [delta,if_neg (fun e ↦ z.un e.2)],
    show delta p x r=(x:ℤ)^2-(r:ℤ)^2 by rw [delta,if_neg (fun e ↦ z.unit e.2)]]
  ring

theorem numerator (h : x∈knots r M) :
    num p n x * plain (knots r M) x=(x:ℤ)^(2*n-1)*den p (knots r M) x := by
  by_cases g : p∣x
  · have u : x∈M := by
      rcases mem_insert.mp h with rfl|h
      · exact (z.un g).elim
      rcases mem_insert.mp h with rfl|h
      · exact (z.unit g).elim
      exact h
    have t : ((x/p:ℕ):ℤ)*p=x := by exact_mod_cast Nat.div_mul_cancel g
    have e : (x:ℤ)^(2*n-1)=((x/p:ℕ):ℤ)^(2*n-1)*((p:ℤ)^2)^(n-1)*p := by
      rw [mul_assoc,← pow_mul,← pow_succ,show 2*(n-1)+1=2*n-1 by have := z.length;omega,← mul_pow,t]
    rw [num,if_pos g,portion z u,e]
    ring
  have e : den p (knots r M) x=plain (knots r M) x :=
    prod_congr rfl (fun _ _ ↦ by rw [delta,if_neg (fun h ↦ g h.1)])
  rw [num,if_neg g,e]

theorem clear (h : x∈knots r M) :
    weight p n (knots r M) x*plain (knots r M) x=
      (x:ℤ)^(2*n-1)*∏ y ∈ knots r M, den p (knots r M) y := by
  rw [weight,mul_right_comm,numerator z h,
    ← mul_prod_erase (knots r M) _ h,mul_assoc]

end
end A366724.Marlow
#print axioms A366724.Marlow.bridge
#print axioms A366724.Marlow.portion
#print axioms A366724.Marlow.numerator
#print axioms A366724.Marlow.clear
end

/- MarlowAnnihilate -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {w Y D E U : ℝ} {F f g : ℕ → ℝ}

open Polynomial

def applySum {R : Type} [CommRing R] (p n : ℕ) (S : Finset ℕ) (f : ℕ → R) :=
  ∑ i ∈ S, (weight p n S i:R) * f i

def node (w : ℝ) (i : ℕ) := w/(i:ℝ)^2
def basis (w : ℝ) (k i : ℕ) := (i:ℝ)*node w i^k

theorem diff_sum (p n : ℕ) (S : Finset ℕ) :
    applySum p n S (fun i ↦ f i-g i)=applySum p n S f-applySum p n S g := by
  simp only [applySum,mul_sub,sum_sub_distrib]

theorem scale_sum (p n : ℕ) (S : Finset ℕ) :
    applySum p n S (fun i ↦ w*f i)=w*applySum p n S f := by
  simp only [applySum,Finset.mul_sum]
  exact sum_congr rfl (fun i _ ↦ mul_left_comm _ _ _)

theorem coordinate : Set.InjOn (fun i : ℕ ↦ (i:ℝ)^2) (S:Set ℕ) := by
  intro a _ b _ h
  change (a:ℝ)^2=(b:ℝ)^2 at h
  have e : a^2=b^2 := by exact_mod_cast h
  exact (Nat.pow_left_injective (by decide : 2≠0)) e

theorem nonzero (S : Finset ℕ) (x : ℕ) :
    (∏ j ∈ S.erase x, ((x:ℝ)^2-j^2)) ≠ 0 := by
  apply prod_ne_zero_iff.mpr
  intro j g
  have h := (mem_erase.mp g).1
  exact sub_ne_zero.mpr (fun t ↦ h (Nat.pow_left_injective (by decide : 2≠0)
    (by exact_mod_cast t.symm)))

theorem lag (h : S.card=n+2) (v : k ≤ n) :
    ∑ x ∈ S, ((x:ℝ)^2)^(n-k)/(∏ j ∈ S.erase x, ((x:ℝ)^2-j^2))=0 := by
  have l : (X^(n-k) : ℝ[X]).degree < S.card := by
    rw [degree_X_pow];norm_cast;omega
  have y := Lagrange.coeff_eq_sum (s:=S) coordinate l
  rw [coeff_X_pow,if_neg (by omega)] at y
  simpa only [eval_X_pow] using y.symm

variable (z : Plan p n r M)
include z

theorem node_value (x : ℕ) (h : x∈knots r M) (w : ℝ) (v : k≤n) :
    (x:ℝ)^(2*n-1)*basis w k x=w^k*((x:ℝ)^2)^(n-k) := by
  have g : (x:ℝ) ≠ 0 := by exact_mod_cast (z.pos h).ne'
  have u := z.length
  unfold basis node
  rw [div_pow,← mul_assoc,← pow_succ,show 2*n-1+1=2*n by omega,
    ← pow_mul,← pow_mul,show 2*n=2*(n-k)+2*k by omega,pow_add]
  field_simp

theorem vanishes (w : ℝ) (h : k ≤ n) :
    applySum p n (knots r M) (basis w k)=0 := by
  let S := knots r M
  let B : ℝ := (∏ y ∈ S, den p S y:ℤ)
  have coeff (x : ℕ) (hx : x∈S) :
      (weight p n S x:ℝ)*basis w k x=
      (B*w^k)*(((x:ℝ)^2)^(n-k)/(∏ j ∈ S.erase x, ((x:ℝ)^2-j^2))) := by
    have u : (weight p n S x:ℝ)*(plain S x:ℝ)=(x:ℝ)^(2*n-1)*B := by
      unfold B S
      exact_mod_cast clear z hx
    unfold plain at u
    push_cast at u
    rw [← mul_div_assoc,eq_div_iff (nonzero S x)]
    rw [mul_right_comm,u,mul_right_comm,mul_assoc B]
    linear_combination B*node_value z x hx w h
  rw [applySum,show knots r M=S from rfl]
  rw [sum_congr rfl coeff,← Finset.mul_sum,lag z.size h,mul_zero]

end
end A366724.Marlow
#print axioms A366724.Marlow.coordinate
#print axioms A366724.Marlow.nonzero
#print axioms A366724.Marlow.lag
#print axioms A366724.Marlow.node_value
#print axioms A366724.Marlow.vanishes
end

/- MarlowResidue -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable (z : Plan p n r M)
include z

omit z in
theorem oddside (a : ¬p ∣ x) (b : p ∣ y) :
    (delta p x y:ZMod p)=(x:ZMod p)^2 := by
  rw [delta,if_neg (fun h ↦ a h.1)]
  push_cast
  rw [(ZMod.natCast_eq_zero_iff _ _).mpr b];ring

theorem outside (a : ¬ p ∣ x) :
    ∏ y ∈ M, (delta p x y:ZMod p)=(x:ZMod p)^(2*n) := by
  have s := prod_congr (s₁:=M) (s₂:=M) rfl (fun y h ↦ oddside a (z.mult y h))
  rw [s,prod_const,z.count,pow_mul]

theorem den_left : (den p (knots r M) 1:ZMod p) = 1-(r:ZMod p)^2 := by
  rw [den,knots,erase_insert z.clean,prod_insert z.second]
  push_cast
  rw [outside z z.un,delta,if_neg (fun h ↦ z.un h.1)]
  push_cast
  ring

theorem den_right :
    (den p (knots r M) r:ZMod p)=((r:ZMod p)^2-1)*(r:ZMod p)^(2*n) := by
  have d : (knots r M).erase r=insert 1 M := by
    ext t
    simp only [knots,mem_erase,mem_insert]
    have q := z.step
    have k := z.second
    constructor
    · rintro ⟨a,b|b|b⟩
      · exact .inl b
      · contradiction
      exact .inr b
    rintro (rfl|h)
    · exact ⟨q.ne,.inl rfl⟩
    exact ⟨fun o ↦ k (o ▸ h),.inr (.inr h)⟩
  rw [den,d,prod_insert z.first]
  push_cast
  rw [outside z z.unit,delta,if_neg (fun h ↦ z.unit h.1)]
  push_cast
  ring

theorem den_middle (h : x∈M) : (den p (knots r M) x:ZMod p) ≠ 0 := by
  let _ : Fact p.Prime := ⟨z.prime⟩
  rw [den]
  push_cast
  apply prod_ne_zero_iff.mpr
  intro y c
  rw [z.erase h] at c
  by_cases d : p ∣ y
  · have u : y ∈ M.erase x := by
      rcases mem_insert.mp c with rfl|c
      · exact (z.un d).elim
      rcases mem_insert.mp c with rfl|g
      · exact (z.unit d).elim
      exact g
    obtain ⟨a,b⟩ := mem_erase.mp u
    rw [delta,if_pos ⟨z.mult _ h,d⟩]
    simp only [Int.cast_sub,Int.cast_pow,Int.cast_natCast]
    exact sub_ne_zero.mpr (z.spread x h y b a.symm)
  rw [delta,if_neg (fun l ↦ d l.2)]
  push_cast
  rw [(ZMod.natCast_eq_zero_iff _ _).mpr (z.mult _ h),zero_pow (by decide : 2≠0),zero_sub]
  exact neg_ne_zero.mpr (pow_ne_zero _ (mt (ZMod.natCast_eq_zero_iff _ _).mp d))

end
end A366724.Marlow
#print axioms A366724.Marlow.outside
#print axioms A366724.Marlow.den_left
#print axioms A366724.Marlow.den_right
#print axioms A366724.Marlow.den_middle
end

/- MarlowNonzero -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable (z : Plan p n r M)
include z

theorem erase_r : (knots r M).erase r=insert 1 M := by
  ext t
  simp only [knots,mem_erase,mem_insert]
  have q := z.step
  have k := z.second
  constructor
  · rintro ⟨a,b|b|b⟩
    · exact .inl b
    · contradiction
    exact .inr b
  rintro (rfl|h)
  · exact ⟨q.ne,.inl rfl⟩
  exact ⟨fun o ↦ k (o ▸ h),.inr (.inr h)⟩

theorem left :
    (weight p n (knots r M) 1:ZMod p)=
      ((r:ZMod p)^2-1)*(r:ZMod p)^(2*n)*
        ∏ x ∈ M, (den p (knots r M) x:ZMod p) := by
  have e : (knots r M).erase 1=insert r M := erase_insert z.clean
  rw [weight,num,if_neg z.un,e,prod_insert z.second]
  simp only [Int.cast_mul,Int.cast_prod,
    Nat.cast_one,one_pow,one_mul,den_right z]

theorem right :
    (weight p n (knots r M) r:ZMod p)=
      (r:ZMod p)^(2*n-1)*((1-(r:ZMod p)^2)*
        ∏ x ∈ M, (den p (knots r M) x:ZMod p)) := by
  rw [weight,num,if_neg z.unit,erase_r z,prod_insert z.first]
  simp only [Int.cast_mul,Int.cast_prod,Int.cast_pow,Int.cast_natCast,den_left z]

theorem indivisible {G : ℕ → ℤ} (h : (r:ZMod p)*G 1 ≠ (G r:ZMod p)) :
    applySum p n (knots r M) G ≠ 0 := by
  let _ : Fact p.Prime := ⟨z.prime⟩
  intro e
  have a : (∑ x ∈ knots r M, (weight p n (knots r M) x:ZMod p)*(G x:ZMod p))=0 := by
    have t := congrArg (Int.castRingHom (ZMod p)) e
    simpa only [applySum,map_sum,map_mul,map_zero,Int.coe_castRingHom,Int.cast_id] using t
  have b : (∑ x ∈ M, (weight p n (knots r M) x:ZMod p)*(G x:ZMod p))=0 := by
    apply sum_eq_zero
    intro x g
    rw [weight,num,if_pos (z.mult _ g)]
    simp only [Int.cast_mul,Int.cast_natCast,ZMod.natCast_self,zero_mul]
  have i : (∏ x ∈ M, (den p (knots r M) x:ZMod p)) ≠ 0 :=
    prod_ne_zero_iff.mpr fun _ q ↦ den_middle z q
  have y : (r:ZMod p) ≠ 0 := mt (ZMod.natCast_eq_zero_iff _ _).mp z.unit
  have k : (r:ZMod p)^(2*n)=(r:ZMod p)^(2*n-1)*r := by
    rw [← pow_succ,show 2*n-1+1=2*n by have := z.length;omega]
  change (∑ x ∈ insert 1 (insert r M), (weight p n (knots r M) x:ZMod p)*(G x:ZMod p))=0 at a
  rw [sum_insert z.clean,sum_insert z.second,b,add_zero,left z,right z,k] at a
  apply mul_ne_zero (mul_ne_zero (mul_ne_zero i (sub_ne_zero.mpr z.off))
    (pow_ne_zero (2*n-1) y)) (sub_ne_zero.mpr h)
  linear_combination a

end
end A366724.Marlow
#print axioms A366724.Marlow.left
#print axioms A366724.Marlow.right
#print axioms A366724.Marlow.indivisible
end

/- MarlowMass -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {w Y D E U : ℝ} {F f g : ℕ → ℝ}
variable {L : ℕ}

def toll (n L : ℕ) := L^(2*(n+2)^2)

structure Room (p n r L : ℕ) (M : Finset ℕ) : Prop extends Plan p n r M where
  scale : p ≤ L
  many : n+2 ≤ L
  cap : ∀ x ∈ knots r M, x ≤ L

theorem delta_le (h : x≤L) (g : y≤L) :
    |(delta p x y:ℝ)| ≤ (L:ℝ)^2 := by
  have u : 0 ≤ ((x/p:ℕ):ℝ) := by positivity
  have a : ((x/p:ℕ):ℝ) ≤ L := by exact_mod_cast (Nat.div_le_self x p).trans h
  have b : ((y/p:ℕ):ℝ) ≤ L := by exact_mod_cast (Nat.div_le_self y p).trans g
  unfold delta
  split <;> simp only [Int.cast_sub,Int.cast_pow,Int.cast_natCast] <;>
    rw [abs_le] <;> constructor
  · linarith only [sq_nonneg ((x/p:ℕ):ℝ),pow_le_pow_left₀ (by positivity) b 2]
  · linarith only [sq_nonneg ((y/p:ℕ):ℝ),pow_le_pow_left₀ u a 2]
  · linarith only [sq_nonneg (x:ℝ),pow_le_pow_left₀ (by positivity)
      (show (y:ℝ)≤L by exact_mod_cast g) 2]
  linarith only [sq_nonneg (y:ℝ),pow_le_pow_left₀ (by positivity)
    (show (x:ℝ)≤L by exact_mod_cast h) 2]

namespace Room
variable (z : Room p n r L M)
include z

theorem one : (1:ℝ) ≤ L := by
  have t := z.many
  exact_mod_cast (show 1 ≤ L by omega)

theorem bottom (h : x∈knots r M) :
    |(den p (knots r M) x:ℝ)| ≤ ((L:ℝ)^2)^(n+1) := by
  rw [den,Int.cast_prod,Finset.abs_prod,← show ((knots r M).erase x).card=n+1 by
    rw [card_erase_of_mem h,z.size];omega,← prod_const]
  exact prod_le_prod (fun _ _ ↦ abs_nonneg _) fun y g ↦
    delta_le (z.cap _ h) (z.cap _ (mem_of_mem_erase g))

theorem top (h : x∈knots r M) : |(num p n x:ℝ)| ≤ (L:ℝ)^(2*n) := by
  have k := z.one
  have f : (x:ℝ) ≤ L := by exact_mod_cast z.cap _ h
  rw [num]
  split
  · simp only [Int.cast_mul,Int.cast_pow,Int.cast_natCast,abs_of_nonneg (by positivity :
      0 ≤ (p:ℝ)*((x/p:ℕ):ℝ)^(2*n-1))]
    have l : (p:ℝ) ≤ L := by exact_mod_cast z.scale
    have u : ((x/p:ℕ):ℝ) ≤ L := by exact_mod_cast (Nat.div_le_self x p).trans (z.cap _ h)
    apply (mul_le_mul l (pow_le_pow_left₀ (by positivity) u (2*n-1))
      (by positivity) (by positivity)).trans
    rw [← pow_succ',show 2*n-1+1=2*n by have := z.length;omega]
  simp only [Int.cast_pow,Int.cast_natCast,abs_of_nonneg (by positivity :
    0 ≤ (x:ℝ)^(2*n-1))]
  exact (pow_le_pow_left₀ (by positivity) f _).trans (pow_le_pow_right₀ k (by omega))

theorem item (h : x∈knots r M) :
    |(weight p n (knots r M) x:ℝ)| ≤ (L:ℝ)^(2*n)*(((L:ℝ)^2)^(n+1))^(n+1) := by
  rw [weight,Int.cast_mul,abs_mul,Int.cast_prod,Finset.abs_prod]
  apply mul_le_mul (z.top h) _ (by positivity) (by positivity)
  have b : ((knots r M).erase x).card=n+1 := by rw [card_erase_of_mem h,z.size];omega
  exact (prod_le_prod (fun _ _ ↦ abs_nonneg _) fun y u ↦
    z.bottom (mem_of_mem_erase u)).trans (by rw [prod_const,b])

theorem mass : (∑ x ∈ knots r M, |(weight p n (knots r M) x:ℝ)|) ≤ toll n L := by
  apply (sum_le_sum (fun x h ↦ z.item h)).trans
  rw [sum_const,nsmul_eq_mul,z.size]
  have a : (((n+2:ℕ):ℝ)) ≤ L := by exact_mod_cast z.many
  apply (mul_le_mul_of_nonneg_right a (by positivity)).trans
  rw [← pow_mul,← pow_mul,← pow_add,← pow_succ',toll,Nat.cast_pow]
  exact pow_le_pow_right₀ z.one (by nlinarith)

theorem bound (h : ∀ i ∈ knots r M, |f i| ≤ Y) :
    |applySum p n (knots r M) f| ≤ (toll n L:ℝ)*Y := by
  have i : 1 ∈ knots r M := mem_insert_self _ _
  have y := (abs_nonneg _).trans (h _ i)
  apply (abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right z.mass y)
  rw [Finset.sum_mul]
  apply sum_le_sum
  intro x m
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (h _ m) (abs_nonneg _)

end Room

end
end A366724.Marlow
#print axioms A366724.Marlow.delta_le
#print axioms A366724.Marlow.Room.mass
#print axioms A366724.Marlow.Room.bound
end

/- MarlowMoments -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {w Y D E U : ℝ} {F f g : ℕ → ℝ}
variable {L : ℕ} {G : ℕ → ℤ}

def term (w : ℝ) (f : ℕ → ℝ) (k j i : ℕ) := (i:ℝ)*node w i^k*f i^j

def Expansion (S : Finset ℕ) (w : ℝ) (f : ℕ → ℝ) :=
  ∀ i ∈ S, 0 ≤ 1+f i ∧ (1+f i)^2=1+node w i

theorem little (h : Expansion S w f) (u : i∈S) :
    |f i| ≤ |node w i| := by
  obtain ⟨a,b⟩ := h i u
  have t : node w i=(2+f i)*f i := by linarith only [b]
  rw [t,abs_mul]
  apply le_mul_of_one_le_left (abs_nonneg _)
  exact le_trans (by linarith only [a]) (le_abs_self _)

theorem tail (h : Expansion S w f) (u : i∈S) (y : 0 < i) (e : k+j=n+1) :
    |term w f k j i| ≤ |w|^(n+1) := by
  have a : (1:ℝ) ≤ i := by exact_mod_cast y
  have t : (0:ℝ) < i := by linarith
  unfold term
  rw [abs_mul,abs_mul,abs_of_pos t,abs_pow,abs_pow]
  calc
    _ ≤ (i:ℝ)* |node w i|^k* |node w i|^j :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (little h u) j) (by positivity)
    _ = (i:ℝ)* |node w i|^(n+1) := by rw [mul_assoc,← pow_add,e]
    _ ≤ _ := by
      rw [node,abs_div,abs_of_pos (by positivity : (0:ℝ)<(i:ℝ)^2),div_pow,
        ← mul_div_assoc,div_le_iff₀ (by positivity),mul_comm (i:ℝ)]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      rw [← pow_mul]
      exact le_self_pow₀ a (by omega)

theorem twice (h : Expansion S w f) (p n k j : ℕ) :
    2*applySum p n S (term w f k (j+1)) =
      applySum p n S (term w f (k+1) j)-applySum p n S (term w f k (j+2)) := by
  rw [← scale_sum,← diff_sum]
  apply sum_congr rfl
  intro i t
  apply congrArg (fun b ↦ (weight p n S i:ℝ)*b)
  unfold term
  linear_combination (i:ℝ)*node w i^k*f i^j*(h i t).2

namespace Room

theorem control (z : Room p n r L M) (h : Expansion (knots r M) w f)
    (k j : ℕ) (e : k+j ≤ n+1) :
    |applySum p n (knots r M) (term w f k j)| ≤ (toll n L:ℝ)* |w|^(n+1) := by
  rcases eq_or_lt_of_le e with a|a
  · exact z.bound (fun i t ↦ tail h t (z.pos t) a)
  cases j with
  | zero =>
    have q : term w f k 0=basis w k := by funext i;simp [term,basis]
    rw [q,vanishes z.toPlan w (by omega),abs_zero]
    positivity
  | succ j =>
    have a₁ := control z h (k+1) j (by omega)
    have a₂ := control z h k (j+2) (by omega)
    have u := abs_sub (applySum p n (knots r M) (term w f (k+1) j))
      (applySum p n (knots r M) (term w f k (j+2)))
    rw [← twice h,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at u
    linarith only [u,a₁,a₂]
termination_by (n+1-(k+j),j)
decreasing_by all_goals omega

theorem exact_root (z : Room p n r L M) (h : Expansion (knots r M) w f) (a : 0 ≤ Y) :
    |applySum p n (knots r M) (fun i ↦ Y*((i:ℝ)*(1+f i)))| ≤
      (toll n L:ℝ)*Y* |w|^(n+1) := by
  have l : (fun i : ℕ ↦ (i:ℝ)*(1+f i))=fun i ↦
      term w f 0 1 i - (-1)*basis w 0 i := by
    funext i;simp only [term,basis,pow_zero,pow_one];ring
  rw [scale_sum,l,diff_sum,scale_sum,vanishes z.toPlan w (Nat.zero_le _),
    mul_zero,sub_zero,abs_mul,abs_of_nonneg a]
  rw [mul_comm (toll n L:ℝ),mul_assoc]
  exact mul_le_mul_of_nonneg_left (z.control h 0 1 (by omega)) a

end Room

end
end A366724.Marlow
#print axioms A366724.Marlow.tail
#print axioms A366724.Marlow.twice
#print axioms A366724.Marlow.Room.control
#print axioms A366724.Marlow.Room.exact_root
end

/- MarlowCompare -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {w Y D E U : ℝ} {F f g : ℕ → ℝ}
variable {L : ℕ} {G : ℕ → ℤ}

namespace Room
variable (z : Room p n r L M)
include z

theorem center (hy : 0<Y) (u : ∀ i ∈ knots r M, 0 ≤ F i)
    (v : ∀ i ∈ knots r M, F i^2=Y^2*(i:ℝ)^2+D) :
    |applySum p n (knots r M) F| ≤ toll n L*Y*(|D|/Y^2)^(n+1) := by
  let f (i : ℕ) := F i/(Y*i)-1
  have eq (i : ℕ) : 1+f i=F i/(Y*i) := by unfold f;ring
  have t : Expansion (knots r M) (D/Y^2) f := by
    intro i h
    have g : (0:ℝ) < i := by exact_mod_cast z.pos h
    rw [eq]
    refine ⟨div_nonneg (u _ h) (by positivity),?_⟩
    rw [div_pow,v _ h,node]
    field_simp
  have l := z.exact_root t hy.le
  rw [abs_div,abs_of_nonneg (sq_nonneg Y)] at l
  have m : applySum p n (knots r M) (fun i ↦ Y*((i:ℝ)*(1+f i))) =
      applySum p n (knots r M) F := by
    apply sum_congr rfl
    intro i h
    have g : (0:ℝ) < i := by exact_mod_cast z.pos h
    dsimp only
    rw [eq]
    field_simp
  rwa [m] at l

theorem integer (h : (r:ZMod p)*G 1 ≠ (G r:ZMod p)) :
    1 ≤ |applySum p n (knots r M) (fun i ↦ (G i:ℝ))| := by
  have t := Int.one_le_abs (indivisible z.toPlan h)
  have w : ((applySum p n (knots r M) G:ℤ):ℝ)=applySum p n (knots r M) (fun i ↦ (G i:ℝ)) := by
    simp only [applySum,Int.cast_sum,Int.cast_mul,Int.cast_id]
  rw [← w]
  exact_mod_cast t

theorem compare (hy : 0<Y) (u : ∀ i ∈ knots r M, 0 ≤ F i)
    (v : ∀ i ∈ knots r M, F i^2=Y^2*(i:ℝ)^2+D)
    (h : (r:ZMod p)*G 1 ≠ (G r:ZMod p)) (s : 2* |D| ≤ Y^2)
    (a : ∀ i ∈ knots r M, 0 ≤ (G i:ℝ) ∧ (G i:ℝ)^2 ≤ F i^2 ∧ F i^2 ≤ (G i:ℝ)^2+E) :
    1 ≤ toll n L*Y*(|D|/Y^2)^(n+1)+toll n L*(2*E/Y) := by
  let B (i : ℕ) := (G i:ℝ)
  have f : ∀ i ∈ knots r M, |F i-B i| ≤ 2*E/Y := by
    intro i l
    obtain ⟨w,b,c⟩ := a i l
    have g : Y ≤ 2*F i := Aura.lower (i:=1) (y:=Y) (D:=D) (z.pos l) (u i l)
      (by rw [pow_one];exact v _ l) s
    exact Aura.cost_bound hy (u i l) g w b c
  have t := z.bound (f:=fun i ↦ F i-B i) f
  rw [diff_sum] at t
  have m := abs_sub (applySum p n (knots r M) F)
    (applySum p n (knots r M) F-applySum p n (knots r M) B)
  rw [sub_sub_cancel] at m
  exact (z.integer h).trans (m.trans (add_le_add (z.center hy u v) t))

theorem criterion {X H : ℝ} (xp : 1 ≤ X) (l : 1 ≤ H) (hy : 0<Y)
    (u : ∀ i ∈ knots r M, 0 ≤ F i)
    (v : ∀ i ∈ knots r M, F i^2=Y^2*(i:ℝ)^2+D)
    (a : ∀ i ∈ knots r M, 0 ≤ (G i:ℝ) ∧ (G i:ℝ)^2 ≤ F i^2 ∧ F i^2 ≤ (G i:ℝ)^2+E*X)
    (h : (r:ZMod p)*G 1 ≠ (G r:ZMod p))
    (b : X^4 ≤ H*(Y^2+|D|)) :
    X ≤ 8*H*toll n L*E ∨ X^(4*n+2) ≤ (4*H)^(2*n+2)*2*toll n L* |D|^(n+1) := by
  rcases le_total (2* |D|) (Y^2) with q|q
  · exact Aura.near xp l hy b q (z.compare hy u v h q a)
  have w : (1:ℝ) ≤ toll n L := by rw [toll,Nat.cast_pow];exact one_le_pow₀ z.one
  exact .inr (Aura.distant xp l w b q)

end Room

end
end A366724.Marlow
#print axioms A366724.Marlow.Room.center
#print axioms A366724.Marlow.Room.integer
#print axioms A366724.Marlow.Room.compare
#print axioms A366724.Marlow.Room.criterion
end

/- MarlowChoose -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}

def Avoid (p : ℕ) := ∀ x : ZMod p, x^2≠29

def Good (p : ℕ) (G : ℕ → ℤ) :=
  ∀ i, ∃ a : ZMod p, a^2=4*(G i:ZMod p)+29

variable {G : ℕ → ℤ}

theorem small_cast (l : 0<a) (r : a<p) : (a:ZMod p)≠0 := by
  intro h
  exact r.not_ge (Nat.le_of_dvd l ((ZMod.natCast_eq_zero_iff _ _).mp h))

theorem forbid (hp : p.Prime) (c : Avoid p) (e : Good p G) (j i : ℕ)
    (t : (j:ZMod p)≠0) :
    4*(G i:ZMod p)≠((j:ZMod p)^2-1)*29 := by
  let _ : Fact p.Prime := ⟨hp⟩
  intro f
  obtain ⟨a,w⟩ := e i
  apply c (a/j)
  rw [div_pow,div_eq_iff (pow_ne_zero _ t)]
  linear_combination w+f

theorem pick (hp : p.Prime) (l : 13 ≤ p) (c : Avoid p) (e : Good p G) :
    ∃ s : ZMod p, s≠0 ∧ s^2≠1 ∧ ∀ i, s*G 1 ≠ (G i:ZMod p) := by
  let _ : Fact p.Prime := ⟨hp⟩
  have small (k : ℕ) (v : 0<k) (w : k≤11) := small_cast (p:=p) v (by omega)
  have r (k : ℕ) (v : 0<k) (w : k≤11) : (k:ZMod p) ≠ 0 := small k v w
  have t₂ : (2:ZMod p)≠0 := by exact_mod_cast (r 2 (by decide) (by decide))
  have t₃ : (3:ZMod p)≠0 := by exact_mod_cast (r 3 (by decide) (by decide))
  have t₄ : (4:ZMod p)≠0 := by exact_mod_cast (r 4 (by decide) (by decide))
  have t₅ : (5:ZMod p)≠0 := by exact_mod_cast (r 5 (by decide) (by decide))
  have t₈ : (8:ZMod p)≠0 := by exact_mod_cast (r 8 (by decide) (by decide))
  have t₁ : (11:ZMod p)≠0 := by exact_mod_cast (r 11 (by decide) (by decide))
  have t : (29:ZMod p)≠0 := fun h ↦ c 0 (by rw [h,zero_pow (by decide : 2≠0)])
  have u : (G 1:ZMod p)≠0 := by
    intro h
    obtain ⟨a,b⟩ := e 1
    exact c a (by rw [h,mul_zero,zero_add] at b;exact b)
  let D : ZMod p := 4*G 1
  have d : D ≠ 0 := mul_ne_zero t₄ u
  by_cases z : ((3:ZMod p)*29/D)^2=1
  · refine ⟨8*29/D,div_ne_zero (mul_ne_zero t₈ t) d,?_,?_⟩
    · intro y
      rw [div_pow,div_eq_iff (pow_ne_zero _ d)] at y z
      apply mul_ne_zero (mul_ne_zero t₅ t₁) (pow_ne_zero 2 t)
      linear_combination y-z
    intro i g
    rw [div_mul_eq_mul_div,div_eq_iff d] at g
    unfold D at g
    apply forbid hp c e 3 i (by simpa only [Nat.cast_ofNat] using t₃)
    apply mul_right_cancel₀ u
    linear_combination -g
  refine ⟨3*29/D,div_ne_zero (mul_ne_zero t₃ t) d,z,?_⟩
  intro i g
  rw [div_mul_eq_mul_div,div_eq_iff d] at g
  unfold D at g
  apply forbid hp c e 2 i (by simpa only [Nat.cast_ofNat] using t₂)
  apply mul_right_cancel₀ u
  linear_combination -g

end
end A366724.Marlow
#print axioms A366724.Marlow.forbid
#print axioms A366724.Marlow.pick
end

/- MarlowNodes -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {G : ℕ → ℤ}

def slot (co : p.Coprime q) (i : ℕ) : ℕ :=
  (Nat.chineseRemainder (co.pow_left 2) (p*(i+1)) 1).val

theorem freq (h : 0<p) (g : 0<q) (co : p.Coprime q) (i : ℕ) :
    slot co i < p^2*q ∧ slot co i ≡ 1 [MOD q] ∧
    p∣slot co i ∧ (((slot co i/p:ℕ):ZMod p))=((i+1:ℕ):ZMod p) := by
  let r := Nat.chineseRemainder (co.pow_left 2) (p*(i+1)) 1
  have b : slot co i ≡ p*(i+1) [MOD p^2] := r.property.1
  have a : p ∣ slot co i := (b.dvd_iff (dvd_pow_self _ (by decide))).mpr (dvd_mul_right _ _)
  refine ⟨Nat.chineseRemainder_lt_mul _ _ _ (by positivity) g.ne',r.property.2,a,?_⟩
  apply (ZMod.natCast_eq_natCast_iff _ _ _).mpr
  apply Nat.ModEq.mul_left_cancel' h.ne'
  rw [Nat.mul_div_cancel' a,← pow_two]
  exact b

theorem apart (hp : p.Prime) (c : 2*n<p) (u : i<n) (v : j<n)
    (h : ((i+1:ℕ):ZMod p)^2=((j+1:ℕ):ZMod p)^2) : i=j := by
  let _ : Fact p.Prime := ⟨hp⟩
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with a|a
  · have t := (ZMod.natCast_eq_natCast_iff _ _ _).mp a
    have y := t.eq_of_lt_of_lt (by omega) (by omega)
    omega
  have g : ((i+1+(j+1):ℕ):ZMod p)=0 := by
    rw [Nat.cast_add,a,neg_add_cancel]
  exact (small_cast (by omega : 0 < i+1+(j+1)) (by omega : i+1+(j+1)<p) g).elim

theorem sample (hp : p.Prime) (pp : 13 ≤ p) (k : 0<q) (co : p.Coprime q)
    (hn : 1 ≤ n) (c : 2*n<p) (d : Avoid p) (w : Good p G) :
    ∃ r M, Room p n r (p^2*q) M ∧
      (∀ x ∈ knots r M, x ≡ 1 [MOD q]) ∧ (r:ZMod p)*G 1 ≠ (G r:ZMod p) := by
  let _ : Fact p.Prime := ⟨hp⟩
  obtain ⟨s,s₀,s₁,s₂⟩ := pick hp pp d w
  let r := (Nat.chineseRemainder co s.val 1).val
  let M := (range n).image (slot co)
  have y : (r:ZMod p)=s := by
    rw [← ZMod.natCast_zmod_val s]
    exact (ZMod.natCast_eq_natCast_iff _ _ _).mpr (Nat.chineseRemainder co s.val 1).property.1
  have a : ¬ p∣r := mt (ZMod.natCast_eq_zero_iff r p).mpr (by rw [y];exact s₀)
  have b : (r:ZMod p)^2 ≠ 1 := by rwa [y]
  have j : 1<r := by
    by_contra! h
    rcases show r=0 ∨ r=1 by omega with h|h
    · exact a (by rw [h];simp)
    exact b (by rw [h];simp)
  have o : p ≤ p^2*q := (le_self_pow₀ (by omega : 1 ≤ p) (by decide : 2≠0)).trans
    (le_mul_of_one_le_right (Nat.zero_le _) k)
  have t : r < p*q := Nat.chineseRemainder_lt_mul co s.val 1 hp.ne_zero k.ne'
  have b₀ (i) := freq hp.pos k co i
  have h₀ : n+2 ≤ p^2*q := by omega
  have y₀ : M.card=n := by
    unfold M
    rw [card_image_of_injOn,card_range]
    intro i f j g e
    have e₁ := (b₀ i).2.2.2
    rw [e,(b₀ j).2.2.2] at e₁
    exact apart hp c (mem_range.mp f) (mem_range.mp g) (by rw [e₁])
  refine ⟨r,M,⟨⟨hn,hp,pp,j,a,b,y₀,?_,?_,?_⟩,o,h₀,?_⟩,?_,?_⟩
  · intro x m
    obtain ⟨i,_,rfl⟩ := mem_image.mp m
    exact (b₀ i).2.2.1
  · intro x m
    obtain ⟨i,u,rfl⟩ := mem_image.mp m
    have q := mem_range.mp u
    rw [(b₀ i).2.2.2]
    exact small_cast (by omega) (by omega)
  · intro x f y g l
    obtain ⟨i,u,rfl⟩ := mem_image.mp f
    obtain ⟨j,v,rfl⟩ := mem_image.mp g
    rw [(b₀ i).2.2.2,(b₀ j).2.2.2]
    exact fun e ↦ l (congrArg (slot co) (apart hp c (mem_range.mp u) (mem_range.mp v) e))
  · intro x m
    rcases mem_insert.mp m with e|m
    · omega
    rcases mem_insert.mp m with rfl|m
    · exact t.le.trans (Nat.mul_le_mul_right _ (le_self_pow₀ (by omega) (by decide : 2≠0)))
    obtain ⟨i,_,rfl⟩ := mem_image.mp m
    exact (b₀ i).1.le
  · intro x m
    rcases mem_insert.mp m with rfl|m
    · exact Nat.ModEq.refl _
    rcases mem_insert.mp m with rfl|m
    · exact (Nat.chineseRemainder co s.val 1).property.2
    obtain ⟨i,_,rfl⟩ := mem_image.mp m
    exact (b₀ i).2.1
  rw [y]
  exact s₂ r

end
end A366724.Marlow
#print axioms A366724.Marlow.freq
#print axioms A366724.Marlow.apart
#print axioms A366724.Marlow.sample
end

/- MarlowGrowth -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {L N K Z v : ℕ}

theorem six (u : 64 ≤ i) : ((i+1)^2)^3 ≤ 2^(i-1) := by
  rw [← pow_mul]
  induction i,u using Nat.le_induction with
  | base => decide
  | succ i u ih =>
    have f : 65*(i+1+1) ≤ 66*(i+1) := by omega
    have k := Nat.pow_le_pow_left f 6
    rw [mul_pow,mul_pow] at k
    apply Nat.le_of_mul_le_mul_left _ (by decide : 0<65^6)
    simp only [show i+1-1=i-1+1 by omega,pow_succ 2]
    change 65^6*(i+1+1)^6 ≤ 65^6*(2^(i-1)*2)
    change (i+1)^6 ≤ _ at ih
    linarith only [k,ih,Nat.zero_le (2^(i-1))]

theorem exponent (h : 13≤p) (l : p^4 ≤ v+1) :
    (v+1)^(3*p^2) < (2:ℕ)^v := by
  let i := (v+1)/p^2
  have g : 169 ≤ p^2 := (by decide : 169 ≤ 13^2).trans (Nat.pow_le_pow_left h 2)
  have y : 0 < p^2 := by omega
  have k : p^2 ≤ i := (Nat.le_div_iff_mul_le y).mpr (by rw [← pow_add];exact l)
  have b : v+1 ≤ (i+1)^2 := by
    have a := Nat.lt_mul_div_succ (v+1) y
    change v+1<p^2*(i+1) at a
    exact a.le.trans (by rw [pow_two (i+1)];gcongr;omega)
  have a₁ := (Nat.pow_le_pow_left b 3).trans (six (by omega))
  have a₂ := Nat.pow_le_pow_left a₁ (p^2)
  rw [← pow_mul,← pow_mul] at a₂
  apply lt_of_le_of_lt a₂
  apply pow_lt_pow_right₀ (by decide)
  have s : (i-1)*p^2+p^2=i*p^2 := by rw [← Nat.succ_mul];congr;omega
  have y₁ : i*p^2 ≤ v+1 := Nat.div_mul_le_self _ _
  omega

theorem large (h : 13 ≤ p) (u : 2*n<p) (l : p^4 ≤ N)
    (k : 2^(N-1) ≤ K) (v : L≤N) :
    8*N^3*toll n L*(24*N^2)<K ∧
    (4*N^3)^(2*n+2)*2*toll n L*24^(n+1) ≤ K := by
  have g : 192 ≤ N := (by decide : 192 ≤ 13^4).trans ((Nat.pow_le_pow_left h 4).trans l)
  have v₁ : N^(3*p^2)<K := by
    have c := exponent (v:=N-1) h (by rwa [Nat.sub_add_cancel (by omega : 1 ≤ N)])
    rw [Nat.sub_add_cancel (by omega : 1 ≤ N)] at c
    exact c.trans_le k
  have d : 2*(n+2)^2+9*n+10 ≤ 3*p^2 := by
    have q := Nat.pow_le_pow_left (by omega : 2*n+1 ≤ p) 2
    nlinarith
  have f : toll n L ≤ N^(2*(n+2)^2) := Nat.pow_le_pow_left v _
  constructor
  · apply lt_of_le_of_lt _ v₁
    calc
      _ = 192*N^5*toll n L := by ring
      _ ≤ N*N^5*N^(2*(n+2)^2) := by gcongr
      _ ≤ _ := by rw [← pow_succ',← pow_add];exact Nat.pow_le_pow_right (by omega) (by omega)
  apply le_trans _ v₁.le
  have e : 4*N^3 ≤ N^4 := by rw [show N^4=N*N^3 by ring];gcongr;omega
  calc
    _ ≤ (N^4)^(2*n+2)*N*N^(2*(n+2)^2)*N^(n+1) := by gcongr <;> omega
    _ ≤ _ := by
      rw [← pow_mul,← pow_succ,← pow_add,← pow_add]
      exact Nat.pow_le_pow_right (by omega) (by omega)

end
end A366724.Marlow
#print axioms A366724.Marlow.six
#print axioms A366724.Marlow.exponent
#print axioms A366724.Marlow.large
end

/- MarlowScale -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {p n r x y a b d q i j k : ℕ} {S M : Finset ℕ}
variable {w Y D E U : ℝ} {F f g : ℕ → ℝ}
variable {L : ℕ} {G : ℕ → ℤ}

variable {N K Z : ℕ}
theorem finite_bound (h : Room p n r L M) (u : 2*n<p) (l : p^4 ≤ N)
    (k : 2^(N-1) ≤ K) (v : L ≤ N) (hy : 0<Y)
    (a : ∀ i ∈ knots r M, 0 ≤ F i)
    (b : ∀ i ∈ knots r M, F i^2=Y^2*(i:ℝ)^2+D)
    (e : ∀ i ∈ knots r M, 0 ≤ (G i:ℝ) ∧ (G i:ℝ)^2 ≤ F i^2 ∧
      F i^2 ≤ (G i:ℝ)^2+24*(N:ℝ)^2*K)
    (w : (r:ZMod p)*G 1 ≠ (G r:ZMod p))
    (m : (K:ℝ)^4 ≤ (N:ℝ)^3*(Y^2+|D|)) (d : |D| ≤ 24*Z) :
    K^(4*n+1) ≤ Z^(n+1) := by
  have kp : 0<K := lt_of_lt_of_le (by positivity) k
  have hp := h.high
  have np : 0<N := lt_of_lt_of_le (by positivity) l
  have vp : (1:ℝ) ≤ N := by exact_mod_cast np
  obtain ⟨g,j⟩ := large hp u l k v
  have g₀ : 8*(N:ℝ)^3*(toll n L:ℝ)*(24*(N:ℝ)^2)<K := by exact_mod_cast g
  have j₀ : (4*(N:ℝ)^3)^(2*n+2)*2*(toll n L:ℝ)*24^(n+1) ≤ K := by exact_mod_cast j
  have y := h.criterion (X:=K) (by exact_mod_cast kp : (1:ℝ) ≤ K)
    (one_le_pow₀ vp) hy a b e w m
  have f := y.resolve_left g₀.not_ge
  have z : (K:ℝ)^(4*n+2) ≤ K*(Z:ℝ)^(n+1) := by
    refine f.trans ?_
    apply le_trans _ (mul_le_mul_of_nonneg_right j₀ (by positivity : (0:ℝ) ≤ (Z:ℝ)^(n+1)))
    rw [mul_assoc (_*(toll n L:ℝ)) _ ((Z:ℝ)^(n+1)),← mul_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) d _) (by positivity)
  rw [show 4*n+2=4*n+1+1 by omega,pow_succ'] at z
  exact_mod_cast le_of_mul_le_mul_left z (by exact_mod_cast kp : (0:ℝ) < K)

theorem ratio (hp : p.Prime) (pp : 13 ≤ p) (k : 0<q) (co : p.Coprime q)
    (hn : 1 ≤ n) (c : 2*n<p) (d : Avoid p) (w : Good p G)
    (l : p^4 ≤ N) (kp : 2^(N-1) ≤ K) (v : p^2*q ≤ N) (hy : 0<Y)
    (terms : ∀ i, 0 < i → i ≤ p^2*q → i ≡ 1 [MOD q] →
      0 ≤ F i ∧ F i^2=Y^2*(i:ℝ)^2+D ∧ 0 ≤ (G i:ℝ) ∧
      (G i:ℝ)^2 ≤ F i^2 ∧ F i^2 ≤ (G i:ℝ)^2+24*(N:ℝ)^2*K)
    (m : (K:ℝ)^4 ≤ (N:ℝ)^3*(Y^2+|D|)) (b : |D| ≤ 24*Z) :
    K^(4*n+1) ≤ Z^(n+1) := by
  obtain ⟨r,M,z,g,a⟩ := sample hp pp k co hn c d w
  have all (i : ℕ) (u : i ∈ knots r M) :=
    terms i (z.pos u) (z.cap i u) (g i u)
  exact finite_bound z c l kp v hy
    (fun i h ↦ (all i h).1) (fun i h ↦ (all i h).2.1) (fun i h ↦ (all i h).2.2) a m b

end
end A366724.Marlow
#print axioms A366724.Marlow.finite_bound
#print axioms A366724.Marlow.ratio
end
