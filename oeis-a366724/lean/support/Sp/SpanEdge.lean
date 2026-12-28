import SpanBase
namespace A366724.Span
open A366724.Bend A366724.Ladder
variable {x v k K t i m : ℕ}

/- Use the existing slot bounds with an explicit lower bound on k,
   so the same estimates cover the four-sample case. -/
theorem side2 (hv : 2 ≤ v) (hk : 1500 ≤ k) (p : Cross.located v x k) :
    core k^2 ≤ stamp x ∧ (stamp x:ℤ) ≤ core k^2+err v*(k:ℤ) := by
  have e := Rigid.slot_cap (by omega : 2 ≤ v) p
  unfold stamp err
  push_cast
  constructor <;> linarith only [curve k,Rigid.upper_W v k,e.1,e.2,
    show (3:ℤ) ≤ k by omega]

theorem root_range (hv : 2 ≤ v) (hk : 1500 ≤ k) (room : 8*(v*(v+1)) ≤ k)
    (p : Cross.located v x k) : root x ≤ half k ∧ half k ≤ root x+1/100 := by
  have a := side2 hv hk p
  have l : (1500:ℝ) ≤ k := by exact_mod_cast hk
  have big : 8*(v*(v+1)) ≤ 5*k := by omega
  have d := Nat.mul_le_mul_left k big
  have hi : (stamp x:ℝ) ≤ ((k:ℝ)^2+k-7)^2+(96+12*(v:ℝ)*(v+1))*k := by
    exact_mod_cast (show (stamp x:ℤ) ≤ ((k:ℤ)^2+k-7)^2+(96+12*(v:ℤ)*(v+1))*k by
      have b := a.2
      unfold core err at b
      push_cast at b
      exact b)
  have lo : ((k:ℝ)^2+k-7)^2 ≤ stamp x := by
    have b := a.1
    unfold core at b
    exact_mod_cast b
  have z : (k:ℝ)*(8*(v*(v+1):ℝ)) ≤ k*(5*(k:ℝ)) := by exact_mod_cast d
  apply small_error (by unfold half;linarith only [l]) (root_nn x)
  · rw [root_pow,half]
    linarith only [hi,z,mul_le_mul_of_nonneg_right l (Nat.cast_nonneg k : (0:ℝ) ≤ k),l]
  rw [root_pow,half]
  linarith only [lo,l,sq_nonneg (k:ℝ)]

theorem sharp (hv : 2 ≤ v) (hk : 1500 ≤ k)
    (p : Cross.located v t k) (bk : K ≤ 2*k) :
    0 ≤ shifted t-((k:ℝ)+1/2) ∧
    (K:ℝ)^2*(shifted t-((k:ℝ)+1/2)) ≤ 24*(v+1:ℝ)^2 := by
  let y := (k:ℝ)^2+k-7
  let f := shifted t
  let g := midroot t
  let a := (k:ℝ)+1/2
  have l : (100:ℝ) ≤ k := by exact_mod_cast (show 100 ≤ k by omega)
  have kp : 0 < (k:ℝ) := by positivity
  have yp : (k:ℝ)^2 ≤ y := by unfold y;linarith only [l]
  have fp : 0 < f := shifted_pos t
  have gp : 0 ≤ g := mid_pos t
  have ap : (k:ℝ) ≤ a := by unfold a;linarith
  have s := side2 hv hk p
  unfold core err at s
  push_cast at s
  have lo : y^2 ≤ stamp t := by unfold y;exact_mod_cast s.1
  have hi : (stamp t:ℝ) ≤ y^2+(96+12*(v:ℝ)*(v+1))*k := by unfold y;exact_mod_cast s.2
  have u : g*g=stamp t := mid_pow t
  have w : f*f=g+29/4 := shifted_pow t
  have eq : a^2=y+29/4 := by unfold a y;ring
  have le : y ≤ g := by nlinarith only [lo,u,gp]
  have z : a ≤ f := by nlinarith only [w,eq,le,fp]
  have q1 := mul_le_mul_of_nonneg_right
    (show 2*(k:ℝ)^2 ≤ g+y by linarith only [yp,le]) (sub_nonneg.mpr le)
  have q2 := mul_le_mul_of_nonneg_right
    (show 2*(k:ℝ) ≤ f+a by linarith only [ap,z]) (sub_nonneg.mpr z)
  have g1 : (f-a)*(k:ℝ)^2 ≤ 24+3*(v:ℝ)*(v+1) := by
    apply le_of_mul_le_mul_left _ kp
    linarith only [q1,u,hi,mul_le_mul_of_nonneg_left q2 (sq_nonneg (k:ℝ)),
      congrArg (fun t : ℝ ↦ t*(k:ℝ)^2) w,congrArg (fun t : ℝ ↦ t*(k:ℝ)^2) eq]
  have g2 : (K:ℝ) ≤ 2*k := by exact_mod_cast bk
  have vl : (2:ℝ) ≤ v := by exact_mod_cast hv
  have fee : 24+3*(v:ℝ)*(v+1) ≤ 6*(v+1:ℝ)^2 := by nlinarith only [vl]
  refine ⟨sub_nonneg.mpr z,?_⟩
  have q := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) g2 2) (sub_nonneg.mpr z)
  change (K:ℝ)^2*(f-a) ≤ _
  linarith only [q,fee,g1]

end A366724.Span
#print axioms A366724.Span.root_range
#print axioms A366724.Span.sharp
