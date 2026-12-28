import OrchidBound

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

structure Short (x : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ x 0
  order : analyticOrderAt (fun z ↦ x z-x 0) 0 ≤ 2

def rootsAt (p : Polynomial ℚ) (x : ℂ) :=
  rootMultiplicity x (p.map (algebraMap ℚ ℂ))

theorem mass {ι : Type} [Fintype ι] (x : ι → ℂ) (p : Polynomial ℚ)
    (d : Function.Injective x) : ∑ i, rootsAt p (x i) ≤ p.natDegree := by
  classical
  let t := p.map (algebraMap ℚ ℂ)
  let S := Finset.univ.image x
  let U := S ∪ t.roots.toFinset
  have e : ∑ r ∈ U, Multiset.count r t.roots=t.roots.card :=
    Multiset.sum_count_eq_card fun r k ↦ Finset.mem_union_right _ (Multiset.mem_toFinset.mpr k)
  calc
    _ = ∑ r ∈ S, Multiset.count r t.roots := by
      rw [Finset.sum_image d.injOn]
      simp only [count_roots,rootsAt,t]
    _ ≤ ∑ r ∈ U, Multiset.count r t.roots :=
      Finset.sum_le_sum_of_subset (Finset.subset_union_left)
    _ ≤ _ := by rw [e];exact t.card_roots'.trans natDegree_map_le

theorem bill (x : ℂ) (p : Polynomial ℚ) : rootsAt p x ≤ p.natDegree := by
  simpa using mass (fun _ : Fin 1 ↦ x) p (fun i j _ ↦ Subsingleton.elim i j)

theorem mono {x : ℂ → ℂ} (h : Short x) {p : Polynomial ℚ} (n : p ≠ 0) :
    analyticOrderAt (fun z ↦ aeval (x z) p) 0 ≤ ((2*rootsAt p (x 0):ℕ):ℕ∞) := by
  let t := p.map (algebraMap ℚ ℂ)
  have e (z : ℂ) : aeval (x z) p=aeval (x z) t := by
    unfold t
    rw [coe_aeval_eq_eval,eval_map,aeval_def]
  have k : t ≠ 0 := Polynomial.map_ne_zero n
  obtain ⟨q,g,w⟩ := t.exists_eq_pow_rootMultiplicity_mul_and_not_dvd k (x 0)
  have r : aeval (x 0) q ≠ 0 := fun i ↦ w (dvd_iff_isRoot.mpr i)
  have l : analyticOrderAt (fun z ↦ aeval (x z) q) 0=0 :=
    analyticOrderAt_eq_zero.mpr (Or.inr r)
  have u : AnalyticAt ℂ (fun z ↦ aeval (x z) q) 0 := by
    clear g w r l
    induction q using Polynomial.induction_on' with
    | add p q i j => simp only [map_add];exact i.add j
    | monomial n a =>
      simp only [← C_mul_X_pow_eq_monomial,map_mul,aeval_C,map_pow,aeval_X]
      exact analyticAt_const.mul (h.reg.pow _)
  let a := fun z ↦ x z-x 0
  have b : AnalyticAt ℂ a 0 := h.reg.sub analyticAt_const
  have y : (fun z ↦ aeval (x z) p) = a^(rootsAt p (x 0))*(fun z ↦ aeval (x z) q) := by
    ext1 z
    rw [e]
    conv_lhs => rw [g]
    simp [a,rootsAt,t]
  rw [y,analyticOrderAt_mul (b.pow _) u,l,add_zero,analyticOrderAt_pow b,nsmul_eq_mul]
  rw [mul_comm 2,Nat.cast_mul,Nat.cast_ofNat]
  exact mul_le_mul_right h.order _

end
end A366724.Wisp
#print axioms A366724.Wisp.mass
#print axioms A366724.Wisp.bill
#print axioms A366724.Wisp.mono

