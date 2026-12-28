import FifthGain
namespace A366724.Sample
open A366724.Bend A366724.Ladder
variable {x v k s K t i m : ℕ} {R : ℝ}

theorem core_loss (hv : 2 ≤ v) (hk : 1500 ≤ k)
    (p : Cross.located v t k) :
    0 ≤ shifted t-((k:ℝ)+1/2) ∧
    (k:ℝ)^2*(shifted t-((k:ℝ)+1/2)) ≤ 24+3*(v:ℝ)*(v+1) := by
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
  have s := Span.side2 hv hk p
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
  exact ⟨sub_nonneg.mpr z,by change (k:ℝ)^2*(f-a) ≤ _;rwa [mul_comm]⟩

theorem high (hv : 2 ≤ v) (hk : 1500 ≤ k) (p : Cross.located v t k)
    (w : v+1 ≤ 5*s) (rp : 0 ≤ R) (rk : R ≤ k+2) :
    R^2 * |half k-shifted t| ≤ 216*(s:ℝ)^2 := by
  obtain ⟨l,y⟩ := core_loss hv hk p
  have kp : 1500 ≤ (k:ℝ) := by exact_mod_cast hk
  have lim : 4*R ≤ 5*(k:ℝ) := by linarith only [kp,rk]
  have g := pow_le_pow_left₀ (by positivity) lim 2
  have c : (v:ℝ)+1 ≤ 5*s := by exact_mod_cast w
  have pos : (1:ℝ) ≤ s := by exact_mod_cast (show 1 ≤ s by omega)
  have e : 25*(24+3*(v:ℝ)*(v+1)) ≤ 16*(216*(s:ℝ)^2) := by
    linarith only [pow_le_pow_left₀ (by positivity) c 2,
      pow_le_pow_left₀ zero_le_one pos 2,Nat.cast_nonneg (α:=ℝ) v]
  unfold half
  rw [abs_sub_comm,abs_of_nonneg l]
  linarith only [mul_le_mul_of_nonneg_right g l,e,y]

end A366724.Sample
#print axioms A366724.Sample.high
