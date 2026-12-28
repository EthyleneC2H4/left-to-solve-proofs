import ForkLimit
namespace A366724.Fork

noncomputable def direction (u v t : ℝ) := (t-v^2+2*u^2)/v

def fraction (a g : ℤ) := ((2*a+1:ℤ):ℚ)/g

variable {a g u v : ℤ}

theorem account (x : ℤ) (r : plane u v x g=0) :
    real_point (u:ℝ) (v:ℝ) (g:ℝ) x := by
  have p := expanded (h:=1) r
  simp only [one_mul,mul_one,one_pow] at p
  unfold M scale at p
  unfold real_point scale
  exact_mod_cast p

theorem approximate (p : 0 < a) (h : Ray u v g) (f : AP a u v g)
    {t : ℝ} (r : limit u v t) :
    let α := direction u v t
    0 < (fraction a g:ℝ)-α ∧
    (fraction a g:ℝ)-α < 253/(100*u*(g:ℝ)^2) := by
  have up : (0:ℝ) < u := by exact_mod_cast h.up
  have gp : (0:ℝ) < g := by exact_mod_cast h.gp
  have vp : (0:ℝ) < v := by exact_mod_cast h.vp
  have q := on f h.gp
  have j := sharp (x:=(Z a u v g:ℝ)) up vp gp (by exact_mod_cast start p h q) (account _ q) r
  have z : ((fraction a g:ℝ)-direction u v t)*(g:ℝ)*v=
      (Z a u v g:ℝ)-t*g := by
    unfold fraction direction Z
    push_cast
    field_simp
    ring
  intro α
  constructor
  · apply pos_of_mul_pos_left _ vp.le
    -- Cancel the remaining positive factors explicitly.
    apply pos_of_mul_pos_left _ gp.le
    unfold α
    rw [mul_right_comm,z]
    exact j.1
  have x : 0 < 100*(u:ℝ)*g^2 := by positivity
  rw [lt_div_iff₀ x]
  apply lt_of_mul_lt_mul_right _ vp.le
  unfold α
  rw [← z] at j
  linarith only [j.2]

theorem denominator (a g : ℤ) : ((fraction a g).den:ℤ) ∣ g := by
  unfold fraction
  rw [← Rat.divInt_eq_div]
  exact Rat.den_dvd _ _

theorem converges (p : 0 < a) (h : Ray u v g) (f : AP a u v g) (l : 6 ≤ u)
    {t : ℝ} (r : limit u v t) :
    ∃ n : ℕ, fraction a g=(direction u v t).convergent n := by
  have up : (6:ℝ) ≤ u := by exact_mod_cast l
  have gp : (0:ℝ) < g := by exact_mod_cast h.gp
  have vp : (0:ℝ) < u := by linarith
  have q := approximate p h f r
  dsimp only at q
  apply Real.exists_rat_eq_convergent
  rw [abs_sub_comm,abs_of_pos q.1]
  apply lt_of_lt_of_le q.2
  have y : (((fraction a g).den):ℝ) ≤ g := by
    exact_mod_cast Int.le_of_dvd h.gp (denominator a g)
  have z : (0:ℝ) < (fraction a g).den := by exact_mod_cast (fraction a g).den_pos
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [pow_le_pow_left₀ z.le y 2,mul_le_mul_of_nonneg_right up (sq_nonneg (g:ℝ)),
    sq_nonneg (g:ℝ)]

end A366724.Fork
#check @A366724.Fork.converges
#print axioms A366724.Fork.approximate
#print axioms A366724.Fork.converges
