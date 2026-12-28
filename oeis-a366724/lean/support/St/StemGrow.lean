import StemTight
import Mathlib.Analysis.Complex.ExponentialBounds

namespace A366724.Stem
open Lilt
noncomputable section

variable {a b c p q : ℂ} {s R : ℝ}

theorem far (t : Unit a b c) (h : ‖p‖ ≤ R) (k : ‖q‖ ≤ R) :
    ‖high a b c p q‖ ≤ 16*R^4 ∧ ‖low a b c p q‖ ≤ 16*R^4 := by
  constructor
  · apply (first t h k).trans
    exact le_of_eq (by ring)
  apply (second t h k).trans
  exact le_of_eq (by ring)

def Mark (p q : ℂ) (s : ℝ) :=
  (s ≤ 1/64 → ‖p‖ ≤ smallP s ∧ ‖q‖ ≤ smallQ s) ∧
  (1/64 < s → ‖p‖ ≤ Real.exp (1024*s)/3 ∧ ‖q‖ ≤ Real.exp (1024*s)/3)

theorem warm (u : 0 ≤ s) (v : s ≤ 1/64) :
    smallP s ≤ 2 ∧ smallQ s ≤ 2 := by
  unfold smallP smallQ
  have e := mul_le_mul v v u (by norm_num)
  constructor <;> linarith only [e,v,u]

theorem rise (h : 1/64 < s) : (16:ℝ)*2^4 ≤ Real.exp (1024*s)/3 := by
  have w : (2:ℝ)^16 ≤ Real.exp 16 := by
    have l := pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_two.le 16
    rw [← Real.exp_nat_mul] at l
    norm_num at l ⊢
    exact l
  have e := w.trans (Real.exp_le_exp.mpr (by linarith only [h] : (16:ℝ) ≤ 1024*s))
  linarith only [e]

theorem again (s : ℝ) :
    16*(Real.exp (1024*s)/3)^4 ≤ Real.exp (1024*(4*s))/3 := by
  rw [show 1024*(4*s)=(4:ℕ)*(1024*s) by push_cast;ring,Real.exp_nat_mul]
  linarith only [show 0 ≤ (Real.exp (1024*s))^4 by positivity]

theorem amplify (t : Unit a b c) (u : 0 ≤ s) (m : Mark p q s) :
    Mark (high a b c p q) (low a b c p q) (4*s) := by
  constructor
  · intro h
    obtain ⟨x,y⟩ := m.1 (by linarith only [h])
    have v : s ≤ 1/256 := by linarith only [h]
    exact ⟨(first t x y).trans (small_first u v),(second t x y).trans (small_second u v)⟩
  intro l
  rcases le_or_gt s (1/64) with e|e
  · obtain ⟨x,y⟩ := m.1 e
    obtain ⟨w,z⟩ := warm u e
    obtain ⟨r,f⟩ := far t (x.trans w) (y.trans z)
    exact ⟨r.trans (rise l),f.trans (rise l)⟩
  obtain ⟨x,y⟩ := m.2 e
  obtain ⟨r,f⟩ := far t x y
  exact ⟨r.trans (again s),f.trans (again s)⟩

theorem Mark.all (u : 0 ≤ s) (m : Mark p q s) :
    ‖p‖ ≤ 2*Real.exp (1024*s) ∧ ‖q‖ ≤ 2*Real.exp (1024*s) := by
  have z := Real.one_le_exp (by positivity : 0 ≤ 1024*s)
  rcases le_or_gt s (1/64) with l|l
  · obtain ⟨a,b⟩ := m.1 l
    obtain ⟨f,g⟩ := warm u l
    constructor <;> linarith
  obtain ⟨a,b⟩ := m.2 l
  constructor <;> linarith

end
end A366724.Stem
#print axioms A366724.Stem.amplify
#print axioms A366724.Stem.Mark.all
