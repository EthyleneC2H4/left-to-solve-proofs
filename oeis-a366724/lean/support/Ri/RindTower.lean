import RindSource

namespace A366724.Rind
open Finset
noncomputable section

open Filter Lilt
open scoped Topology
variable {z : Rind.Basis} {K : ℕ} {B L : ℝ} {i : ℤ} {a b c : ℚ} {x w : ℂ → ℂ}

theorem initial {f : ℂ → ℂ} (h : AnalyticAt ℂ f 0) (e : f 0=0) (l : 0 ≤ L) :
    Jet z den 0 L 1 f := by
  refine ⟨h,l,zero_le_one,?_⟩
  intro n p
  rw [Nat.eq_zero_of_le_zero p]
  simpa [term,quota,e] using (stamp_zero z).mono zero_le_one

theorem reg_track {f : ℂ → ℂ} (p : AnalyticAt ℂ f 0) (i : ℤ) :
    AnalyticAt ℂ (track f i) 0 :=
  AnalyticAt.comp (f:=fun z : ℂ ↦ i*z) (g:=f) (x:=(0:ℂ)) (by simpa using p)
    (analyticAt_const.mul analyticAt_id)

theorem law (p : Seed a b c x w) (i : ℤ) :
    ((fun t ↦ (den:ℂ)*deriv (track x i) t) =ᶠ[𝓝 0] fun t ↦ 2*(den:ℂ)*i*track w i t) ∧
    ((fun t ↦ (den:ℂ)*deriv (track w i) t) =ᶠ[𝓝 0] acc a b c (track x i) i) := by
  have h : Tendsto (fun t : ℂ ↦ i*t) (𝓝 0) (𝓝 0) := by
    have z : ContinuousAt (fun t : ℂ ↦ i*t) 0 := continuousAt_const.mul continuousAt_id
    simpa using z.tendsto
  have k (t : ℂ) := (hasDerivAt_id' t).const_mul (i:ℂ)
  constructor
  · filter_upwards [h.eventually p.near] with t l
    change (den:ℂ)*deriv (x ∘ (fun t ↦ (i:ℂ)*t)) t=_
    rw [(l.fst.comp t (k t)).deriv,track]
    ring
  filter_upwards [h.eventually p.near] with t l
  change (den:ℂ)*deriv (w ∘ (fun t ↦ (i:ℂ)*t)) t=_
  rw [(l.snd.comp t (k t)).deriv,acc,track]
  unfold Lilt.slope
  ring

theorem system (m : Model a b c) (p : Seed a b c x w) (l : |(i:ℝ)| ≤ B) (z : Rind.Basis)
    (K : ℕ) :
    Jet z den K (rate K B) 1 (track x i) ∧ Jet z den K (rate K B) 1 (track w i) := by
  have lx := reg_track p.reg i
  have lw := reg_track p.vel i
  have ex : track x i 0=0 := by simp [track,p.x0]
  have ew : track w i 0=0 := by simp [track,p.w0]
  have k := (abs_nonneg _).trans l
  obtain ⟨h₁,h₂⟩ := law p i
  suffices ∀ n, n ≤ K →
      Jet z den n (rate K B) 1 (track x i) ∧ Jet z den n (rate K B) 1 (track w i) from
    this K le_rfl
  intro n
  induction n with
  | zero => exact fun _ ↦ ⟨initial lx ex (rate_pos K k),initial lw ew (rate_pos K k)⟩
  | succ n ih =>
    intro r
    have q : n ≤ K := by omega
    obtain ⟨α,β⟩ := ih q
    exact ⟨from_next lx ex (β.speed l) h₁ (rate_min k K),
      from_next lw ew (α.accel m l) h₂ (rate_step k q)⟩

end
end A366724.Rind
#print axioms A366724.Rind.law
#print axioms A366724.Rind.system
