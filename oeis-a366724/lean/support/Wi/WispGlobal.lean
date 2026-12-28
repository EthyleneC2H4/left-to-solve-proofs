import WispSeparate

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt Stem

variable {A B D T : ℝ} {x w : ℂ → ℂ} {a b : ℤ} {J : ℕ}

theorem full_points {a₀ b₀ c₀ : ℚ} [(model a₀ b₀ c₀).IsElliptic]
    (f : Wide a₀ b₀ c₀ x w) (t : Cycle a₀ b₀ c₀ (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (g : a.natAbs.Coprime b.natAbs)
    {d e n : ℕ} (l : J+2 ≤ d) (r : J+2 ≤ e)
    (k : d < a.natAbs^2 ∨ e < b.natAbs^2) (u : 12*d*e < J*n)
    {s z : ℝ} (ne : a*s+b*z ≠ 0) (m : 64*(J:ℝ)^2*|a*s+b*z| ≤ 1)
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ d) (py : dy p ≤ e) (pr : Rooted p) :
    ∃ i : Fin J, ∃ j < n, iteratedDeriv j (line p
      (drift x b (points J s i)) (drift x (-a) (points J z i))) 0 ≠ 0 := by
  have o := distinguish t s z a b ne m
  exact many (a:=-a) (b:=b) f t (neg_ne_zero.mpr an) bn
    (by rw [Int.natAbs_neg];exact g)
    (by rwa [Fintype.card_fin]) (by rwa [Fintype.card_fin])
    (by rwa [Int.natAbs_neg]) (by rwa [Fintype.card_fin]) _ _ o pn px py pr

end
end A366724.Wisp
#print axioms A366724.Wisp.full_points

