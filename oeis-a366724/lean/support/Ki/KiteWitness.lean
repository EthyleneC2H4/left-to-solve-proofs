import KiteGrid
import KiteMain

namespace A366724.Kite
open Finset
noncomputable section

open Wisp Lilt Rind Orchid
variable {ι : Type} {w₀ u v : ι → ℤ} {i j M A B : ℤ} {Z T : ℕ}
variable {x w : ℂ → ℂ} {r : ℝ} {a b c : ℚ}

structure Ready (w₀ u v : ι → ℤ) (i j M A B : ℤ) (Z T : ℕ) : Prop where
  bands : Bands Z T M.toNat
  pair : Sprig.Two w₀ M T u v i j A B

theorem prepare [Fintype ι] (card : Fintype.card ι ≤ 5) (p : Sprig.Peak w₀ M)
    (q : ∃ j, |w₀ j|=1) (m : 2^1280 ≤ M.toNat) :
    ∃ u v i j A B Z T, Ready w₀ u v i j M A B Z T := by
  obtain ⟨Z,T,k⟩ := pick_band m
  have l := k.window.2.1
  have t : (T:ℤ)^4 < M := by
    have v : (T:ℤ)^4 < M.toNat := by exact_mod_cast l
    have g : 0 ≤ (T:ℤ)^4 := by positivity
    omega
  obtain ⟨u,v,i,j,A,B,w⟩ := Sprig.compression card p q k.window.1 t
  exact ⟨u,v,i,j,A,B,Z,T,k,w⟩

namespace Ready

theorem control (g : Ready w₀ u v i j M A B Z T) :
    0 < A.toNat ∧ 0 < B.toNat ∧
    T*A.toNat*B.toNat ≤ 4*M.toNat ∧ |(i:ℝ)| ≤ 4*(M.toNat:ℝ) ∧ |(j:ℝ)| ≤ 4*(M.toNat:ℝ) := by
  have d := g.pair.up
  have f := g.pair.vp
  have i₀ : |i| ≤ 4*(M.toNat:ℤ) :=
    (le_mul_of_one_le_right (abs_nonneg i) (by omega : 1 ≤ A)).trans
      (g.pair.first.trans (by omega))
  have j₀ : |j| ≤ 4*(M.toNat:ℤ) :=
    (le_mul_of_one_le_right (abs_nonneg j) (by omega : 1 ≤ B)).trans
      (g.pair.second.trans (by omega))
  refine ⟨by omega,by omega,?_,by exact_mod_cast i₀,by exact_mod_cast j₀⟩
  apply Int.ofNat_le.mp
  push_cast
  rw [Int.toNat_of_nonneg d.le,Int.toNat_of_nonneg f.le]
  exact g.pair.product.trans (by omega)

theorem basis (g : Ready w₀ u v i j M A B Z T)
    (s : Rind.Model a b c) (h : RealCurve a b c x w r) :
    let q := chip Z A.toNat B.toNat
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ Myrtle.integral p ∧
      dx p ≤ side Z B.toNat ∧ dy p ≤ side Z A.toNat ∧ Myrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  obtain ⟨d,f,l,n,m⟩ := g.control
  exact (g.bands.supply d f l).at_origin s h n m

theorem sample (g : Ready w₀ u v i j M A B Z T) (h : RealCurve a b c x w r)
    {σ ρ : ℝ} (nz : i*σ+j*ρ ≠ 0) (l : 64*((Z^3:ℕ):ℝ)^2*|i*σ+j*ρ| ≤ 1)
    {p : Poly} (n : p ≠ 0) (pr : Rooted p)
    (d : dx p ≤ side Z B.toNat) (e : dy p ≤ side Z A.toNat) :
    ∃ k : Fin (Z^3), ∃ t < jets Z A.toNat B.toNat,
      iteratedDeriv t (line p (drift x j (points _ σ k))
        (drift x (-i) (points _ ρ k))) 0 ≠ 0 := by
  obtain ⟨α,β,_⟩ := g.control
  exact h.order_test g.pair g.bands.window.2.2 (g.bands.ample β) (g.bands.ample α)
    (g.bands.total α β) nz l n d e pr

end Ready

end
end A366724.Kite
#print axioms A366724.Kite.prepare
#print axioms A366724.Kite.Ready.control
#print axioms A366724.Kite.Ready.basis
#print axioms A366724.Kite.Ready.sample
