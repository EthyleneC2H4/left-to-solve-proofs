import WispGlobal

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt Stem

structure RealCurve (a b c : ℚ) (x w : ℂ → ℂ) (T : ℝ) : Prop where
  ellipse : (model a b c).IsElliptic
  parameters : Params a b c
  flow : Wide a b c x w
  cycle : Cycle a b c (re x) (re w) T

theorem on_data {d : Lilt.Data} (f : d.chosen) :
    ∃ x w T, RealCurve d.A d.B d.C x w T := by
  obtain ⟨_,i,j,k,l,m,n⟩ := Lilt.parameters f
  have p : Params d.A d.B d.C := by
    constructor
    · rcases f with rfl|rfl <;> norm_num [Lilt.Data.A,Lilt.bay,Lilt.vale,abs_of_neg,abs_of_pos]
    · exact_mod_cast i
    · exact_mod_cast j
    · exact_mod_cast k
    · exact_mod_cast l
    · exact_mod_cast m
    · exact_mod_cast n
  obtain ⟨x,w,v⟩ := wide p
  obtain ⟨T,t⟩ := Stem.cycle (v.motion p)
  exact ⟨x,w,T,Lilt.elliptic f,p,v,t⟩

variable {a b c : ℚ} {x w : ℂ → ℂ} {T : ℝ}

theorem RealCurve.order_test (h : RealCurve a b c x w T)
    {ι : Type} {w₀ u v : ι → ℤ} {i j A B M : ℤ} {U X J n : ℕ}
    (z : Sprig.Two w₀ M U u v i j A B) (l : 64*X < U^2)
    (q : J+2 ≤ X*B.toNat^2) (r : J+2 ≤ X*A.toNat^2)
    (d : 12*(X*B.toNat^2)*(X*A.toNat^2) < J*n)
    {s y : ℝ} (nz : i*s+j*y ≠ 0) (small : 64*(J:ℝ)^2*|i*s+j*y| ≤ 1)
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ X*B.toNat^2) (py : dy p ≤ X*A.toNat^2)
    (good : Rooted p) : ∃ k : Fin J, ∃ t < n, iteratedDeriv t (line p
      (drift x j (points J s k)) (drift x (-i) (points J y k))) 0 ≠ 0 := by
  let := h.ellipse
  exact full_points h.flow h.cycle z.an z.bn z.pr q r (Quill.margin z l) d nz small pn px py good

end
end A366724.Wisp
#print axioms A366724.Wisp.on_data
#print axioms A366724.Wisp.RealCurve.order_test

