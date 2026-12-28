import WispRate

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt Stem
variable {A B D : ℚ} {x w : ℂ → ℂ} {a b : ℤ} {T : ℝ}

theorem family_at (h : Wide A B D x w) (t : Cycle A B D (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (s r : ℝ) :
    Stream (C (firstPoly A B D b.natAbs)) ((firstPoly A B D a.natAbs).map C)
      (C (secondPoly A B D b.natAbs)) ((secondPoly A B D a.natAbs).map C)
      (drift x b s) (drift x a r) (vel w b s) (vel w a r) := by
  refine ⟨translated_short h t bn _,translated_short h t an _,vel_reg h _ _,vel_reg h _ _,?_⟩
  filter_upwards [drift_point h s b,drift_point h r a] with z i j
  refine ⟨i.1,j.1,?_,?_,?_,?_⟩
  · rw [line_C];exact i.2.1
  · rw [Lilt.line_Y];exact j.2.1
  · rw [line_C];exact i.2.2
  rw [Lilt.line_Y];exact j.2.2

theorem separate {ι : Type} (x : ℂ → ℂ) (b : ℤ) (s : ι → ℝ)
    (u : Function.Injective (fun j ↦ re x (s j))) :
    Function.Injective (fun j ↦ drift x b (s j) 0) := by
  intro i j e
  apply u
  simp only [drift,mul_zero,zero_add] at e
  exact congrArg Complex.re e

theorem many [(model A B D).IsElliptic] {ι : Type} [Fintype ι]
    (h : Wide A B D x w) (t : Cycle A B D (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (g : a.natAbs.Coprime b.natAbs)
    {d e n : ℕ} (l : Fintype.card ι+2 ≤ d) (r : Fintype.card ι+2 ≤ e)
    (k : d < a.natAbs^2 ∨ e < b.natAbs^2) (f : 12*d*e < Fintype.card ι*n)
    (s z : ι → ℝ) (distinct : Function.Injective (fun i ↦ re x (s i)) ∨
      Function.Injective (fun i ↦ re x (z i)))
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ d) (py : dy p ≤ e) (pr : Rooted p) :
    ∃ i : ι, ∃ j < n, iteratedDeriv j (line p (drift x b (s i)) (drift x a (z i))) 0 ≠ 0 := by
  have c := h.root
  push_cast at c
  exact spare (ι:=ι) (x:=fun i ↦ drift x b (s i)) (y:=fun i ↦ drift x a (z i))
    (u:=fun i ↦ vel w b (s i)) (v:=fun i ↦ vel w a (z i))
    ⟨poly_sizes _ _ _ _ _,fun i ↦ family_at h t an bn (s i) (z i),
      distinct.imp (separate x b s) (separate x a z)⟩ pn
    (avoid c g (Int.natAbs_pos.mpr an) (Int.natAbs_pos.mpr bn) k pn px py pr) px py l r f

end
end A366724.Wisp
#print axioms A366724.Wisp.family_at
#print axioms A366724.Wisp.many
