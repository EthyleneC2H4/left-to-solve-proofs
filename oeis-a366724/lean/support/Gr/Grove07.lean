import Grove04
import OrchidSize
import OrchidBidegree
import Grove05
import Grove06

/- MyrtleBox -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section

open Orchid
abbrev embed := algebraMap ℚ ℂ

def box (p : Poly) (H : ℝ) := ∀ i j, ‖embed ((p.coeff j).coeff i)‖ ≤ H
def integral (p : Poly) := ∀ i j, ∃ n : ℤ, (p.coeff j).coeff i=(n:ℚ)

theorem on_circle {p : Polynomial ℚ} {H : ℝ} (u : 0 ≤ H) (b : ∀ i, ‖embed (p.coeff i)‖ ≤ H)
    {d : ℕ} (k : p.natDegree ≤ d) {z : ℂ} (h : ‖z‖=1) :
    ‖aeval z p‖ ≤ (d+1:ℝ)*H := by
  rw [aeval_def,eval₂_eq_sum]
  unfold Polynomial.sum
  apply (norm_sum_le _ _).trans
  have s := Finset.card_le_card (supp_subset_range_natDegree_succ (p:=p))
  rw [Finset.card_range] at s
  have q : (p.support.card:ℝ) ≤ d+1 := by exact_mod_cast (show p.support.card ≤ d+1 by omega)
  apply le_trans _ (mul_le_mul_of_nonneg_right q u)
  rw [← nsmul_eq_mul]
  apply Finset.sum_le_card_nsmul
  intro i _
  rw [norm_mul,norm_pow,h,one_pow,mul_one]
  exact b i

def atX (z : ℂ) : Poly →+* Polynomial ℂ :=
  mapRingHom (aeval z : Polynomial ℚ →ₐ[ℚ] ℂ).toRingHom

theorem coeff_atX (p : Poly) (i : ℕ) (z : ℂ) :
    (atX z p).coeff i=aeval z (p.coeff i) := coeff_map _ _

theorem size_atX (p : Poly) (z : ℂ) : (atX z p).natDegree ≤ dy p := natDegree_map_le

theorem on_product {p : Poly} {H : ℝ} (u : 0 ≤ H) (b : box p H) {z : ℂ} (h : ‖z‖=1) :
    (atX z p).mahlerMeasure ≤ (dy p+1:ℝ)*((dx p+1:ℝ)*H) := by
  apply upper (size_atX p z) (by positivity)
  intro i
  rw [coeff_atX]
  exact on_circle u (fun j ↦ b j i) (coeff_size p i) h

theorem factors {p q : Poly} (h : p*q ≠ 0) :
    dx (p*q)=dx p+dx q ∧ dy (p*q)=dy p+dy q := by
  obtain ⟨a,b⟩ := mul_ne_zero_iff.mp h
  unfold dx dy
  rw [map_mul,natDegree_mul a b,natDegree_mul (by simpa using a) (by simpa using b)]
  simp

theorem first_step {p q : Poly} {H : ℝ} (n : p*q ≠ 0) (u : 0 ≤ H) (b : box (p*q) H)
    (j k : ℕ) {z : ℂ} (h : ‖z‖=1) :
    ‖aeval z (p.coeff j*q.coeff k)‖ ≤
      2^dy (p*q)*((dy (p*q)+1:ℝ)*((dx (p*q)+1:ℝ)*H)) := by
  rw [map_mul,← coeff_atX,← coeff_atX]
  apply (bound_pair _ _ _ _).trans
  have v : (atX z p).natDegree+(atX z q).natDegree ≤ dy (p*q) := by
    rw [(factors n).2]
    exact Nat.add_le_add (size_atX _ _) (size_atX _ _)
  rw [← map_mul]
  exact mul_le_mul (pow_le_pow_right₀ (by norm_num) v) (on_product u b h)
    (mahlerMeasure_nonneg _) (by positivity)

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.on_circle
#print axioms A366724.GroveMyrtle.on_product
#print axioms A366724.GroveMyrtle.factors
#print axioms A366724.GroveMyrtle.first_step
end

/- MyrtleHeight -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid

def size (p : Poly) (U : ℝ) := 2^(dx p+dy p)*((dy p+1:ℝ)*((dx p+1:ℝ)*U))

theorem nontrivial {p : Poly} (h : p ≠ 0) (m : integral p) :
    ∃ k, 1 ≤ ((p.coeff k).map embed).mahlerMeasure := by
  classical
  have e : ∃ k, p.coeff k ≠ 0 := by
    by_contra! w
    exact h (by ext1 k;rw [w,coeff_zero])
  obtain ⟨k,n⟩ := e
  refine ⟨k,one_le_mahlerMeasure_of_one_le_norm_leadingCoeff ?_⟩
  have j := leadingCoeff_ne_zero.mpr n
  obtain ⟨b,l⟩ := m (p.coeff k).natDegree k
  change (p.coeff k).leadingCoeff = (b:ℚ) at l
  have f : b ≠ 0 := by intro p;rw [p,Int.cast_zero] at l;exact j l
  rw [← coeff_natDegree,natDegree_map_eq_of_injective embed.injective,coeff_map,
    coeff_natDegree,l,map_intCast,Complex.norm_intCast]
  exact_mod_cast (show (1:ℤ) ≤ |b| from Int.add_one_le_iff.mpr (abs_pos.mpr f))

theorem factor_height {p q : Poly} {U : ℝ} (n : p*q ≠ 0) (m : integral q)
    (u : 1 ≤ U) (h : box (p*q) U) : box p (size (p*q) U) := by
  obtain ⟨k,j⟩ := nontrivial (right_ne_zero_of_mul n) m
  have hu : 0 < U := zero_lt_one.trans_le u
  let b : ℝ := 2^dy (p*q)*((dy (p*q)+1:ℝ)*((dx (p*q)+1:ℝ)*U))
  have b₀ : 1 ≤ b := one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num))
    (one_le_mul_of_one_le_of_one_le (by simp) (one_le_mul_of_one_le_of_one_le (by simp) u))
  intro i r
  have l : ((p.coeff r).map embed * (q.coeff k).map embed).mahlerMeasure ≤ b := by
    apply circle b₀
    intro z e
    rw [← Polynomial.map_mul,eval_map]
    exact first_step n hu.le h _ _ e
  have w := size_coeff i ((p.coeff r).map embed)
  rw [coeff_map] at w
  have e := coeff_size p r
  have t : ((p.coeff r).map embed).natDegree ≤ dx (p*q) :=
    natDegree_map_le.trans (e.trans (by rw [(factors n).1];omega))
  rw [mahlerMeasure_mul] at l
  have s := le_mul_of_one_le_right (mahlerMeasure_nonneg _) j |>.trans l
  apply w.trans
  refine le_trans (b:=2^dx (p*q)*b)
    (mul_le_mul (pow_le_pow_right₀ (by norm_num) t) s (mahlerMeasure_nonneg _)
      (by positivity)) ?_
  rw [size,pow_add]
  unfold b
  exact le_of_eq (by ring)

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.nontrivial
#print axioms A366724.GroveMyrtle.factor_height
end

/- MyrtleFlat -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid

def flat (d : ℕ) : Poly →+* Polynomial ℚ := evalRingHom (X^d)

theorem flat_coeff {p : Poly} {d i : ℕ} (s : dx p < d) (l : i < d) (j : ℕ) :
    (flat d p).coeff (i+d*j)=(p.coeff j).coeff i := by
  change (p.eval (X^d)).coeff _=_
  rw [eval_eq_sum]
  unfold Polynomial.sum
  simp only [finsetSum_coeff]
  rw [Finset.sum_eq_single j]
  · rw [← pow_mul,coeff_mul_X_pow]
  · intro k _ e
    have m := (coeff_size p k).trans_lt s
    rw [← pow_mul,coeff_mul_X_pow']
    rcases lt_or_gt_of_ne e with r|r
    · have h : d*k+d ≤ d*j := by
        rw [← Nat.mul_succ]
        exact Nat.mul_le_mul_left _ r
      rw [if_pos (by omega)]
      exact coeff_eq_zero_of_natDegree_lt (by omega)
    have h : d*j+d ≤ d*k := by
      rw [← Nat.mul_succ]
      exact Nat.mul_le_mul_left _ r
    rw [if_neg (by omega)]
  intro e
  rw [notMem_support_iff.mp e,zero_mul,coeff_zero]

theorem flat_ne {p : Poly} {d : ℕ} (s : dx p < d) (h : p ≠ 0) : flat d p ≠ 0 := by
  intro z
  apply h
  ext j i
  rcases lt_or_ge i d with l|l
  · rw [← flat_coeff s l j,z]
    simp
  rw [coeff_eq_zero_of_natDegree_lt (((coeff_size p j).trans_lt s).trans_le l)]
  simp

abbrev place := algebraMap ℤ ℚ

theorem is_int (a : ℤ) : place a=(a:ℚ) := by simp [place]

theorem convert_flat {p : Poly} {d : ℕ} (s : dx p < d) :
    flat d p ∈ lifts place ↔ integral p := by
  rw [lifts_iff_coeff_lifts]
  constructor
  · intro h i j
    rcases lt_or_ge i d with l|l
    · obtain ⟨a,v⟩ := h (i+d*j)
      rw [flat_coeff s l j,is_int] at v
      exact ⟨a,v.symm⟩
    exact ⟨0,by rw [coeff_eq_zero_of_natDegree_lt (((coeff_size p j).trans_lt s).trans_le l),
      Int.cast_zero]⟩
  intro h i
  obtain ⟨a,r⟩ := h (i%d) (i/d)
  refine ⟨a,?_⟩
  rw [is_int,← r,← flat_coeff s (Nat.mod_lt _ (by omega)),Nat.mod_add_div]

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.flat_coeff
#print axioms A366724.GroveMyrtle.convert_flat
end

/- MyrtleGauss -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid IsLocalization

theorem resolve {p : Polynomial ℚ} (h : p ≠ 0) :
    ∃ (c : ℚ) (t : Polynomial ℤ), c ≠ 0 ∧ t.IsPrimitive ∧ t.map place=C c*p := by
  let b := integerNormalization (nonZeroDivisors ℤ) p
  obtain ⟨d,e,a⟩ := integerNormalization_spec (nonZeroDivisors ℤ) p
  have i : b ≠ 0 := by
    intro n
    have z : d • p=0 := by rw [← a];change b.map place=0;rw [n,Polynomial.map_zero]
    exact (smul_ne_zero (nonZeroDivisors.ne_zero e) h) z
  have j : place b.content ≠ 0 := by
    rw [is_int,Int.cast_ne_zero,Ne,content_eq_zero_iff]
    exact i
  have k : place d ≠ 0 := by
    rw [is_int,Int.cast_ne_zero]
    exact nonZeroDivisors.ne_zero e
  have v : b.map place=C (place d)*p := by
    rw [Algebra.smul_def,Polynomial.algebraMap_apply] at a
    exact a
  refine ⟨(place b.content)⁻¹*place d,b.primPart,mul_ne_zero (inv_ne_zero j) k,
    b.isPrimitive_primPart,?_⟩
  have z : C (place b.content)*b.primPart.map place=C (place d)*p := by
    conv_lhs => rw [← Polynomial.map_C,← Polynomial.map_mul,← b.eq_C_content_mul_primPart]
    exact v
  rw [map_mul,mul_assoc,← z,← mul_assoc,← map_mul,inv_mul_cancel₀ j,map_one,one_mul]

theorem divide (a b : Polynomial ℚ) (h : a ≠ 0) (k : a*b ∈ lifts place) :
    ∃ c : ℚ, c ≠ 0 ∧ C c*a ∈ lifts place ∧ C c⁻¹*b ∈ lifts place := by
  obtain ⟨c,t,n,u,e⟩ := resolve h
  refine ⟨c,n,(mem_lifts _).mpr ⟨t,e⟩,?_⟩
  apply u.map_mul_mem_lifts_iff.mp
  rw [show t.map (algebraMap ℤ ℚ)=C c*a from e,mul_mul_mul_comm,← map_mul,
    mul_inv_cancel₀ n,map_one,one_mul]
  exact k

def rescale (c : ℚ) (p : Poly) := C (C c)*p

theorem rescale_mul {c : ℚ} (h : c ≠ 0) (p q : Poly) :
    rescale c p * rescale c⁻¹ q = p*q := by
  unfold rescale
  rw [mul_mul_mul_comm,← map_mul,← map_mul,mul_inv_cancel₀ h,map_one,map_one,one_mul]

theorem support_x (c : ℚ) (p : Poly) : dx (rescale c p) ≤ dx p := by
  unfold dx rescale
  rw [map_mul,swap_C_C]
  exact natDegree_C_mul_le _ _

theorem flattened (c : ℚ) (d : ℕ) (p : Poly) :
    flat d (rescale c p)=C c*flat d p := by
  rw [rescale,map_mul]
  have e : flat d (C (C c))=C c := eval_C
  rw [e]

theorem integer_factor (p q : Poly) (n : p ≠ 0) (h : integral (p*q)) :
    ∃ c : ℚ, c ≠ 0 ∧ integral (rescale c p) ∧ integral (rescale c⁻¹ q) := by
  let d := dx p+dx q+1
  have a : dx p < d := by unfold d;omega
  have b : dx q < d := by unfold d;omega
  have z : dx (p*q) < d := Nat.lt_succ_of_le (Orchid.dx_mul_le p q)
  have k := (convert_flat z).mpr h
  rw [map_mul] at k
  obtain ⟨c,u,v,w⟩ := divide _ _ (flat_ne a n) k
  exact ⟨c,u,(convert_flat ((support_x c p).trans_lt a)).mp (by rwa [flattened]),
    (convert_flat ((support_x c⁻¹ q).trans_lt b)).mp (by rwa [flattened])⟩

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.resolve
#print axioms A366724.GroveMyrtle.divide
#print axioms A366724.GroveMyrtle.integer_factor
end

/- MyrtleSelect -/
section
namespace A366724.GroveMyrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open GroveWisp Orchid
variable {p q : Poly} {c : ℚ}

theorem rescale_rooted (k : c ≠ 0) (e : Rooted p) : Rooted (rescale c p) := by
  intro f r l
  apply e _ r
  apply (r.dvd_mul.mp (show f ∣ C (C c)*p from l)).resolve_left
  intro a
  have z : (C (C c) : Poly)*C (C c⁻¹)=1 := by rw [← map_mul,← map_mul,
    mul_inv_cancel₀ k,map_one,map_one]
  apply r.not_dvd_one
  rw [← z]
  exact dvd_mul_of_dvd_left a _

theorem rescale_nz (k : c ≠ 0) (e : aevalAeval (0:ℂ) 0 p ≠ 0) :
    aevalAeval (0:ℂ) 0 (rescale c p) ≠ 0 := by
  rw [rescale,map_mul,aevalAeval_C,aeval_C]
  exact mul_ne_zero ((_root_.map_ne_zero _).mpr k) e

theorem split (p : Poly) (n : p ≠ 0) (h : integral p) :
    ∃ f g, p=f*g ∧ Rooted f ∧ integral f ∧ integral g ∧ aevalAeval (0:ℂ) 0 g ≠ 0 := by
  obtain ⟨f,g,rfl,m,t⟩ := GroveWisp.partition p n
  obtain ⟨c,k,e,l⟩ := integer_factor f g (left_ne_zero_of_mul n) h
  exact ⟨_,_,(rescale_mul k f g).symm,rescale_rooted k m,e,l,
    rescale_nz (inv_ne_zero k) t⟩

theorem chosen_factor {U : ℝ} (p : Poly) (n : p ≠ 0) (h : integral p)
    (l : 1 ≤ U) (v : box p U) :
    ∃ f, f ≠ 0 ∧ Rooted f ∧ integral f ∧ dx f ≤ dx p ∧ dy f ≤ dy p ∧ box f (size p U) ∧
      ∀ x y : ℂ → ℂ, AnalyticAt ℂ x 0 → AnalyticAt ℂ y 0 → x 0=0 → y 0=0 →
        analyticOrderAt (line f x y) 0 = analyticOrderAt (line p x y) 0 := by
  obtain ⟨f,g,rfl,a,b,c,d⟩ := split p n h
  obtain ⟨e,k⟩ := factors n
  refine ⟨f,left_ne_zero_of_mul n,a,b,by rw [e];omega,by rw [k];omega,factor_height n c l v,?_⟩
  intro x y xx yy x₀ y₀
  have t : line g x y 0 ≠ 0 := by rwa [line,x₀,y₀]
  rw [line_mul,analyticOrderAt_mul (regular _ xx yy) (regular _ xx yy),
    analyticOrderAt_eq_zero.mpr (Or.inr t),add_zero]

end
end A366724.GroveMyrtle
#print axioms A366724.GroveMyrtle.split
#print axioms A366724.GroveMyrtle.chosen_factor
end

/- KiteBuild -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

open Polynomial Polynomial.Bivariate Orchid

abbrev Grid (d e : ℕ) := Fin (d+1) × Fin (e+1)

def word {d e : ℕ} (j : Grid d e) (c : ℤ) : Poly :=
  monomial j.2.val (monomial j.1.val (c:ℚ))

def sumPoly {d e : ℕ} (f : Grid d e → ℤ) : Poly := ∑ i, word i (f i)

variable {d e : ℕ}

theorem limits (f : Grid d e → ℤ) : dx (sumPoly f) ≤ d ∧ dy (sumPoly f) ≤ e := by
  unfold dx dy sumPoly
  rw [map_sum]
  constructor
  · apply natDegree_sum_le_of_forall_le
    intro j _
    rw [word,swap_monomial_monomial]
    exact (natDegree_monomial_le _).trans (Nat.le_of_lt_succ j.1.isLt)
  apply natDegree_sum_le_of_forall_le
  intro j _
  exact (natDegree_monomial_le _).trans (Nat.le_of_lt_succ j.2.isLt)

theorem symbol (f : Grid d e → ℤ) (i : Grid d e) :
    ((sumPoly f).coeff i.2.val).coeff i.1.val=f i := by
  simp only [sumPoly,finsetSum_coeff]
  rw [Finset.sum_eq_single i]
  · simp [word]
  · intro j _ n
    by_cases k : i.2.val=j.2.val
    · have l : j.1.val ≠ i.1.val := fun h ↦ n (Prod.ext (Fin.ext h) (Fin.ext k.symm))
      simp [word,coeff_monomial,k,l]
    simp [word,coeff_monomial,Ne.symm k]
  simp

theorem present (f : Grid d e → ℤ) (n : f ≠ 0) : sumPoly f ≠ 0 := by
  intro v
  apply n
  ext i
  have h := symbol f i
  rw [v,coeff_zero,coeff_zero] at h
  exact_mod_cast h.symm

theorem entries (f : Grid d e → ℤ) {H : ℕ} (b : ∀ i, |f i| ≤ H) :
    GroveMyrtle.integral (sumPoly f) ∧ GroveMyrtle.box (sumPoly f) H := by
  have c (i j : ℕ) : ∃ t : ℤ, |t| ≤ H ∧ ((sumPoly f).coeff j).coeff i=t := by
    rcases le_or_gt i d with h|h
    · rcases le_or_gt j e with l|l
      · let u : Grid d e := (⟨i,by omega⟩,⟨j,by omega⟩)
        exact ⟨f u,b u,symbol f u⟩
      exact ⟨0,by simp,by rw [coeff_eq_zero_of_natDegree_lt ((limits f).2.trans_lt l)];simp⟩
    have t := (coeff_size (sumPoly f) j).trans (limits f).1
    exact ⟨0,by simp,by rw [coeff_eq_zero_of_natDegree_lt (t.trans_lt h)];simp⟩
  constructor
  · intro i j
    obtain ⟨t,_,q⟩ := c i j
    exact ⟨t,q⟩
  intro i j
  obtain ⟨t,u,q⟩ := c i j
  rw [q,map_intCast,Complex.norm_intCast]
  exact_mod_cast u

end
end A366724.GroveKite
#print axioms A366724.GroveKite.limits
#print axioms A366724.GroveKite.symbol
#print axioms A366724.GroveKite.present
#print axioms A366724.GroveKite.entries
end

/- KiteSum -/
section
namespace A366724.GroveKite
open Finset
noncomputable section
open Polynomial Orchid GroveRind
variable {d e : ℕ} {x y : ℂ → ℂ}

def mono (x y : ℂ → ℂ) (j : Grid d e) := x^j.1.val*y^j.2.val

theorem mon_at (c : Grid d e → ℤ) (x y : ℂ → ℂ) :
    line (sumPoly c) x y=∑ j, (fun t ↦ (c j:ℂ)*mono x y j t) := by
  ext1 t
  simp only [line,sumPoly,word,map_sum,Finset.sum_apply]
  apply sum_congr rfl
  intro j _
  simp only [← C_mul_X_pow_eq_monomial,map_mul,aevalAeval_C,map_pow,aeval_X,
    aevalAeval_Y,map_intCast,mono,Pi.mul_apply,Pi.pow_apply]
  ring

theorem read (c : Grid d e → ℤ) (u : AnalyticAt ℂ x 0) (v : AnalyticAt ℂ y 0)
    (n : ℕ) : term den (line (sumPoly c) x y) n =
      ∑ j, term den (mono x y j) n*c j := by
  let f := fun j : Grid d e ↦ fun z ↦ (c j:ℂ)*mono x y j z
  have h (j) : AnalyticAt ℂ (f j) 0 :=
    analyticAt_const.mul ((u.pow _).mul (v.pow _))
  rw [term,mon_at,iteratedDeriv_sum (f:=f) (fun i _ ↦ (h i).contDiffAt),mul_sum]
  apply sum_congr rfl
  intro j _
  unfold f
  rw [iteratedDeriv_const_mul_field,term]
  ring

theorem row {K S : ℕ} {L : ℝ} (u : Jet ground den K L 1 x) (v : Jet ground den K L 1 y)
    (bd : ∀ n < K, quota (((K:ℝ)+1)^(d+e+1)) L n ≤ S) (i : Fin K) (j : Grid d e) :
    ∃ r : ℤ, term den (mono x y j) i.val=r ∧ |r| ≤ S := by
  have y₀ : 1 ≤ (K:ℝ)+1 := by simp
  have h : Jet ground den K L (((K:ℝ)+1)^(d+e+1)) (mono x y j) := by
    apply ((u.power j.1.val).mul (v.power j.2.val)).weaken
    simp only [mul_one,← pow_add]
    rw [pow_succ' _ (d+e)]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ y₀ (by omega)) (by positivity)
  have t := (h.coef _ i.isLt.le).mono (bd _ i.isLt)
  obtain ⟨r,e⟩ := t.integral
  refine ⟨r,e,?_⟩
  have w := t.small (by simp [ground])
  rw [e,Complex.norm_intCast] at w
  exact_mod_cast w

end
end A366724.GroveKite
#print axioms A366724.GroveKite.read
#print axioms A366724.GroveKite.row
end

/- KiteAux -/
section
namespace A366724.GroveKite
open Finset
noncomputable section
open Polynomial Orchid GroveRind GroveWisp
variable {D E K S H : ℕ} {L : ℝ} {x y : ℂ → ℂ}

def slots (d e : ℕ) := (d+1)*(e+1)
def room (d e k s h : ℕ) := (2*(slots d e*s*h)+1)^k < (h+1)^slots d e

theorem aux (u : Jet ground den K L 1 x) (v : Jet ground den K L 1 y)
    (bd : ∀ n < K, quota (((K:ℝ)+1)^(D+E+1)) L n ≤ S) (free : room D E K S H) :
    ∃ p : Poly, p ≠ 0 ∧ GroveMyrtle.integral p ∧ GroveMyrtle.box p H ∧ dx p ≤ D ∧ dy p ≤ E ∧
      (K:ℕ∞) ≤ analyticOrderAt (line p x y) 0 := by
  choose f a b using row (d:=D) (e:=E) u v bd
  have o : Fintype.card (Grid D E)=slots D E := by simp [Grid,slots]
  obtain ⟨c,n,h,k⟩ := GroveKite.choose (H:=H) b (by rwa [o])
  obtain ⟨t,r⟩ := entries c h
  obtain ⟨d,e⟩ := limits c
  refine ⟨sumPoly c,present c n,t,r,d,e,?_⟩
  apply (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero
    (regular _ u.reg v.reg)).mpr
  intro j l
  have w : term den (line (sumPoly c) x y) j=0 := by
    rw [GroveKite.read c u.reg v.reg]
    let i : Fin K := ⟨j,l⟩
    have s := k i
    have t : ∑ r, (f i r:ℂ)*c r=0 := by exact_mod_cast s
    rw [← t]
    apply sum_congr rfl
    intro r _
    rw [show term den (GroveKite.mono x y r) j=(f i r:ℂ) from a i r]
  have g : (den:ℂ) ≠ 0 := by exact_mod_cast (show den ≠ 0 by have := den_bounds.1;omega)
  exact (mul_eq_zero.mp w).resolve_left (pow_ne_zero j g)

theorem select (u : Jet ground den K L 1 x) (v : Jet ground den K L 1 y)
    (x₀ : x 0=0) (y₀ : y 0=0) (hp : 1 ≤ H)
    (bd : ∀ n < K, quota (((K:ℝ)+1)^(D+E+1)) L n ≤ S) (free : room D E K S H) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ GroveMyrtle.integral p ∧ dx p ≤ D ∧ dy p ≤ E ∧
      GroveMyrtle.box p (2^(D+E)*((E+1:ℝ)*((D+1:ℝ)*H))) ∧
      (K:ℕ∞) ≤ analyticOrderAt (line p x y) 0 := by
  obtain ⟨p,n,i,b,o,q,s⟩ := aux u v bd free
  obtain ⟨f,l,r,t,w,k,h,a⟩ := GroveMyrtle.chosen_factor p n i (by exact_mod_cast hp) b
  refine ⟨f,l,r,t,w.trans o,k.trans q,?_,by rw [a _ _ u.reg v.reg x₀ y₀];exact s⟩
  intro j m
  apply (h j m).trans
  unfold GroveMyrtle.size
  gcongr
  norm_num

end
end A366724.GroveKite
#print axioms A366724.GroveKite.aux
#print axioms A366724.GroveKite.select
end

/- KiteCap -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

open GroveRind

variable {Z M q d e : ℕ}

theorem Supply.real_base (s : Supply Z M q d e) : 1 ≤ (Z:ℝ) := by exact_mod_cast s.base

theorem power_bound {i j k t n : ℕ} (l : i+j+k*t ≤ n) (z : 1 ≤ Z) :
    Z^i*Z^j*(Z^k)^t ≤ Z^n := by
  rw [← pow_add,← pow_mul,← pow_add]
  exact Nat.pow_le_pow_right z l

theorem Supply.cap_rate (s : Supply Z M q d e) : rate (32*q) (4*M) ≤ (Z:ℝ)^500 := by
  have b : 10*den*4 ≤ Z^4 := le_trans (by decide +kernel : 10*den*4 ≤ 1048576^4)
    (Nat.pow_le_pow_left s.z _)
  have y : 10*den*4*M*(32*q+1)^3 ≤ Z^500 := by
    apply (Nat.mul_le_mul (Nat.mul_le_mul b s.scale) (Nat.pow_le_pow_left s.space 3)).trans
    exact power_bound (by decide) s.base
  have u := (Nat.cast_le (α:=ℝ)).mpr y
  push_cast at u
  unfold rate
  push_cast
  linarith only [u]

set_option maxRecDepth 6000 in
theorem Supply.quota_ok (s : Supply Z M q d e) (n : ℕ) (v : n < 32*q) :
    quota ((((32*q:ℕ):ℝ)+1)^(d+e+1)) (rate (32*q) (4*M)) n ≤
      ((Z^(800*(32*q)):ℕ):ℝ) := by
  let K := 32*q
  have m : ((K:ℝ)+1) ≤ (Z:ℝ)^135 := by exact_mod_cast s.space
  have l : n.factorial ≤ (Z^135)^n :=
    (Nat.factorial_le_pow n).trans (Nat.pow_le_pow_left (by have := s.space;omega) n)
  have q₁ : 0 ≤ rate (32*q) (4*M) := rate_pos _ (by positivity)
  unfold quota
  have u := mul_le_mul (pow_le_pow_left₀ (by positivity) m (d+e+1))
    (pow_le_pow_left₀ q₁ s.cap_rate n) (by positivity) (by positivity)
  have a : (n.factorial:ℝ) ≤ ((Z:ℝ)^135)^n := by exact_mod_cast l
  have j₁ : 0 ≤ ((Z:ℝ)^135)^(d+e+1) := pow_nonneg (pow_nonneg (Nat.cast_nonneg _) _) _
  have j₂ : 0 ≤ ((Z:ℝ)^500)^n := pow_nonneg (pow_nonneg (Nat.cast_nonneg _) _) _
  apply (mul_le_mul u a (by positivity) (mul_nonneg j₁ j₂)).trans
  rw [← pow_mul,← pow_mul,← pow_mul,← pow_add,← pow_add,Nat.cast_pow]
  exact pow_le_pow_right₀ s.real_base (by have := s.spare;omega)

theorem Supply.cap_out (s : Supply Z M q d e) :
    (2:ℝ)^(d+e)*((e+1:ℝ)*((d+1:ℝ)*((Z^q:ℕ):ℝ))) ≤ (Z:ℝ)^(2*q) := by
  have m : 2^(d+e)*((e+1)*((d+1)*Z^q)) ≤ Z^(2*q) := by
    rw [← mul_assoc (e+1),mul_comm (e+1) (d+1)]
    apply (Nat.mul_le_mul (Nat.pow_le_pow_left (show 2 ≤ Z by have := s.z;omega) (d+e))
      (Nat.mul_le_mul_right _ s.other)).trans
    rw [← pow_add,← pow_add]
    exact Nat.pow_le_pow_right s.base (by have := s.spare;omega)
  exact_mod_cast m

end
end A366724.GroveKite
#print axioms A366724.GroveKite.Supply.cap_rate
#print axioms A366724.GroveKite.Supply.quota_ok
#print axioms A366724.GroveKite.Supply.cap_out
end

/- KiteMain -/
section
namespace A366724.GroveKite
open Finset
noncomputable section
open GroveWisp Orchid GroveRind Lilt
variable {Z M q d e : ℕ} {x w : ℂ → ℂ} {a b c : ℚ} {i j : ℤ}

theorem Supply.construct (h : Supply Z M q d e) (m : GroveRind.Model a b c)
    (v : Seed a b c x w) (l : |(i:ℝ)| ≤ 4*M) (r : |(j:ℝ)| ≤ 4*M) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ GroveMyrtle.integral p ∧ dx p ≤ d ∧ dy p ≤ e ∧
      GroveMyrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  have b₁ := (GroveRind.system m v r ground (32*q)).1
  have b₂ := (GroveRind.system m v (i:=-i)
    (by simpa only [Int.cast_neg,abs_neg] using l : |((-i:ℤ):ℝ)| ≤ 4*M) ground (32*q)).1
  have a₁ : track x j 0=0 := by simp [track,v.x0]
  have a₂ : track x (-i) 0=0 := by simp [track,v.x0]
  obtain ⟨p,n,t,k,y,z,f,g⟩ := GroveKite.select b₁ b₂ a₁ a₂ (one_le_pow₀ h.base) h.quota_ok h.holds
  exact ⟨p,n,t,k,y,z,fun l r ↦ (f l r).trans h.cap_out,g⟩

theorem Supply.at_origin (h : Supply Z M q d e) (m : GroveRind.Model a b c)
    {T : ℝ} (v : RealCurve a b c x w T) (l : |(i:ℝ)| ≤ 4*M) (r : |(j:ℝ)| ≤ 4*M) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ GroveMyrtle.integral p ∧ dx p ≤ d ∧ dy p ≤ e ∧
      GroveMyrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  have u := v.flow.root
  push_cast at u
  exact h.construct m u l r

end
end A366724.GroveKite
#print axioms A366724.GroveKite.Supply.construct
#print axioms A366724.GroveKite.Supply.at_origin
end

/- KiteWitness -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

open GroveWisp Lilt GroveRind Orchid
variable {ι : Type} {w₀ u v : ι → ℤ} {i j M A B : ℤ} {Z T : ℕ}
variable {x w : ℂ → ℂ} {r : ℝ} {a b c : ℚ}

structure Ready (w₀ u v : ι → ℤ) (i j M A B : ℤ) (Z T : ℕ) : Prop where
  bands : Bands Z T M.toNat
  pair : Sprig.Two w₀ M T u v i j A B

theorem prepare [Fintype ι] (card : Fintype.card ι ≤ 5) (p : Sprig.Peak w₀ M)
    (q : ∃ j, |w₀ j|=1) (m : 2^1280 ≤ M.toNat) :
    ∃ u v i j A B Z T, Ready w₀ u v i j M A B Z T := by
  obtain ⟨Z,T,k⟩ := pick_band m
  have l := k.window.2.1
  have t : (T:ℤ)^4 < M := by
    have v : (T:ℤ)^4 < M.toNat := by exact_mod_cast l
    have g : 0 ≤ (T:ℤ)^4 := by positivity
    omega
  obtain ⟨u,v,i,j,A,B,w⟩ := Sprig.compression card p q k.window.1 t
  exact ⟨u,v,i,j,A,B,Z,T,k,w⟩

namespace Ready

theorem control (g : Ready w₀ u v i j M A B Z T) :
    0 < A.toNat ∧ 0 < B.toNat ∧
    T*A.toNat*B.toNat ≤ 4*M.toNat ∧ |(i:ℝ)| ≤ 4*(M.toNat:ℝ) ∧ |(j:ℝ)| ≤ 4*(M.toNat:ℝ) := by
  have d := g.pair.up
  have f := g.pair.vp
  have i₀ : |i| ≤ 4*(M.toNat:ℤ) :=
    (le_mul_of_one_le_right (abs_nonneg i) (by omega : 1 ≤ A)).trans
      (g.pair.first.trans (by omega))
  have j₀ : |j| ≤ 4*(M.toNat:ℤ) :=
    (le_mul_of_one_le_right (abs_nonneg j) (by omega : 1 ≤ B)).trans
      (g.pair.second.trans (by omega))
  refine ⟨by omega,by omega,?_,by exact_mod_cast i₀,by exact_mod_cast j₀⟩
  apply Int.ofNat_le.mp
  push_cast
  rw [Int.toNat_of_nonneg d.le,Int.toNat_of_nonneg f.le]
  exact g.pair.product.trans (by omega)

theorem basis (g : Ready w₀ u v i j M A B Z T)
    (s : GroveRind.Model a b c) (h : RealCurve a b c x w r) :
    let q := chip Z A.toNat B.toNat
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ GroveMyrtle.integral p ∧
      dx p ≤ side Z B.toNat ∧ dy p ≤ side Z A.toNat ∧ GroveMyrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  obtain ⟨d,f,l,n,m⟩ := g.control
  exact (g.bands.supply d f l).at_origin s h n m

theorem sample (g : Ready w₀ u v i j M A B Z T) (h : RealCurve a b c x w r)
    {σ ρ : ℝ} (nz : i*σ+j*ρ ≠ 0) (l : 64*((Z^3:ℕ):ℝ)^2*|i*σ+j*ρ| ≤ 1)
    {p : Poly} (n : p ≠ 0) (pr : Rooted p)
    (d : dx p ≤ side Z B.toNat) (e : dy p ≤ side Z A.toNat) :
    ∃ k : Fin (Z^3), ∃ t < jets Z A.toNat B.toNat,
      iteratedDeriv t (line p (drift x j (points _ σ k))
        (drift x (-i) (points _ ρ k))) 0 ≠ 0 := by
  obtain ⟨α,β,_⟩ := g.control
  exact h.order_test g.pair g.bands.window.2.2 (g.bands.ample β) (g.bands.ample α)
    (g.bands.total α β) nz l n d e pr

end Ready

end
end A366724.GroveKite
#print axioms A366724.GroveKite.prepare
#print axioms A366724.GroveKite.Ready.control
#print axioms A366724.GroveKite.Ready.basis
#print axioms A366724.GroveKite.Ready.sample
end

/- KiteResult -/
section
namespace A366724.GroveKite
open Finset
noncomputable section
open GroveWisp Lilt GroveRind Orchid
variable {ι : Type} {w₀ u v : ι → ℤ} {i j M A B : ℤ} {Z T : ℕ}
variable {x w : ℂ → ℂ} {r σ ρ : ℝ} {a b c : ℚ}

def ray (x : ℂ → ℂ) (p : Poly) (i j : ℤ) (s z : ℝ) :=
  line p (drift x j s) (drift x (-i) z)

structure Sample (x : ℂ → ℂ) (p : Poly) (i j : ℤ) (s z : ℝ)
    (Z A B m l : ℕ) : Prop where
  pn : p ≠ 0
  through : Rooted p
  whole : GroveMyrtle.integral p
  px : dx p ≤ side Z B
  py : dy p ≤ side Z A
  box : GroveMyrtle.box p ((Z:ℝ)^(2*chip Z A B))
  center : ((32*chip Z A B:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0
  positive : 0 < m
  height : m ≤ Z^3
  index : l < jets Z A B
  above : iteratedDeriv l (ray x p i j (m*s) (m*z)) 0 ≠ 0
  prior : ∀ n < l, iteratedDeriv n (ray x p i j (m*s) (m*z)) 0=0

theorem Ready.get (g : Ready w₀ u v i j M A B Z T) (s : GroveRind.Model a b c)
    (h : RealCurve a b c x w r) (nz : i*σ+j*ρ ≠ 0)
    (small : 64*((Z^3:ℕ):ℝ)^2*|i*σ+j*ρ| ≤ 1) :
    ∃ p m l, Sample x p i j σ ρ Z A.toNat B.toNat m l := by
  classical
  obtain ⟨p,n,z,t,l,k,y,q⟩ := g.basis s h
  obtain ⟨r,j₀,m,b⟩ := g.sample h nz small n z l k
  let m₀ := r.val+1
  let F := ray x p i j (m₀*σ) (m₀*ρ)
  have u (t : ℝ) : (m₀:ℝ)*t=points (Z^3) t r := by simp [m₀,points]
  have ex : ∃ j, iteratedDeriv j F 0 ≠ 0 :=
    ⟨j₀,by unfold F ray;rw [u,u];exact b⟩
  refine ⟨p,m₀,Nat.find ex,n,z,t,l,k,y,q,Nat.succ_pos _,r.isLt,?_,Nat.find_spec ex,?_⟩
  · apply lt_of_le_of_lt _ m
    apply Nat.find_min'
    unfold F ray;rw [u,u];exact b
  intro t v
  exact not_not.mp (Nat.find_min ex v)

end
end A366724.GroveKite
#check @A366724.GroveKite.Ready.get
#print axioms A366724.GroveKite.Ready.get
end
