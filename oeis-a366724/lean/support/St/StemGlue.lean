import StemPatch

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate
variable {a b c r d : ℝ} {x w p q u v : ℂ → ℂ}

theorem Patch.shrink (h : Patch a b c x r p q) (ds : 0 < d) (dr : d ≤ r) :
    Patch a b c x d p q :=
  ⟨ds,fun t l ↦ h.ap t (l.trans_le dr),fun t l ↦ h.aq t (l.trans_le dr),h.agree,
    fun t l ↦ h.small t (l.trans_le dr),fun t l ↦ h.real t (l.trans_le dr)⟩

theorem expanded (k : Params a b c) (s : Seed a b c x w) (dr : 0 < d) :
    ExistsPatch a b c x d := by
  obtain ⟨r,t,m⟩ := local_patch k s
  have grow (n : ℕ) : ExistsPatch a b c x (2^n*r) := by
    induction n with
    | zero => simpa using m
    | succ n ih =>
      obtain ⟨p,q,h⟩ := ih
      rw [pow_succ',mul_assoc]
      exact h.double k s
  obtain ⟨n,u⟩ := pow_unbounded_of_one_lt (d/r) (by norm_num : (1:ℝ) < 2)
  obtain ⟨p,q,l⟩ := grow n
  exact ⟨p,q,l.shrink dr ((div_lt_iff₀ t).mp u).le⟩

theorem compatible (h : Patch a b c x r p q) (k : Patch a b c x d u v)
    {t : ℂ} (hr : ‖t‖ < r) (hd : ‖t‖ < d) : p t*v t=u t*q t := by
  let B := Metric.ball (0:ℂ) (min r d)
  have g (z : ℂ) (e : z ∈ B) : ‖z‖ < r ∧ ‖z‖ < d := by simpa [B] using e
  have f : AnalyticOnNhd ℂ (p*v) B :=
    fun z e ↦ (h.ap z (g z e).1).mul (k.aq z (g z e).2)
  have l : AnalyticOnNhd ℂ (u*q) B :=
    fun z e ↦ (k.ap z (g z e).2).mul (h.aq z (g z e).1)
  have e : p*v =ᶠ[𝓝 0] u*q := by
    filter_upwards [h.agree,k.agree] with z m n
    rw [Pi.mul_apply,Pi.mul_apply,m,n];ring
  exact f.eqOn_of_preconnected_of_eventuallyEq l (convex_ball _ _).isPreconnected
    (Metric.mem_ball_self (lt_min h.pos k.pos)) e (by simpa [B] using And.intro hr hd)

def Matches (a b c : ℝ) (x y : ℂ → ℂ) :=
  ∀ r p q, Patch a b c x r p q → ∀ t, ‖t‖ < r → q t ≠ 0 → y t=p t/q t

theorem glue (a b c : ℝ) (x : ℂ → ℂ) : ∃ y, Matches a b c x y := by
  have one (t : ℂ) : ∃ s : ℂ, ∀ r p q, Patch a b c x r p q → ‖t‖ < r → q t ≠ 0 →
      s=p t/q t := by
    by_cases l : ∃ r p q, Patch a b c x r p q ∧ ‖t‖ < r ∧ q t ≠ 0
    · obtain ⟨r,p,q,h,e,f⟩ := l
      refine ⟨p t/q t,?_⟩
      intro d u v k i j
      exact (div_eq_div_iff f j).mpr (compatible h k e i)
    exact ⟨0,fun r p q h e f ↦ (l ⟨r,p,q,h,e,f⟩).elim⟩
  choose y h using one
  exact ⟨y,fun r p q e t u v ↦ h t r p q e u v⟩

end
end A366724.Stem
#print axioms A366724.Stem.expanded
#print axioms A366724.Stem.compatible
#print axioms A366724.Stem.glue
