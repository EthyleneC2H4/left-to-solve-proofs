import Grove02
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Algebra.Ring.Periodic

/- StemAdd -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

variable {a b c : ℝ} {x w : ℂ → ℂ}

def pairL (a b c : ℝ) (x : ℂ → ℂ) (s : ℝ) (t : ℂ) :=
  base (a:ℂ) b c (x t) (x s)*x (t+s)

def pairR (a b c : ℝ) (x w : ℂ → ℂ) (s : ℝ) (t : ℂ) :=
  shift (a:ℂ) b c (x t) (w t) (x s) (w s)

theorem Wide.left (k : Wide a b c x w) (s : ℝ) : OnLine (pairL a b c x s) := by
  intro t
  have h : AnalyticAt ℂ x ((t:ℂ)+s) := by
    rw [← Complex.ofReal_add];exact k.full.regular _
  exact (base_reg _ _ _ _ (k.full.regular t)).mul
    (AnalyticAt.comp (f:=fun z : ℂ ↦ z+s) (x:=(t:ℂ)) h (analyticAt_id.add analyticAt_const))

theorem Wide.right (k : Wide a b c x w) (s : ℝ) : OnLine (pairR a b c x w s) := by
  intro t
  exact (mix_reg _ _ _ _ (k.full.regular t)).add
    ((analyticAt_const.mul (k.active t).vel).mul analyticAt_const)

theorem Wide.left_move (k : Wide a b c x w) {s : ℝ} (n : w s ≠ 0) (t : ℝ) :
    pairL a b c x s t=pairR a b c x w s t :=
  (continuation (k.left s) (k.right s) (shift_germ k.root (k.active s) n) t).self_of_nhds

theorem real_limit {p q : ℂ → ℂ} (h : OnLine p) (k : OnLine q)
    (l : ∀ᶠ s : ℝ in 𝓝[≠] (0:ℝ), p (s:ℂ)=q (s:ℂ)) : p =ᶠ[𝓝 0] q := by
  have f : Tendsto Complex.ofReal (𝓝[≠] (0:ℝ)) (𝓝[≠] (0:ℂ)) := by
    have t : Tendsto Complex.ofReal (𝓝[≠] (0:ℝ)) (𝓝[≠] ((0:ℝ):ℂ)) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      · exact (Complex.continuous_ofReal.tendsto _).mono_left nhdsWithin_le_nhds
      exact eventually_mem_nhdsWithin.mono fun _ r ↦ Complex.ofReal_injective.ne r
    simpa using t
  have i := h 0
  have j := k 0
  rw [Complex.ofReal_zero] at i j
  apply (i.frequently_eq_iff_eventually_eq j).mp
  intro e
  obtain ⟨s,y,z⟩ := (l.and (f.eventually e)).exists
  exact z y

theorem Wide.add (k : Wide a b c x w) (s t : ℝ) :
    pairL a b c x s =ᶠ[𝓝 (t:ℂ)] pairR a b c x w s := by
  apply continuation (k.left s) (k.right s) _ t
  apply real_limit (k.left s) (k.right s)
  obtain ⟨d,v,h⟩ := ball_seed k.root
  filter_upwards [mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds (0:ℝ) v),eventually_mem_nhdsWithin] with z l n
  have r : ‖(z:ℂ)‖ < 2*d := by
    rw [Metric.mem_ball,dist_zero_right] at l
    rw [Complex.norm_real]
    linarith only [l,v]
  have nz : z ≠ 0 := n
  have m : w z ≠ 0 := fun p ↦ nz (by simpa using (h _ r).2 p)
  have eq := k.left_move m s
  unfold pairL pairR shift base mix at eq ⊢
  rw [add_comm (z:ℂ) (s:ℂ)]
  linear_combination eq

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Wide.left_move
#print axioms A366724.GroveStem.real_limit
#print axioms A366724.GroveStem.Wide.add
end

/- StemValues -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
variable {a b c : ℝ} {x w : ℂ → ℂ}

def re (x : ℂ → ℂ) (t : ℝ) := (x t).re

theorem Wide.value (h : Wide a b c x w) (t : ℝ) : (re x t:ℂ)=x t := by
  obtain ⟨z,e,_⟩ := h.full.axis t
  rw [re,e,Complex.ofReal_re]

theorem Wide.condition (h : Wide a b c x w) (t : ℝ) :
    0 ≤ re x t ∧ 0 ≤ rhs a b c (re x t) := by
  obtain ⟨z,e,i,j⟩ := h.full.axis t
  rw [re,e,Complex.ofReal_re]
  exact ⟨i,j⟩

theorem Wide.speed (h : Wide a b c x w) (t : ℝ) : (re w t:ℂ)=w t := by
  have v := (real_seed h.root (by simp) (by simp) (by simp)).2
  exact Complex.conj_eq_iff_re.mp (real_values (fun s ↦ (h.active s).vel) v t)

theorem Wide.neg (h : Wide a b c x w) (s : ℝ) :
    x (-s:ℝ) = x s ∧ w (-s:ℝ) = -w s := by
  have a₁ : OnLine (fun t ↦ x (-t)) := by
    intro r
    have g : AnalyticAt ℂ x (-(r:ℂ)) := by rw [← Complex.ofReal_neg];exact (h.active _).reg
    exact AnalyticAt.comp (x:=(r:ℂ)) (f:=fun t ↦ -t) g analyticAt_id.neg
  have a₂ : OnLine (fun t ↦ -w (-t)) := by
    intro r
    have g : AnalyticAt ℂ w (-(r:ℂ)) := by rw [← Complex.ofReal_neg];exact (h.active _).vel
    exact (AnalyticAt.comp (x:=(r:ℂ)) (f:=fun t ↦ -t) g analyticAt_id.neg).neg
  obtain ⟨p,q⟩ := reflect h.root
  have l := (continuation a₁ h.full.regular p s).self_of_nhds
  have m := (continuation a₂ (fun t ↦ (h.active t).vel) q s).self_of_nhds
  rw [Complex.ofReal_neg]
  exact ⟨l,by rw [← m,neg_neg]⟩

theorem Wide.real_add (h : Wide a b c x w) (s t : ℝ) :
    base a b c (re x s) (re x t) * re x (s+t) =
      shift a b c (re x s) (re w s) (re x t) (re w t) := by
  have v := (h.add t s).self_of_nhds
  apply Complex.ofReal_injective
  unfold pairL pairR shift base mix at v
  unfold shift base mix
  push_cast
  simp only [h.value,h.speed,Complex.ofReal_add]
  exact v

theorem Wide.real_energy (h : Wide a b c x w) (s : ℝ) :
    re w s^2=rhs a b c (re x s) := by
  apply Complex.ofReal_injective
  have e := (h.active s).here.energy
  unfold rhs curve at e ⊢
  push_cast
  simp only [h.speed,h.value]
  exact e

theorem Wide.dX (h : Wide a b c x w) (t : ℝ) : HasDerivAt (re x) (2*re w t) t := by
  apply (h.active t).here.fst.real_of_complex.congr_deriv
  simp [re]

theorem Wide.dW (h : Wide a b c x w) (t : ℝ) :
    HasDerivAt (re w) (Lilt.slope a b c (re x t)) t := by
  apply (h.active t).here.snd.real_of_complex.congr_deriv
  rw [← h.value]
  unfold Lilt.slope
  norm_cast

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Wide.value
#print axioms A366724.GroveStem.Wide.speed
#print axioms A366724.GroveStem.Wide.neg
#print axioms A366724.GroveStem.Wide.real_add
#print axioms A366724.GroveStem.Wide.real_energy
#print axioms A366724.GroveStem.Wide.dX
#print axioms A366724.GroveStem.Wide.dW
end

/- StemMean -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Set
theorem gain {x v : ℝ → ℝ} {a b k : ℝ} (d : ∀ t, HasDerivAt x (v t) t)
    (l : a ≤ b) (h : ∀ t ∈ Ioo a b, k ≤ v t) : k*(b-a) ≤ x b-x a := by
  rcases l.eq_or_lt with rfl|p
  · simp
  obtain ⟨t,r,z⟩ := exists_hasDerivAt_eq_slope x v p
    (continuous_iff_continuousAt.mpr fun t ↦ (d t).continuousAt).continuousOn (fun t _ ↦ d t)
  exact (le_div_iff₀ (sub_pos.mpr p)).mp ((h t r).trans_eq z)

theorem loss {x v : ℝ → ℝ} {a b k : ℝ} (d : ∀ t, HasDerivAt x (v t) t)
    (l : a ≤ b) (h : ∀ t ∈ Ioo a b, v t ≤ k) : x b-x a ≤ k*(b-a) := by
  rcases l.eq_or_lt with rfl|p
  · simp
  obtain ⟨t,r,z⟩ := exists_hasDerivAt_eq_slope x v p
    (continuous_iff_continuousAt.mpr fun t ↦ (d t).continuousAt).continuousOn (fun t _ ↦ d t)
  exact (div_le_iff₀ (sub_pos.mpr p)).mp (z.symm.trans_le (h t r))

structure Motion (a b c : ℝ) (x w : ℝ → ℝ) : Prop where
  params : Params a b c
  x0 : x 0=0
  w0 : w 0=0
  pos : ∀ t, 0 ≤ x t
  energy : ∀ t, w t^2=rhs a b c (x t)
  dx : ∀ t, HasDerivAt x (2*w t) t
  dw : ∀ t, HasDerivAt w (Lilt.slope a b c (x t)) t
  neg : ∀ t, x (-t)=x t ∧ w (-t)= -w t
  add : ∀ s t, base a b c (x s) (x t)*x (s+t)=shift a b c (x s) (w s) (x t) (w t)

variable {a b c : ℝ} {x w : ℝ → ℝ}

theorem Wide.motion {y v : ℂ → ℂ} (p : Wide a b c y v) (k : Params a b c) :
    Motion a b c (re y) (re v) := by
  refine ⟨k,by simp [re,p.root.x0],by simp [re,p.root.w0],fun t ↦ (p.condition t).1,
    p.real_energy,p.dX,p.dW,?_,p.real_add⟩
  intro t
  obtain ⟨l,r⟩ := p.neg t
  unfold re
  rw [l,r,Complex.neg_re]
  exact ⟨rfl,rfl⟩

theorem Motion.top (p : Motion a b c x w) (t : ℝ) : x t ≤ 1 :=
  p.params.limitX (by rw [← p.energy];positivity)

theorem Motion.cap (p : Motion a b c x w) (t : ℝ) : |w t| ≤ 2 :=
  p.params.bounded (p.pos t) (p.top t) (p.energy t)

theorem Motion.wpos (p : Motion a b c x w) {s : ℝ} (u : 0 < s) (v : s ≤ 1/16) :
    0 < w s := by
  have l : ∀ t ∈ Ioo 0 s, 1/2 ≤ Lilt.slope a b c (x t) := by
    intro t z
    apply p.params.drive (p.pos t)
    have e := loss p.dx z.1.le (k:=4) fun i _ ↦ by
      linarith only [(abs_le.mp (p.cap i)).2]
    rw [p.x0] at e
    linarith only [e,z.2,v]
  have r := gain p.dw u.le l
  rw [p.w0] at r
  linarith only [r,u]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.gain
#print axioms A366724.GroveStem.Wide.motion
#print axioms A366724.GroveStem.Motion.wpos
end

/- StemTurn -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Set
variable {a b c : ℝ} {x w : ℝ → ℝ} {s r t : ℝ}

theorem Motion.mono (p : Motion a b c x w) (h : ∀ u ∈ Ioo 0 t, 0 ≤ w u)
    (m : 0 ≤ r) (n : r ≤ s) (l : s ≤ t) : x r ≤ x s := by
  have u := gain p.dx n (k:=0) fun y k ↦
    mul_nonneg (by norm_num) (h _ ⟨m.trans_lt k.1,k.2.trans_le l⟩)
  linarith only [u]

theorem Motion.lower (p : Motion a b c x w) (h : ∀ u ∈ Ioo 0 t, 0 ≤ w u)
    (m : 0 ≤ s) (l : s ≤ t) (k : x s ≤ 1/4) : s^2 ≤ 2*x s := by
  have b (j : ℝ) (z : j ∈ Ioo 0 s) : j ≤ 2*w j := by
    have g := gain p.dw z.1.le (k:=1/2) fun y q ↦ p.params.drive (p.pos y)
      ((p.mono h q.1.le (q.2.trans z.2).le l).trans k)
    rw [p.w0] at g
    linarith only [g]
  have d (j : ℝ) : HasDerivAt (fun u ↦ x u-u^2/2) (2*w j-j) j := by
    apply ((p.dx j).sub (((hasDerivAt_id' j).pow 2).div_const 2)).congr_deriv
    norm_num
  have g := gain d m (k:=0) fun y r ↦ sub_nonneg.mpr (b y r)
  rw [p.x0] at g
  linarith only [g]

theorem Motion.no_run (p : Motion a b c x w) (h : ∀ t ∈ Ioo 0 40, 0 ≤ w t) : False := by
  have b₁ : 1/4 ≤ x 1 := by
    by_contra! v
    have k := p.lower h zero_le_one (by norm_num) v.le
    linarith only [k,v]
  have d (u : ℝ) : HasDerivAt (fun t ↦ w t-16*x t)
      (Lilt.slope a b c (x u)-32*w u) u := by
    apply ((p.dw u).sub ((p.dx u).const_mul 16)).congr_deriv
    ring
  have k := loss d (show (1:ℝ) ≤ 40 by norm_num) (k:= -1)
    (fun y r ↦ p.params.brake (b₁.trans (p.mono h zero_le_one r.1.le r.2.le))
      (p.top y) (h y ⟨zero_lt_one.trans r.1,r.2⟩) (p.energy y))
  linarith only [k,(abs_le.mp (p.cap 40)).1,(abs_le.mp (p.cap 1)).2,p.top 40,p.pos 1]

theorem Motion.turn (p : Motion a b c x w) :
    ∃ t : ℝ, 1/16 ≤ t ∧ t ≤ 40 ∧ w t=0 ∧ ∀ s ∈ Ioo 0 t, 0 < w s := by
  let E := Icc (1/16:ℝ) 40 ∩ {z | w z ≤ 0}
  have con : Continuous w := continuous_iff_continuousAt.mpr fun t ↦ (p.dw t).continuousAt
  have l : IsCompact E := isCompact_Icc.inter_right (isClosed_le con continuous_const)
  have u : E.Nonempty := by
    by_contra n
    apply p.no_run
    intro t h
    by_contra! q
    have e : 1/16 ≤ t := le_of_not_gt fun g ↦ (p.wpos h.1 g.le).not_ge q.le
    exact n ⟨t,⟨e,h.2.le⟩,q.le⟩
  obtain ⟨t,⟨⟨r,f⟩,m⟩,e⟩ := l.exists_isLeast u
  have z : w t ≤ 0 := m
  have j : w (1/16)>0 := p.wpos (by norm_num) le_rfl
  have g : (0:ℝ) ∈ Icc (w t) (w (1/16)) := ⟨z,j.le⟩
  obtain ⟨y,h,k⟩ := intermediate_value_Icc' r con.continuousOn g
  have a₁ : t ≤ y := e ⟨⟨h.1,h.2.trans f⟩,show w y ≤ 0 from k.le⟩
  refine ⟨t,r,f,by rw [le_antisymm a₁ h.2,k],?_⟩
  intro v b
  rcases le_total v (1/16) with c|c
  · exact p.wpos b.1 c
  by_contra! q
  exact b.2.not_ge (e ⟨⟨c,b.2.le.trans f⟩,q⟩)

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Motion.lower
#print axioms A366724.GroveStem.Motion.no_run
#print axioms A366724.GroveStem.Motion.turn
end

/- StemCycle -/
section
namespace A366724.GroveStem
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
end A366724.GroveStem
#print axioms A366724.GroveStem.Params.base
#print axioms A366724.GroveStem.Motion.twice
#print axioms A366724.GroveStem.Motion.period
#print axioms A366724.GroveStem.Cycle.phase
#print axioms A366724.GroveStem.Cycle.near
#print axioms A366724.GroveStem.Cycle.tip
#print axioms A366724.GroveStem.Cycle.range
end

/- SeamMove -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveStem
variable {a b c : ℝ} {x w : ℂ → ℂ}

theorem group (h : Wide a b c x w) (s t : ℝ) :
    base (a:ℂ) b c (x s) (x t)*x (s+(t:ℂ))=shift (a:ℂ) b c (x s) (w s) (x t) (w t) :=
  (h.add t s).self_of_nhds

theorem add_velocity (h : Wide a b c x w) (s t : ℝ) :
    base (a:ℂ) b c (x s) (x t)^2 * w (s+(t:ℂ)) =
      addition (a:ℂ) b c (x s) (w s) (x t) (w t) := by
  have f := (h.active s).here
  have g : HasDerivAt x (2*w (s+(t:ℂ))) (s+(t:ℂ)) := by
    rw [← Complex.ofReal_add]
    exact (h.active _).here.fst
  have d : HasDerivAt (fun z : ℂ ↦ z+t) 1 (s:ℂ) := (hasDerivAt_id' _).add_const _
  have l := (base_deriv a b c (x t) f.fst).mul (g.comp (s:ℂ) d)
  have r := (mix_deriv a b c (x t) f.fst).add ((f.snd.const_mul 2).mul_const (w t))
  have k := l.unique (r.congr_of_eventuallyEq (h.add t s))
  apply combine f.energy (group h s t)
  simp only [Function.comp_apply] at k
  linear_combination k/2

theorem normalized {A B C : ℚ} (h : Wide A B C x w) (p : Params A B C) (s t : ℝ) :
    base (A:ℂ) B C (x s) (x t) ≠ 0 ∧
    base (A:ℂ) B C (x s) (x t)*x ((s+t:ℝ):ℂ)=
      shift (A:ℂ) B C (x s) (w s) (x t) (w t) ∧
    base (A:ℂ) B C (x s) (x t)^2*w ((s+t:ℝ):ℂ)=
      addition (A:ℂ) B C (x s) (w s) (x t) (w t) := by
  have l := group h s t
  have v := add_velocity h s t
  push_cast at l v ⊢
  refine ⟨?_,l,v⟩
  rw [← h.value,← h.value]
  have m := (h.motion p).base_pos s t
  unfold base at m ⊢
  exact_mod_cast m.ne'

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.group
#print axioms A366724.GroveSeam.add_velocity
#print axioms A366724.GroveSeam.normalized
end
