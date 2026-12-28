import LiltPicture
import ArborArc

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

def samples (x : ℂ → ℂ) (n : ℕ) (z : ℂ) := x (n*z)

variable {a b c : ℂ} {x w : ℂ → ℂ}

theorem motions (n : ℕ) : Tendsto (fun z : ℂ ↦ n*z) (𝓝 0) (𝓝 0) := by
  have t : ContinuousAt (fun z : ℂ ↦ n*z) 0 := continuousAt_const.mul continuousAt_id
  simpa only [mul_zero] using t.tendsto

theorem along (p : Seed a b c x w) (n : ℕ) :
    ∀ᶠ z in 𝓝 0, Arbor.Next (model a b c) (samples x (n+1) z)
      (samples x 1 z) (samples x (n+2) z) (samples x n z) := by
  obtain ⟨d,e,h⟩ := ball_seed p
  have r := motions (n+1)
  have k : ContinuousAt (fun t : ℂ ↦ base a b c (x ((n+1:ℕ)*t)) (x t)) 0 := by
    have g : ContinuousAt (fun t : ℂ ↦ x ((n+1:ℕ)*t)) 0 := by
      apply ContinuousAt.comp _ (continuousAt_const.mul continuousAt_id)
      simpa only [Pi.mul_apply,id_eq,mul_zero] using p.reg.continuousAt
    have j := p.reg.continuousAt
    unfold base
    exact ((continuousAt_const.sub ((continuousAt_const.mul g).mul j)).pow 2).sub
      (((continuousAt_const.mul g).mul j).mul ((g.add j).add
        ((continuousAt_const.mul g).mul j)))
  have b₀ : ∀ᶠ t in 𝓝 (0:ℂ), base a b c (x ((n+1:ℕ)*t)) (x t) ≠ 0 :=
    k.eventually_ne (by simp [p.x0,start_base])
  have l := eventually_mem_set.mpr (Metric.ball_mem_nhds (0:ℂ) e)
  filter_upwards [b₀,r.eventually p.near,p.near,r.eventually l,l,(reflect p).1,
    (reflect p).2] with t nz vx vy lt rt f g
  have u : ‖((n+1:ℕ):ℂ)*t‖ < d := by simpa only [Metric.mem_ball,dist_zero_right] using lt
  have v : ‖t‖ < d := by simpa using rt
  simp only [samples,Nat.cast_one,one_mul]
  apply next nz vx.energy vy.energy
  · rw [show ((n+2:ℕ):ℂ)*t=((n+1:ℕ):ℂ)*t+t by push_cast;ring]
    exact shift_add p h v u
  have m := shift_add p h (s:=-t) (by rwa [norm_neg]) u
  rw [f,show w (-t)= -w t by rw [← g,neg_neg],show ((n+1:ℕ):ℂ)*t+ -t=(n:ℂ)*t by push_cast;ring] at m
  exact m

theorem arc {A B C : ℚ} (p : Seed A B C x w) : Arbor.Arc (model A B C) (samples x) := by
  have e : samples x 1=x := by ext1 z;simp [samples]
  refine ⟨by simp [samples,p.x0],by rw [e];exact p.reg,by rw [e,p.x0],by rw [e,p.order],?_⟩
  intro n
  rw [model_map]
  simpa using along p n

end
end A366724.Lilt
#print axioms A366724.Lilt.along
#print axioms A366724.Lilt.arc
