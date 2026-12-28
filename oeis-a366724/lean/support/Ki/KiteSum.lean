import KiteBuild
import RindTower

namespace A366724.Kite
open Finset
noncomputable section
open Polynomial Orchid Rind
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
end A366724.Kite
#print axioms A366724.Kite.read
#print axioms A366724.Kite.row
