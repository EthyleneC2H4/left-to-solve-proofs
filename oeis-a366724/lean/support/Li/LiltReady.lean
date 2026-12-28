import LiltSpeed
import QuillZero

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

open Polynomial Orchid
variable {a b c : ℚ} {x w : ℂ → ℂ}

theorem fast_reg (p : Seed a b c x w) (n : ℕ) : AnalyticAt ℂ (fast w n) 0 :=
  analyticAt_const.mul (sample_reg p.vel n)

theorem start (p : Seed a b c x w) {n m : ℕ} (np : 0 < n) (mp : 0 < m) :
    Start (C (firstPoly a b c n)) ((firstPoly a b c m).map C)
      (C (secondPoly a b c n)) ((secondPoly a b c m).map C)
      (samples x n) (samples x m) (fast w n) (fast w m) := by
  have stage : Orbit (C (firstPoly a b c n)) ((firstPoly a b c m).map C)
      (C (secondPoly a b c n)) ((secondPoly a b c m).map C)
      (samples x n) (samples x m) (fast w n) (fast w m) := by
    refine ⟨poly_system _ _ _ _ _,sample_reg p.reg _,sample_reg p.reg _,fast_reg p _,
      fast_reg p _,by simp [fast,p.w0],by simp [fast,p.w0],?_⟩
    filter_upwards [scaled p n,scaled p m] with t i j
    refine ⟨i.1,j.1,?_,?_,?_,?_⟩
    · rw [line_C];exact i.2.1
    · rw [Lilt.line_Y];exact j.2.1
    · rw [line_C];exact i.2.2
    rw [Lilt.line_Y];exact j.2.2
  exact ⟨stage,poly_sizes _ _ _ _ _,by simp [samples,p.x0],by simp [samples,p.x0],
    sample_rate p np,sample_rate p mp⟩

theorem finite_order [(model a b c).IsElliptic] (p : Seed a b c x w)
    {m n : ℕ} (co : m.Coprime n) (mp : 0 < m) (np : 0 < n)
    {d e : ℕ} (dp : 0 < d) (ep : 0 < e) (sk : d < m^2 ∨ e < n^2)
    {q : Poly} (nz : q ≠ 0) (xd : dx q ≤ d) (ye : dy q ≤ e) :
    ∃ i ≤ 17*d*e, iteratedDeriv i (line q (samples x n) (samples x m)) 0 ≠ 0 := by
  by_contra! k
  exact nz ((arc p).no_flat co mp np (start p np mp) dp ep sk xd ye k)

theorem point_bound [(model a b c).IsElliptic] (p : Seed a b c x w)
    {ι : Type} {w₀ u v : ι → ℤ} {i j A B M : ℤ} {T J : ℕ}
    (h : Sprig.Two w₀ M T u v i j A B) (l : 64*J < T^2) (jp : 0 < J)
    {q : Poly} (nz : q ≠ 0) (xd : dx q ≤ J*B.toNat^2) (ye : dy q ≤ J*A.toNat^2) :
    ∃ k ≤ 17*(J*B.toNat^2)*(J*A.toNat^2),
      iteratedDeriv k (line q (samples x j.natAbs) (samples x i.natAbs)) 0 ≠ 0 :=
  Quill.nonzero h l jp (arc p)
    (start p (Int.natAbs_pos.mpr h.bn) (Int.natAbs_pos.mpr h.an)) nz xd ye

end
end A366724.Lilt
#print axioms A366724.Lilt.start
#print axioms A366724.Lilt.finite_order
#print axioms A366724.Lilt.point_bound
