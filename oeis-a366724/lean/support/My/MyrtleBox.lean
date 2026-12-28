import MyrtleCircle
import OrchidSize

namespace A366724.Myrtle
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
end A366724.Myrtle
#print axioms A366724.Myrtle.on_circle
#print axioms A366724.Myrtle.on_product
#print axioms A366724.Myrtle.factors
#print axioms A366724.Myrtle.first_step
