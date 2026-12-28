import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Analysis.Analytic.Order
import Grove01

/- RindRows -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

abbrev Basis := Fin 6 → ℝ
abbrev Row := Fin 6 → ℤ

def value (z : Basis) (r : Row) := ∑ i, r i*z i
def amount (r : Row) : ℝ := ∑ i, |(r i:ℝ)|

structure Cost (z : Basis) (x H : ℝ) : Prop where
  bound : 0 ≤ H
  act : ∀ i, ∃ r : Row, x*z i=value z r ∧ amount r ≤ H

variable {z : Basis} {x y K H : ℝ}

theorem Cost.weak (h : Cost z x H) (e : H ≤ K) : Cost z x K := by
  refine ⟨h.bound.trans e,?_⟩
  intro i
  obtain ⟨r,t,p⟩ := h.act i
  exact ⟨r,t,p.trans e⟩

theorem integer (z : Basis) (n : ℤ) : Cost z n |(n:ℝ)| := by
  refine ⟨abs_nonneg _,fun i ↦ ⟨fun j ↦ if i=j then n else 0,?_,?_⟩⟩
  · simp [value,ite_mul]
  unfold amount
  rw [sum_eq_single i]
  · simp
  · intro j _ n
    simp [Ne.symm n]
  simp

theorem Cost.plus (h : Cost z x H) (g : Cost z y K) : Cost z (x+y) (H+K) := by
  refine ⟨add_nonneg h.bound g.bound,?_⟩
  intro i
  obtain ⟨r,a,b⟩ := h.act i
  obtain ⟨s,c,d⟩ := g.act i
  refine ⟨r+s,?_,le_trans ?_ (add_le_add b d)⟩
  · rw [add_mul,a,c]
    simp only [value,Pi.add_apply,Int.cast_add,add_mul,Finset.sum_add_distrib]
  unfold amount
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j _
  rw [Pi.add_apply,Int.cast_add]
  exact abs_add_le _ _

theorem Cost.minus (h : Cost z x H) : Cost z (-x) H := by
  refine ⟨h.bound,?_⟩
  intro i
  obtain ⟨r,a,b⟩ := h.act i
  exact ⟨-r,by rw [neg_mul,a];simp [value],by simpa [amount] using b⟩

theorem Cost.diff (h : Cost z x H) (g : Cost z y K) : Cost z (x-y) (H+K) := by
  rw [sub_eq_add_neg]
  exact h.plus g.minus

theorem Cost.times (h : Cost z x H) (g : Cost z y K) : Cost z (x*y) (H*K) := by
  choose u v w using g.act
  refine ⟨mul_nonneg h.bound g.bound,?_⟩
  intro i
  obtain ⟨r,p,q⟩ := h.act i
  let s := fun k ↦ ∑ j, r j*u j k
  refine ⟨s,?_,?_⟩
  · rw [mul_comm x y,mul_assoc,p,value,value]
    simp only [s,Int.cast_sum,Int.cast_mul,sum_mul,mul_sum,mul_assoc]
    rw [Finset.sum_comm (f:=fun k j ↦ (r j:ℝ)*(u j k*z k))]
    apply sum_congr rfl
    intro j _
    rw [mul_left_comm,v,value,mul_sum]
  calc
    amount s ≤ ∑ k, ∑ j, |(r j:ℝ)| * |(u j k:ℝ)| := by
      unfold amount
      apply sum_le_sum
      intro k _
      unfold s
      simp only [Int.cast_sum,Int.cast_mul,← abs_mul]
      exact abs_sum_le_sum_abs _ _
    _ = ∑ j, |(r j:ℝ)| * amount (u j) := by
      rw [sum_comm];simp only [amount,mul_sum]
    _ ≤ ∑ j, |(r j:ℝ)| * K := sum_le_sum fun j _ ↦
      mul_le_mul_of_nonneg_left (w j) (abs_nonneg _)
    _ = amount r*K := (sum_mul _ _ _).symm
    _ ≤ H*K := mul_le_mul_of_nonneg_right q g.bound

end
end A366724.GroveRind
#print axioms A366724.GroveRind.integer
#print axioms A366724.GroveRind.Cost.plus
#print axioms A366724.GroveRind.Cost.times
end

/- RindSmall -/
section
namespace A366724.GroveRind
open Finset
noncomputable section
variable {z : Basis} {x y K H : ℝ}

theorem free_zero (z : Basis) : Cost z 0 0 := by simpa using integer z 0
theorem free_one (z : Basis) : Cost z 1 1 := by simpa using integer z 1

theorem Cost.pow (h : Cost z x H) (n : ℕ) : Cost z (x^n) (H^n) := by
  induction n with
  | zero => rw [pow_zero,pow_zero];exact free_one _
  | succ n ih => rw [pow_succ,pow_succ];exact ih.times h

theorem Cost.size (h : Cost z x H) (e : z 0=1) : |x| ≤ H := by
  obtain ⟨i,_,m⟩ := exists_max_image univ (fun i ↦ |z i|) ⟨0,mem_univ _⟩
  have p : 0 < |z i| := by
    have u := m 0 (mem_univ _)
    rw [e,abs_one] at u
    exact zero_lt_one.trans_le u
  obtain ⟨r,f,g⟩ := h.act i
  apply le_of_mul_le_mul_right _ p
  rw [← abs_mul,f]
  unfold value
  apply (abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right g p.le)
  rw [amount,sum_mul]
  apply sum_le_sum
  intro j _
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (m j (mem_univ _)) (abs_nonneg _)

def ground (i : Fin 6) : ℝ := if i=0 then 1 else 0

theorem Cost.whole (h : Cost ground x H) : ∃ t : ℤ, x=t := by
  obtain ⟨r,e,_⟩ := h.act 0
  exact ⟨r 0,by simpa [ground,value,mul_ite] using e⟩

theorem Cost.times_nat (h : Cost z x H) (m : ℕ) : Cost z (m*x) (m*H) := by
  have p : Cost z (m:ℝ) m := by simpa using integer z m
  exact p.times h

theorem Cost.sum {ι : Type} [DecidableEq ι] (s : Finset ι)
    (f g : ι → ℝ) (h : ∀ i ∈ s, Cost z (f i) (g i)) : Cost z (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  induction s using Finset.induction_on with
  | empty => simp [free_zero]
  | @insert a s e ih =>
    rw [sum_insert e,sum_insert e]
    exact (h a (mem_insert_self a s)).plus (ih (fun i r ↦ h i (mem_insert_of_mem r)))

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Cost.size
#print axioms A366724.GroveRind.Cost.whole
#print axioms A366724.GroveRind.Cost.sum
end

/- MyrtleCircle -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section

open Real
theorem circle {p : Polynomial ℂ} {u : ℝ} (s : 1 ≤ u)
    (h : ∀ z : ℂ, ‖z‖=1 → ‖p.eval z‖ ≤ u) : p.mahlerMeasure ≤ u := by
  by_cases n : p=0
  · rw [n,mahlerMeasure_zero];exact zero_le_one.trans s
  rw [mahlerMeasure,if_pos n,← Real.le_log_iff_exp_le (lt_of_lt_of_le zero_lt_one s),
    logMahlerMeasure_def]
  apply circleAverage_mono_on_of_le_circle
  · exact (analyticOnNhd_id.aeval_polynomial p).meromorphicOn.circleIntegrable_log_norm
  intro z r
  have e : ‖z‖=1 := by simpa using r
  rcases eq_zero_or_norm_pos (p.eval z) with k|k
  · rw [k,norm_zero,log_zero];exact log_nonneg s
  exact Real.log_le_log k (h z e)

theorem size_coeff (n : ℕ) (p : Polynomial ℂ) :
    ‖p.coeff n‖ ≤ 2^p.natDegree*p.mahlerMeasure := by
  apply (p.norm_coeff_le_choose_mul_mahlerMeasure n).trans
  apply mul_le_mul_of_nonneg_right _ p.mahlerMeasure_nonneg
  exact_mod_cast Nat.choose_le_two_pow p.natDegree n

theorem bound_pair (i j : ℕ) (p q : Polynomial ℂ) :
    ‖p.coeff i*q.coeff j‖ ≤ 2^(p.natDegree+q.natDegree)*(p*q).mahlerMeasure := by
  rw [norm_mul,mahlerMeasure_mul,pow_add]
  apply (mul_le_mul (size_coeff i p) (size_coeff j q) (norm_nonneg _)
    (mul_nonneg (by positivity) p.mahlerMeasure_nonneg)).trans
  exact le_of_eq (by ring)

theorem upper {p : Polynomial ℂ} {U : ℝ} {d : ℕ} (h : p.natDegree ≤ d)
    (u : 0 ≤ U) (k : ∀ i, ‖p.coeff i‖ ≤ U) : p.mahlerMeasure ≤ (d+1:ℝ)*U := by
  apply p.mahlerMeasure_le_sum_norm_coeff.trans
  unfold Polynomial.sum
  have r := Finset.sum_le_card_nsmul p.support (fun i ↦ ‖p.coeff i‖) U (fun i _ ↦ k i)
  rw [nsmul_eq_mul] at r
  apply r.trans
  apply mul_le_mul_of_nonneg_right _ u
  have m : p.support.card ≤ d+1 := by
    have s := Finset.card_le_card (supp_subset_range_natDegree_succ (p:=p))
    rw [Finset.card_range] at s
    omega
  exact_mod_cast m

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.circle
#print axioms A366724.GroveMyrtle.bound_pair
#print axioms A366724.GroveMyrtle.upper
end

/- RindChar -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open Matrix Polynomial
open scoped Matrix
abbrev Six (R : Type) := Matrix (Fin 6) (Fin 6) R

theorem elem {f : Row} {H : ℝ} (h : amount f ≤ H) (i : Fin 6) : |(f i:ℝ)| ≤ H := by
  apply le_trans _ h
  exact single_le_sum (f:=fun j ↦ |(f j:ℝ)|) (fun _ _ ↦ abs_nonneg _) (mem_univ i)

theorem Cost.eigen {z : Basis} {x H : ℝ} (g : z 0=1) (s : Cost z x H) :
    ∃ m : Six ℤ, (∀ i j, |(m i j : ℝ)| ≤ H) ∧
      (m.charpoly.map (Int.castRingHom ℝ)).eval x=0 := by
  choose u f h using s.act
  let M : Six ℤ := Matrix.of u
  refine ⟨M,fun i j ↦ elem (h i) j,?_⟩
  rw [← charpoly_map,eval_charpoly,← exists_mulVec_eq_zero_iff]
  refine ⟨z,?_,?_⟩
  · intro e
    rw [e,Pi.zero_apply] at g
    exact zero_ne_one g
  rw [sub_mulVec,sub_eq_zero,scalar_apply]
  ext i
  rw [mulVec_diagonal]
  exact f i

theorem determinant_bound {H : ℝ} (M : Six ℂ)
    (h : ∀ i j, ‖M i j‖ ≤ H) : ‖M.det‖ ≤ 720*H^6 := by
  have u (x : ℤˣ) : ‖((x:ℤ):ℂ)‖=1 := by
    rcases Int.units_eq_one_or x with rfl|rfl <;> norm_num
  rw [Matrix.det_apply']
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=(Finset.univ : Finset (Equiv.Perm (Fin 6))).card • H^6)
  · apply sum_le_card_nsmul
    intro σ _
    rw [norm_mul,u,one_mul,norm_prod]
    have w := Finset.prod_le_prod (s:=(univ : Finset (Fin 6)))
      (f:=fun i ↦ ‖M (σ i) i‖) (g:=fun _ ↦ H) (fun _ _ ↦ norm_nonneg _) (fun i _ ↦ h _ _)
    simpa using w
  rw [nsmul_eq_mul,card_univ,Fintype.card_perm,Fintype.card_fin]
  norm_num [Nat.factorial]

theorem characteristic_bound {H : ℝ} (s : 1 ≤ H) (M : Six ℤ)
    (h : ∀ i j, |(M i j:ℝ)| ≤ H) :
    (M.charpoly.map (Int.castRingHom ℂ)).mahlerMeasure ≤ 720*(2*H)^6 := by
  have k : 1 ≤ (720:ℝ)*(2*H)^6 :=
    one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ (by linarith))
  apply GroveMyrtle.circle k
  intro t r
  rw [← charpoly_map,eval_charpoly]
  apply determinant_bound
  intro i j
  rw [Matrix.sub_apply,Matrix.scalar_apply,Matrix.diagonal_apply,Matrix.map_apply,
    Int.coe_castRingHom]
  have e : ‖(if i=j then t else 0)‖ ≤ H := by split <;> simp [r] <;> linarith
  apply (norm_sub_le _ _).trans
  rw [Complex.norm_intCast]
  linarith only [e,h i j]

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Cost.eigen
#print axioms A366724.GroveRind.determinant_bound
#print axioms A366724.GroveRind.characteristic_bound
end

/- RindLow -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open Polynomial

theorem below {p : Polynomial ℤ} {H t : ℝ} (m : p.natDegree ≤ 6)
    (k : ∀ n : ℕ, |(p.coeff n:ℝ)| ≤ H) (u : |t| ≤ 1) :
    |(p.map (Int.castRingHom ℝ)).eval t| ≤ 7*H := by
  have j : 0 ≤ H := (abs_nonneg _).trans (k 0)
  rw [eval_map,eval₂_eq_sum]
  unfold Polynomial.sum
  apply (abs_sum_le_sum_abs _ _).trans
  have h (i : ℕ) : |Int.castRingHom ℝ (p.coeff i)*t^i| ≤ H := by
    rw [abs_mul,abs_pow,Int.coe_castRingHom]
    exact (mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ (abs_nonneg _) u)).trans (k _)
  apply (sum_le_card_nsmul p.support _ H (fun i _ ↦ h i)).trans
  rw [nsmul_eq_mul]
  apply mul_le_mul_of_nonneg_right _ j
  have r := card_le_card (supp_subset_range_natDegree_succ (p:=p))
  rw [card_range] at r
  exact_mod_cast (show p.support.card ≤ 7 by omega)

theorem away_from_zero {p : Polynomial ℤ} {H t : ℝ} (pn : p ≠ 0) (m : p.natDegree ≤ 6)
    (k : ∀ n : ℕ, |(p.coeff n:ℝ)| ≤ H) (u : |t| ≤ 1) (n : t ≠ 0)
    (e : (p.map (Int.castRingHom ℝ)).eval t=0) : 1 ≤ |t| * (7*H) := by
  obtain ⟨q,s,v⟩ := p.exists_eq_pow_rootMultiplicity_mul_and_not_dvd pn 0
  rw [map_zero,sub_zero] at s v
  let r := rootMultiplicity 0 p
  have q₀ : q.coeff 0 ≠ 0 := by
    intro w
    apply v
    exact X_dvd_iff.mpr w
  have g : (q.map (Int.castRingHom ℝ)).eval t=0 := by
    rw [s,Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_X,eval_mul,eval_pow,
      eval_X] at e
    exact (mul_eq_zero.mp e).resolve_left (pow_ne_zero _ n)
  have l : 1 ≤ |(q.coeff 0:ℝ)| := by
    exact_mod_cast (show (1:ℤ) ≤ |q.coeff 0| from Int.add_one_le_iff.mpr (abs_pos.mpr q₀))
  have d := (natDegree_le_of_dvd (show q ∣ p by rw [s];exact dvd_mul_left _ _) pn).trans m
  have b (i : ℕ) : |(q.divX.coeff i:ℝ)| ≤ H := by
    have h := k (i+1+r)
    have y : p=X^r*q := s
    conv_lhs at h => rw [y,coeff_X_pow_mul]
    rwa [coeff_divX]
  have f := below (natDegree_divX_le.trans d) b u
  have a := congrArg (fun p : Polynomial ℤ ↦ (p.map (Int.castRingHom ℝ)).eval t)
    (X_mul_divX_add q)
  simp only [Polynomial.map_add,Polynomial.map_mul,Polynomial.map_X,Polynomial.map_C,
    eval_add,eval_mul,eval_X,eval_C,Int.coe_castRingHom,g] at a
  have j : |t| * |(q.divX.map (Int.castRingHom ℝ)).eval t| = |(q.coeff 0:ℝ)| := by
    rw [← abs_mul,eq_neg_of_add_eq_zero_left a,abs_neg]
  rw [← j] at l
  exact l.trans (mul_le_mul_of_nonneg_left f (abs_nonneg t))

theorem Cost.gap {z : Basis} {H t : ℝ} (f : z 0=1) (s : 1 ≤ H)
    (h : Cost z t H) (n : t ≠ 0) : 1 ≤ |t| * (2^25*H^6) := by
  have r : 0 < H := zero_lt_one.trans_le s
  by_cases l : |t| ≤ 1
  case neg =>
    exact one_le_mul_of_one_le_of_one_le (not_le.mp l).le
      (one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ s))
  obtain ⟨M,b,v⟩ := h.eigen f
  have u := characteristic_bound s M b
  have m : M.charpoly.natDegree ≤ 6 := by simp
  have d (i : ℕ) : |(M.charpoly.coeff i:ℝ)| ≤ (2:ℝ)^6*(720*(2*H)^6) := by
    have a := GroveMyrtle.size_coeff i (M.charpoly.map (Int.castRingHom ℂ))
    rw [coeff_map,Int.coe_castRingHom,Complex.norm_intCast] at a
    exact a.trans (mul_le_mul (pow_le_pow_right₀ (by norm_num) (natDegree_map_le.trans m))
      u (mahlerMeasure_nonneg _) (by norm_num))
  apply (away_from_zero M.charpoly_monic.ne_zero m d l n v).trans
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  linarith only [show 0 ≤ H^6 by positivity]

end
end A366724.GroveRind
#print axioms A366724.GroveRind.below
#print axioms A366724.GroveRind.away_from_zero
#print axioms A366724.GroveRind.Cost.gap
end

/- RindStamp -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open scoped Topology

def Stamp (z : Basis) (c : ℂ) (H : ℝ) := ∃ r : ℝ, c=r ∧ Cost z r H

variable {z : Basis} {p q : ℂ} {H K : ℝ}

theorem Stamp.pos (h : Stamp z p H) : 0 ≤ H := by
  obtain ⟨_,_,t⟩ := h
  exact t.bound

theorem Stamp.mono (h : Stamp z p H) (b : H ≤ K) : Stamp z p K := by
  obtain ⟨x,e,l⟩ := h
  exact ⟨x,e,l.weak b⟩

theorem Stamp.plus (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p+q) (H+K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_add _ _).symm,l.plus k⟩

theorem Stamp.diff (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p-q) (H+K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_sub _ _).symm,l.diff k⟩

theorem Stamp.times (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p*q) (H*K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_mul _ _).symm,l.times k⟩

theorem Stamp.power (h : Stamp z p H) (n : ℕ) : Stamp z (p^n) (H^n) := by
  obtain ⟨x,rfl,l⟩ := h
  exact ⟨_,(Complex.ofReal_pow _ _).symm,l.pow n⟩

theorem Stamp.sum {ι : Type} [DecidableEq ι] {s : Finset ι} {f : ι → ℂ} {g : ι → ℝ}
    (h : ∀ i ∈ s, Stamp z (f i) (g i)) : Stamp z (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  induction s using Finset.induction_on with
  | empty =>
    simp only [sum_empty]
    exact ⟨0,Complex.ofReal_zero.symm,free_zero _⟩
  | @insert a s e ih =>
    rw [sum_insert e,sum_insert e]
    exact (h a (mem_insert_self _ _)).plus (ih (fun i r ↦ h i (mem_insert_of_mem r)))

theorem Stamp.times_nat (h : Stamp z p H) (n : ℕ) : Stamp z (n*p) (n*H) := by
  obtain ⟨x,rfl,l⟩ := h
  exact ⟨n*x,by simp,l.times_nat n⟩

theorem Stamp.natural (z : Basis) (n : ℕ) : Stamp z n n :=
  ⟨n,by simp,by simpa using integer z n⟩

theorem Stamp.int (z : Basis) (n : ℤ) : Stamp z n |(n:ℝ)| :=
  ⟨n,by simp,integer z n⟩

theorem Stamp.small (e : z 0=1) (h : Stamp z p H) : ‖p‖ ≤ H := by
  obtain ⟨u,rfl,k⟩ := h
  rw [Complex.norm_real,Real.norm_eq_abs]
  exact k.size e

theorem Stamp.integral (h : Stamp ground p H) : ∃ n : ℤ, p=n := by
  obtain ⟨u,rfl,k⟩ := h
  obtain ⟨n,rfl⟩ := k.whole
  exact ⟨n,by simp⟩

theorem Stamp.lower (e : z 0=1) (s : 1 ≤ H) (h : Stamp z p H)
    (n : p ≠ 0) : 1 ≤ ‖p‖ * (2^25*H^6) := by
  obtain ⟨t,rfl,g⟩ := h
  rw [Complex.norm_real,Real.norm_eq_abs]
  exact g.gap e s (by exact_mod_cast n)

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Stamp.times
#print axioms A366724.GroveRind.Stamp.sum
#print axioms A366724.GroveRind.Stamp.lower
end

/- RindJet -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open scoped Topology
def quota (H L : ℝ) (n : ℕ) := H*L^n*(n.factorial:ℝ)
def term (D : ℕ) (f : ℂ → ℂ) (n : ℕ) := (D:ℂ)^n * iteratedDeriv n f 0
structure Jet (z : Basis) (D K : ℕ) (L H : ℝ) (f : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ f 0
  scale : 0 ≤ L
  cap : 0 ≤ H
  coef : ∀ n ≤ K, Stamp z (term D f n) (quota H L n)

variable {z : Basis} {D K : ℕ} {L H M : ℝ} {f g : ℂ → ℂ}

theorem Jet.weaken (a : Jet z D K L H f) (u : H ≤ M) : Jet z D K L M f := by
  refine ⟨a.reg,a.scale,a.cap.trans u,?_⟩
  intro n d
  apply (a.coef n d).mono
  have l := a.scale
  unfold quota
  gcongr

theorem Jet.pre (a : Jet z D K L H f) {j : ℕ} (u : j ≤ K) : Jet z D j L H f :=
  ⟨a.reg,a.scale,a.cap,fun n d ↦ a.coef n (d.trans u)⟩

theorem Jet.const (D K : ℕ) (l : 0 ≤ L) {x : ℂ} (h : Stamp z x H) :
    Jet z D K L H (fun _ ↦ x) := by
  refine ⟨analyticAt_const,l,h.pos,?_⟩
  intro n _
  rw [term,iteratedDeriv_const]
  split
  · subst n;simpa [quota] using h
  rw [mul_zero]
  have m : 0 ≤ quota H L n := by unfold quota;have := h.pos;positivity
  exact ⟨0,by simp,(free_zero _).weak m⟩

theorem Jet.add (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (H+M) (f+g) := by
  refine ⟨a.reg.add b.reg,a.scale,add_nonneg a.cap b.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_add a.reg.contDiffAt b.reg.contDiffAt,mul_add,quota,add_mul,add_mul]
  exact (a.coef n l).plus (b.coef n l)

theorem term_mul (a : AnalyticAt ℂ f 0) (b : AnalyticAt ℂ g 0) (D n : ℕ) :
    term D (f*g) n=∑ i ∈ range (n+1),
      (n.choose i:ℂ)*(term D f i*term D g (n-i)) := by
  rw [term,iteratedDeriv_mul a.contDiffAt b.contDiffAt,mul_sum]
  apply sum_congr rfl
  intro i h
  have k : i ≤ n := Nat.le_of_lt_succ (mem_range.mp h)
  unfold term
  conv_lhs => lhs;rw [← Nat.add_sub_of_le k,pow_add]
  ring

theorem quota_mul {n i : ℕ} (u : i ≤ n) (H M L : ℝ) :
    (n.choose i:ℝ)*(quota H L i*quota M L (n-i))=quota (H*M) L n := by
  have k : (n.choose i:ℝ)*i.factorial*(n-i).factorial=n.factorial := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial u
  unfold quota
  conv_rhs =>
    rhs;rw [← k]
  conv_rhs =>
    lhs;rhs;rw [← Nat.add_sub_of_le u,pow_add]
  ring

theorem Jet.mul (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (((K:ℝ)+1)*(H*M)) (f*g) := by
  have e := a.cap
  have l := b.cap
  have f₀ := a.scale
  refine ⟨a.reg.mul b.reg,f₀,by positivity,?_⟩
  intro n q
  rw [term_mul a.reg b.reg]
  have u (i : ℕ) (p : i ∈ range (n+1)) :
      Stamp z ((n.choose i:ℂ)*(term D f i*term D g (n-i))) (quota (H*M) L n) := by
    have r := Nat.le_of_lt_succ (mem_range.mp p)
    rw [← quota_mul r]
    exact ((a.coef i (r.trans q)).times (b.coef _ ((Nat.sub_le _ _).trans q))).times_nat _
  apply (Stamp.sum u).mono
  rw [sum_const,card_range,nsmul_eq_mul,Nat.cast_add,Nat.cast_one]
  rw [quota,quota,show ((K:ℝ)+1)*(H*M)*L^n*n.factorial=
      ((K:ℝ)+1)*(H*M*L^n*n.factorial) by ring]
  gcongr

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Jet.add
#print axioms A366724.GroveRind.Jet.mul
end

/- RindSteps -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open Filter
open scoped Topology
variable {z : Basis} {D K : ℕ} {L H M : ℝ} {f g : ℂ → ℂ}

theorem stamp_zero (z : Basis) : Stamp z 0 0 := ⟨0,Complex.ofReal_zero.symm,free_zero _⟩
theorem stamp_one (z : Basis) : Stamp z 1 1 := ⟨1,Complex.ofReal_one.symm,free_one _⟩

theorem Jet.sub (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (H+M) (f-g) := by
  refine ⟨a.reg.sub b.reg,a.scale,add_nonneg a.cap b.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_sub a.reg.contDiffAt b.reg.contDiffAt,mul_sub,quota,add_mul,add_mul]
  exact (a.coef n l).diff (b.coef n l)

theorem Jet.smul {p : ℂ} (a : Jet z D K L H f) (b : Stamp z p M) :
    Jet z D K L (M*H) (fun t ↦ p*f t) := by
  refine ⟨analyticAt_const.mul a.reg,a.scale,mul_nonneg b.pos a.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_const_mul_field,mul_left_comm]
  have r := b.times (a.coef n l)
  rwa [quota,← mul_assoc,← mul_assoc,← quota] at r

theorem Jet.power (a : Jet z D K L H f) (k : ℕ) :
    Jet z D K L ((((K:ℝ)+1)*H)^k) (f^k) := by
  induction k with
  | zero =>
    rw [pow_zero,pow_zero]
    exact Jet.const _ _ a.scale (stamp_one _)
  | succ k ih =>
    rw [pow_succ,pow_succ]
    apply (ih.mul a).weaken
    exact le_of_eq (by ring)

theorem Jet.congr (a : Jet z D K L H f) (e : f =ᶠ[𝓝 0] g) : Jet z D K L H g := by
  refine ⟨a.reg.congr e,a.scale,a.cap,?_⟩
  intro n b
  rw [term,← e.iteratedDeriv_eq n]
  exact a.coef n b

theorem from_next (a : AnalyticAt ℂ f 0) (u : f 0=0)
    (j : Jet z D K L H g) (e : (fun t ↦ (D:ℂ)*deriv f t) =ᶠ[𝓝 0] g)
    (b : H ≤ L) : Jet z D (K+1) L 1 f := by
  have l := j.scale
  refine ⟨a,l,zero_le_one,?_⟩
  intro n v
  cases n with
  | zero => simpa [term,quota,u] using (stamp_zero z).mono zero_le_one
  | succ n =>
    have y := j.coef n (by omega)
    have m : term D g n = term D f (n+1) := by
      unfold term
      rw [← e.iteratedDeriv_eq n,iteratedDeriv_const_mul_field,iteratedDeriv_succ',pow_succ]
      ring
    rw [m] at y
    apply y.mono
    unfold quota
    rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,one_mul,pow_succ']
    exact mul_le_mul (mul_le_mul_of_nonneg_right b (by positivity))
      (le_mul_of_one_le_left (by positivity) (by simp)) (by positivity) (by positivity)

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Jet.smul
#print axioms A366724.GroveRind.Jet.power
#print axioms A366724.GroveRind.Jet.congr
#print axioms A366724.GroveRind.from_next
end

/- RindCode -/
section
namespace A366724.GroveRind
open Finset
noncomputable section
def den : ℕ := 628840821694250000

theorem den_bounds : 1 ≤ den ∧ den ≤ 2^64 := by decide +kernel

def cleared (a : ℚ) := ∃ r : ℤ, (den:ℚ)*a=r ∧ |r| ≤ (den:ℤ)

theorem placed {a : ℚ} (p : cleared a) (z : Basis) : Stamp z ((den:ℂ)*a) den := by
  obtain ⟨r,e,h⟩ := p
  have t := congrArg (fun b : ℚ ↦ (b:ℂ)) e
  push_cast at t
  rw [t]
  exact (Stamp.int z r).mono (by exact_mod_cast h)

structure Model (a b c : ℚ) : Prop where
  a0 : cleared a
  b0 : cleared b
  c0 : cleared c

theorem model {f : Copse.Data} (h : f.chosen) : Model f.A f.B f.C := by
  rcases h with rfl|rfl
  · refine ⟨⟨-87036791930000,?_⟩,⟨-627327465710000000,?_⟩,
      ⟨-170008210552535872,?_⟩⟩ <;>
      norm_num [den,Copse.Data.A,Copse.Data.B,Copse.Data.C,Copse.rowan,abs_of_neg,abs_of_pos]
  refine ⟨⟨-51970315842500,?_⟩,⟨-542112930418983000,?_⟩,
    ⟨-370522230991201557,?_⟩⟩ <;>
    norm_num [den,Copse.Data.A,Copse.Data.B,Copse.Data.C,Copse.briar,abs_of_neg,abs_of_pos]

def rate (K : ℕ) (B : ℝ) := (10:ℝ)*den*B*((K:ℝ)+1)^3

theorem rate_pos (K : ℕ) {B : ℝ} (e : 0 ≤ B) : 0 ≤ rate K B := by
  unfold rate
  positivity

end
end A366724.GroveRind
#print axioms A366724.GroveRind.placed
#print axioms A366724.GroveRind.model
end
