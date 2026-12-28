import StemTiny
import StemPos

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
def RealMark (a b c : ℝ) (p q : ℂ) :=
  ∃ y d : ℝ, p=y*q ∧ q=(d:ℂ) ∧ 1 ≤ d ∧ 0 ≤ y ∧ 0 ≤ rhs a b c y

variable {x w : ℂ → ℂ} {a b c : ℝ}

theorem params_unit (k : Params a b c) : Unit a b c := by
  constructor
  · rw [Complex.norm_real,Real.norm_eq_abs];linarith only [k.small]
  · rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
    exact ⟨k.first,by linarith only [k.upper]⟩
  rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
  exact ⟨k.second,by linarith only [k.neg]⟩

theorem off_axis (k : Params a b c) (s : Seed a b c x w) :
    ∀ᶠ t in 𝓝 (0:ℂ), conj t=t → RealMark a b c (x t) 1 := by
  have g : ∀ᶠ t in 𝓝 (0:ℂ), ‖x t‖ < 1/4 :=
    s.reg.continuousAt.norm.eventually (gt_mem_nhds (by norm_num [s.x0]))
  obtain ⟨m,n⟩ := real_seed s (by simp) (by simp) (by simp)
  filter_upwards [g,m,n,s.near] with t r hx hw l
  intro h
  rw [h] at hx hw
  obtain ⟨y,yy⟩ := Complex.conj_eq_iff_real.mp hx
  obtain ⟨v,vv⟩ := Complex.conj_eq_iff_real.mp hw
  have e := l.energy
  rw [vv,yy] at e
  have p : v^2=rhs a b c y := by
    apply Complex.ofReal_injective
    unfold rhs curve at *
    push_cast
    exact e
  have q : 0 ≤ rhs a b c y := by rw [← p];positivity
  rw [yy,Complex.norm_real,Real.norm_eq_abs] at r
  exact ⟨y,1,by rw [yy,mul_one],by simp,le_rfl,
    nonneg_of_mul_nonneg_left q (k.gate r.le),q⟩

theorem real_next (k : Params a b c) {p q : ℂ} (m : RealMark a b c p q) :
    RealMark a b c (high a b c p q) (low a b c p q) := by
  obtain ⟨y,d,h,rfl,r,t,e⟩ := m
  obtain ⟨j,f⟩ := k.forward t e
  have l := k.den t
  have n := lt_of_lt_of_le zero_lt_one l
  refine ⟨twice a b c y,bot a b c y*d^4,?_,?_,one_le_mul_of_one_le_of_one_le l
    (one_le_pow₀ r),j,f⟩
  · rw [h,high_id,low_id,← mul_assoc]
    congr 1
    have v : twice a b c y*bot a b c y=top a b c y := div_mul_cancel₀ _ n.ne'
    apply Eq.symm
    unfold bot top base rhs curve at v ⊢
    exact_mod_cast v
  rw [h,low_id]
  unfold bot base
  push_cast
  rfl

theorem RealMark.norm {p q : ℂ} (m : RealMark a b c p q) : 1 ≤ ‖q‖ := by
  obtain ⟨y,d,_,rfl,e,_⟩ := m
  rw [Complex.norm_real,Real.norm_eq_abs,abs_of_pos (lt_of_lt_of_le zero_lt_one e)]
  exact e

end
end A366724.Stem
#print axioms A366724.Stem.params_unit
#print axioms A366724.Stem.off_axis
#print axioms A366724.Stem.real_next
#print axioms A366724.Stem.RealMark.norm
