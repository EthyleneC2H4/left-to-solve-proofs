import StemTurn
import Mathlib.Algebra.Ring.Periodic

namespace A366724.Stem
open Lilt
noncomputable section

open Set
variable {a b c s t : ℝ} {x w : ℝ → ℝ}

theorem Params.base (k : Params a b c) {u v : ℝ} (h : 0 ≤ u) (q : 0 ≤ v) :
    1 ≤ Lilt.base a b c u v := by
  have g : Lilt.base a b c u v=1+(-2*b)*u*v+(-4*c)*u*v*(u+v)+
      (b^2-4*a*c)*u^2*v^2 := by unfold Lilt.base;ring
  rw [g]
  have l : 0 ≤ -2*b := by linarith only [k.upper]
  have r : 0 ≤ -4*c := by linarith only [k.neg]
  have p := k.discr
  exact (le_add_of_nonneg_right (by positivity)).trans
    ((le_add_of_nonneg_right (by positivity)).trans (le_add_of_nonneg_right (by positivity)))

theorem Motion.base_pos (p : Motion a b c x w) (s t : ℝ) :
    0 < Lilt.base a b c (x s) (x t) :=
  zero_lt_one.trans_le (p.params.base (p.pos _) (p.pos _))

theorem Motion.twice (p : Motion a b c x w) (u : w t=0) : x (2*t)=0 := by
  have h := p.add t t
  rw [shift,same_mix,← p.energy,u] at h
  rw [two_mul]
  apply mul_left_cancel₀ (p.base_pos t t).ne'
  rw [h]
  ring

theorem Motion.period (p : Motion a b c x w) (v : x s=0) : Function.Periodic x s := by
  have l := p.energy s
  rw [v,rhs,zero_mul] at l
  have z := sq_eq_zero_iff.mp l
  intro t
  have m := p.add t s
  simpa [v,z,shift,Lilt.base,mix] using m

structure Cycle (a b c : ℝ) (x w : ℝ → ℝ) (t : ℝ) : Prop where
  run : Motion a b c x w
  lo : 1/16 ≤ t
  hi : t ≤ 40
  turn : w t=0
  good : ∀ s ∈ Ioo 0 t, 0 < w s

theorem cycle (p : Motion a b c x w) : ∃ t, Cycle a b c x w t := by
  obtain ⟨t,u,v,i,j⟩ := p.turn
  exact ⟨t,p,u,v,i,j⟩

theorem Cycle.pos (h : Cycle a b c x w t) : 0 < t := by linarith only [h.lo]

theorem Cycle.phase (h : Cycle a b c x w t) : Function.Periodic x (2*t) :=
  h.run.period (h.run.twice h.turn)

theorem Cycle.near (h : Cycle a b c x w t) (l : |s| ≤ t) (v : x s ≤ 1/4) :
    s^2 ≤ 2*x s := by
  have e : x |s|=x s := by
    rcases le_total 0 s with p|p
    · rw [abs_of_nonneg p]
    rw [abs_of_nonpos p,(h.run.neg _).1]
  have k := h.run.lower (fun i r ↦ (h.good i r).le) (abs_nonneg _) l (e.trans_le v)
  rwa [sq_abs,e] at k

theorem Cycle.tip (h : Cycle a b c x w t) : 1/4 ≤ x t ∧ curve a b c (x t)=0 := by
  have l : 1/4 ≤ x t := by
    by_contra! k
    have r := gain h.run.dw h.pos.le (k:=1/2) fun i e ↦
      h.run.params.drive (h.run.pos _) ((h.run.mono (fun u v ↦ (h.good u v).le)
        e.1.le e.2.le le_rfl).trans k.le)
    rw [h.turn,h.run.w0] at r
    linarith only [r,h.pos]
  have u := h.run.energy t
  rw [h.turn,zero_pow (by decide : (2:ℕ) ≠ 0),rhs] at u
  exact ⟨l,(mul_eq_zero.mp u.symm).resolve_left (by linarith only [l])⟩

theorem Cycle.range (h : Cycle a b c x w t) {y : ℝ} (v : 0 ≤ y)
    (z : 0 ≤ rhs a b c y) : ∃ u ∈ Icc 0 t, x u=y := by
  have l : y ≤ x t := h.run.params.last h.tip.1 h.tip.2 z
  apply intermediate_value_Icc h.pos.le
    (continuous_iff_continuousAt.mpr fun s ↦ (h.run.dx s).continuousAt).continuousOn
  exact ⟨by rwa [h.run.x0],l⟩

end
end A366724.Stem
#print axioms A366724.Stem.Params.base
#print axioms A366724.Stem.Motion.twice
#print axioms A366724.Stem.Motion.period
#print axioms A366724.Stem.Cycle.phase
#print axioms A366724.Stem.Cycle.near
#print axioms A366724.Stem.Cycle.tip
#print axioms A366724.Stem.Cycle.range
