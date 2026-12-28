import StemReal

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
structure Patch (a b c : ℝ) (x : ℂ → ℂ) (r : ℝ) (p q : ℂ → ℂ) : Prop where
  pos : 0 < r
  ap : ∀ t, ‖t‖ < r → AnalyticAt ℂ p t
  aq : ∀ t, ‖t‖ < r → AnalyticAt ℂ q t
  agree : ∀ᶠ t in 𝓝 (0:ℂ), p t=x t*q t
  small : ∀ t, ‖t‖ < r → Mark (p t) (q t) (‖t‖^2)
  real : ∀ t, ‖t‖ < r → conj t=t → RealMark a b c (p t) (q t)

def ExistsPatch (a b c : ℝ) (x : ℂ → ℂ) (r : ℝ) : Prop := ∃ p q, Patch a b c x r p q

variable {x w p q : ℂ → ℂ} {a b c r : ℝ}

theorem local_patch (k : Params a b c) (s : Seed a b c x w) :
    ∃ r : ℝ, 0 < r ∧ ExistsPatch a b c x r := by
  obtain ⟨r,d,u⟩ := Metric.mem_nhds_iff.mp
    (s.reg.eventually_analyticAt.and ((warm_seed s).and (off_axis k s)))
  have e (t : ℂ) (v : ‖t‖ < r) := u (show t ∈ Metric.ball (0:ℂ) r by simpa using v)
  refine ⟨r,d,x,fun _ ↦ 1,d,fun t v ↦ (e t v).1,fun _ _ ↦ analyticAt_const,
    by simp,fun t v ↦ (e t v).2.1,fun t v ↦ (e t v).2.2⟩

theorem half (t : ℂ) : ‖t/2‖=‖t‖/2 := by rw [norm_div];norm_num

theorem Patch.double (k : Params a b c) (s : Seed a b c x w)
    (l : Patch a b c x r p q) : ExistsPatch a b c x (2*r) := by
  let y := fun t : ℂ ↦ p (t/2)
  let z := fun t : ℂ ↦ q (t/2)
  have m (t : ℂ) (h : ‖t‖ < 2*r) : ‖t/2‖ < r := by rw [half];linarith
  have g (t : ℂ) : AnalyticAt ℂ (fun u : ℂ ↦ u/2) t :=
    analyticAt_id.div analyticAt_const (by norm_num)
  have yy (t : ℂ) (h : ‖t‖ < 2*r) : AnalyticAt ℂ y t :=
    AnalyticAt.comp (f:=fun u : ℂ ↦ u/2) (x:=t) (l.ap _ (m t h)) (g t)
  have zz (t : ℂ) (h : ‖t‖ < 2*r) : AnalyticAt ℂ z t :=
    AnalyticAt.comp (f:=fun u : ℂ ↦ u/2) (x:=t) (l.aq _ (m t h)) (g t)
  refine ⟨fun t ↦ high (a:ℂ) b c (y t) (z t),fun t ↦ low (a:ℂ) b c (y t) (z t),
    mul_pos (by norm_num) l.pos,?_,?_,?_,?_,?_⟩
  · intro t h
    have py := yy t h
    have qz := zz t h
    unfold high
    fun_prop
  · intro t h
    have py := yy t h
    have qz := zz t h
    unfold low
    fun_prop
  · have f : Tendsto (fun t : ℂ ↦ t/2) (𝓝 0) (𝓝 0) := by
      simpa only [zero_div] using (g 0).continuousAt.tendsto
    filter_upwards [f.eventually l.agree,f.eventually (double_local s)] with t d e
    rw [show (2:ℂ)*(t/2)=t by ring] at e
    unfold y z
    rw [d,high_id,low_id,top,bot,← e]
    ring
  · intro t h
    have v := amplify (params_unit k) (sq_nonneg _) (l.small _ (m t h))
    rwa [half,show 4*(‖t‖/2)^2=‖t‖^2 by ring] at v
  intro t h e
  exact real_next k (l.real _ (m t h) (by rw [map_div₀,e,map_ofNat]))

end
end A366724.Stem
#print axioms A366724.Stem.local_patch
#print axioms A366724.Stem.Patch.double
