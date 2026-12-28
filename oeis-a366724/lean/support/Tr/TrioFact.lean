import OMAReductions.R_oeis_a366724_R2
namespace A366724.Trio
variable {x y w d a b z : ℕ} {T R U V : ℝ}

structure Target (x y w d : ℕ) : Prop where
  big : 2700 ≤ x
  sorted : x ≤ y
  odds : Odd x ∧ Odd y ∧ Odd w
  size : (8*d)^5 ≤ x^12
  ya : 2*x^4 ≤ y^4+64*x^2+d
  yb : y^4 ≤ 2*x^4+64*x^2+d
  wa : 3*x^4 ≤ w^4+122*x^2+2*d
  wb : w^4 ≤ 3*x^4+122*x^2+2*d

theorem power (h : U^4 ≤ V^4) (v : 0 ≤ V) : U ≤ V := by
  by_contra! bad
  exact (pow_lt_pow_left₀ bad v (by decide : (4:ℕ) ≠ 0)).not_ge h

theorem drift (xp : 0 ≤ T) (u : T ≤ U) (v : T ≤ V) :
    4*T^3*|U-V| ≤ |U^4-V^4| := by
  have up := xp.trans u
  have vp := xp.trans v
  have g : 4*T^3 ≤ U^3+U^2*V+U*V^2+V^3 := by
    have f := mul_le_mul (pow_le_pow_left₀ xp u 2) v xp (sq_nonneg U)
    have t := mul_le_mul u (pow_le_pow_left₀ xp v 2) (sq_nonneg T) up
    linarith only [f,t,pow_le_pow_left₀ xp u 3,pow_le_pow_left₀ xp v 3]
  rw [show U^4-V^4=(U^3+U^2*V+U*V^2+V^3)*(U-V) by ring,abs_mul]
  exact mul_le_mul_of_nonneg_right (g.trans (le_abs_self _)) (abs_nonneg _)

theorem toll (v : Target x y w d) (fz : z^5 ≤ a^3) (ax : a ≤ x) :
    8*d*z ≤ x^3 := by
  have t := Nat.mul_le_mul v.size (fz.trans (Nat.pow_le_pow_left ax 3))
  by_contra! h
  have p := Nat.pow_lt_pow_left h (by decide : 5 ≠ 0)
  rw [mul_pow] at p
  linarith only [p,t]

theorem tall (s : Target x y w d) : 13*(x:ℝ) ≤ 10*(w:ℝ) := by
  have h := s.big
  have q : 8*d ≤ x^3 := by
    have e := toll s (show 1^5 ≤ 1^3 by decide) (by omega)
    omega
  have k := Nat.mul_le_mul_right (x^2) h
  have p := Nat.mul_le_mul_right (x^3) h
  have g : (13*x)^4 ≤ (10*w)^4 := by
    linarith only [s.wa,q,k,p,Nat.zero_le (x^2)]
  apply power _ (by positivity)
  exact_mod_cast g

noncomputable def root (n : ℕ) : ℝ := Real.sqrt (Real.sqrt n)
theorem root_pos (n : ℕ) : 0 ≤ root n := Real.sqrt_nonneg _
theorem root_eq (n : ℕ) : root n ^ 4 = n := by
  rw [root,show 4=2*2 by rfl,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),Real.sq_sqrt (by positivity)]

theorem main_y (s : Target x y w d) :
    4*(x:ℝ)^3*|y-root 2*x| ≤ 64*(x:ℝ)^2+d := by
  have h : 1 ≤ root 2 := power (by rw [root_eq];norm_num) (root_pos _)
  refine (drift (T:=x) (by positivity) (by exact_mod_cast s.sorted)
    (le_mul_of_one_le_left (by positivity) h)).trans ?_
  rw [mul_pow,root_eq,abs_le]
  have p := Nat.cast_le (α:=ℝ) |>.mpr s.ya
  have q := Nat.cast_le (α:=ℝ) |>.mpr s.yb
  push_cast at p q ⊢
  constructor <;> linarith only [p,q]

theorem main_w (s : Target x y w d) :
    8*(x:ℝ)^3*|w-root 3*x| ≤ 122*(x:ℝ)^2+2*d := by
  have h : 13/10 ≤ root 3 := power (by rw [root_eq];norm_num) (root_pos _)
  have g := drift (T:=13/10*(x:ℝ)) (by positivity)
    (show 13/10*(x:ℝ) ≤ w by linarith only [tall s])
    (mul_le_mul_of_nonneg_right h (by positivity : (0:ℝ) ≤ x))
  apply le_trans _ (le_trans g _)
  · exact mul_le_mul_of_nonneg_right (by linarith only [show 0 ≤ (x:ℝ)^3 by positivity])
      (abs_nonneg _)
  rw [mul_pow,root_eq,abs_le]
  have p := Nat.cast_le (α:=ℝ) |>.mpr s.wa
  have q := Nat.cast_le (α:=ℝ) |>.mpr s.wb
  push_cast at p q ⊢
  constructor <;> linarith only [p,q]

end A366724.Trio
#print axioms A366724.Trio.main_y
#print axioms A366724.Trio.main_w
