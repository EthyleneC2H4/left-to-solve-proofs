import WispReach

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt Stem
variable {a b c T : ℝ} {x w : ℝ → ℝ} {J : ℕ}

def points (J : ℕ) (s : ℝ) (i : Fin J) := ((i.val:ℝ)+1)*s

theorem meet (h : Motion a b c x w) (s : ℝ)
    (f : ¬Function.Injective (fun i ↦ x (points J s i))) :
    ∃ r : ℕ, 0 < r ∧ r ≤ 2*J ∧ x (r*s)=0 := by
  have e : ∃ i j : Fin J, i.val < j.val ∧ x (points J s j)=x (points J s i) := by
    unfold Function.Injective at f
    push Not at f
    obtain ⟨i,j,k,t⟩ := f
    rcases lt_or_gt_of_ne (show i.val ≠ j.val from fun q ↦ t (Fin.ext q)) with l|l
    · exact ⟨i,j,l,k.symm⟩
    exact ⟨j,i,l,k⟩
  obtain ⟨i,j,r,k⟩ := e
  rcases h.equal k with p|p
  · refine ⟨j.val+i.val+2,by omega,by omega,?_⟩
    rw [show ((j.val+i.val+2:ℕ):ℝ)*s=points J s j+points J s i by
      unfold points;push_cast;ring]
    exact p
  refine ⟨j.val-i.val,by omega,by omega,?_⟩
  rw [show ((j.val-i.val:ℕ):ℝ)*s=points J s j-points J s i by
    unfold points;rw [Nat.cast_sub r.le];ring]
  exact p

theorem distinguish (h : Cycle a b c x w T) (s z : ℝ) (i j : ℤ)
    (n : i*s+j*z ≠ 0) (m : 64*(J:ℝ)^2*|i*s+j*z| ≤ 1) :
    Function.Injective (fun r ↦ x (points J s r)) ∨
    Function.Injective (fun r ↦ x (points J z r)) := by
  by_contra! f
  obtain ⟨u,g,b₁,l⟩ := meet h.run s f.1
  obtain ⟨v,r,b₂,k⟩ := meet h.run z f.2
  have eq : x ((u:ℝ)*v*(i*s+j*z))=0 := by
    rw [show (u:ℝ)*v*(i*s+j*z)=(i:ℝ)*(v*(u*s))+(j:ℝ)*(u*(v*z)) by ring]
    rw [(((h.run.period k).nat_mul u).int_mul j) _,(((h.run.period l).nat_mul v).int_mul i).eq]
    exact h.run.x0
  apply h.nonzero (mul_ne_zero (by positivity) n) _ eq
  rw [abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ u*v)]
  have e : (u:ℝ)*v ≤ 4*J^2 := by
    exact_mod_cast (show u*v ≤ 4*J^2 by nlinarith only [Nat.mul_le_mul b₁ b₂])
  linarith only [mul_le_mul_of_nonneg_right e (abs_nonneg ((i:ℝ)*s+j*z)),m,h.lo]

end
end A366724.Wisp
#print axioms A366724.Wisp.meet
#print axioms A366724.Wisp.distinguish
