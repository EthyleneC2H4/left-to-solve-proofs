import CrestPoints

/- CrestAlgebra -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}
variable {f : Lilt.Data} {θ η R S : ℝ}

theorem numbers (b : f.chosen) (z : Rind.Basis) :
    (0:ℝ) < f.q ∧ Cost z f.q 128 ∧ Cost z f.a (2^40) ∧
    Cost z f.b (2^40) ∧ Cost z f.c (2^40) := by
  refine ⟨?_,(integer z f.q).weak ?_,(integer z f.a).weak ?_,
    (integer z f.b).weak ?_,(integer z f.c).weak ?_⟩ <;>
    rcases b with rfl|rfl <;> norm_num [bay,vale]

def pol (f : Lilt.Data) (R S : ℝ) :=
  (f.q:ℝ)^2*(R*S^3+f.a*R^2*S^2+f.b*R^3*S+f.c*R^4)

theorem derived (p : f.chosen) (s : 0 < S)
    (e : η^2=rhs (f.A:ℝ) f.B f.C ((f.q:ℝ)^2*R/S)) :
    (S^2*η)^2=pol f R S := by
  have g := (numbers p (six 0 0)).1
  rw [mul_pow,e]
  unfold rhs curve pol Data.A Data.B Data.C
  push_cast
  field_simp

set_option exponentiation.threshold 512 in
theorem expense (p : f.chosen) (c : Cost z R (2^100)) (d : Cost z S (2^100)) :
    Cost z ((f.q:ℝ)^2*R) (2^256) ∧ Cost z (pol f R S) ((2^256)^2) := by
  obtain ⟨_,q,a,b,y⟩ := numbers p z
  have k := (((c.times (d.pow 3)).plus ((a.times (c.pow 2)).times (d.pow 2))).plus
    ((b.times (c.pow 3)).times d)).plus (y.times (c.pow 4))
  exact ⟨((q.pow 2).times c).weak (by norm_num),
    ((q.pow 2).times k).weak (by norm_num)⟩

end
end A366724.Crest
#print axioms A366724.Crest.numbers
#print axioms A366724.Crest.derived
#print axioms A366724.Crest.expense
end

/- CrestGet -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}
variable {f : Lilt.Data} {θ η R S : ℝ}

theorem get (h : RealCurve f.A f.B f.C x w r) (p : f.chosen)
    (s : 0 < S) (rp : 0 ≤ R) (e : 0 ≤ rhs (f.A:ℝ) f.B f.C ((f.q:ℝ)^2*R/S))
    (t : ∀ η, Cost (six θ η) R (2^100) ∧ Cost (six θ η) S (2^100)) :
    ∃ z : Rind.Basis, z 0=1 ∧ Target z x w ((f.q:ℝ)^2*R/S) := by
  obtain ⟨a,i,v⟩ := h.cycle.range (by positivity) e
  have l := h.cycle.run.energy a
  rw [v] at l
  obtain ⟨b,c⟩ := t (S^2*re w a)
  obtain ⟨m,n⟩ := expense p b c
  refine ⟨_,first θ (S^2*re w a),?_⟩
  apply realize (H:=2^256) h i v s (c.weak (pow_le_pow_right₀ (by norm_num) (by decide)))
    _ _ (one_le_pow₀ (by norm_num)) (pow_le_pow_right₀ (by norm_num) (by decide))
  · rwa [mul_div_cancel₀ _ s.ne']
  apply paired _ (one_le_pow₀ (one_le_pow₀ (by norm_num)))
  rw [derived p s l]
  exact n

end
end A366724.Crest
#print axioms A366724.Crest.get
end
