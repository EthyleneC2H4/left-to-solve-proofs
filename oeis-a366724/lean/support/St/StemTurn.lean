import StemMean

namespace A366724.Stem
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
end A366724.Stem
#print axioms A366724.Stem.Motion.lower
#print axioms A366724.Stem.Motion.no_run
#print axioms A366724.Stem.Motion.turn
