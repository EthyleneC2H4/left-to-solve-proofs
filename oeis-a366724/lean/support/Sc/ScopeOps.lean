import ScopeBall

namespace A366724.Bay.Scope.Box

theorem round (n : ℤ) {d : ℤ} (h : d ≠ 0) :
    |(n:ℚ)-d*((n/d:ℤ):ℚ)| ≤ |(d:ℚ)| := by
  have u := (Int.emod_lt_abs n h).le
  rw [← abs_of_nonneg (Int.emod_nonneg n h),Int.emod_def] at u
  exact_mod_cast u

theorem up (n : ℤ) {d : ℤ} (h : 0 < d) :
    (n:ℚ) ≤ (((n/d:ℤ):ℚ)+1)*d := by
  exact_mod_cast (Int.lt_ediv_add_one_mul_self n h).le

variable {x y : ℚ} {a b : Box}

theorem Has.mul (u : a.Has x) (v : b.Has y) : (a.mul b).Has (x*y) := by
  let n := (|a.c| + a.e)*b.e+a.e* |b.c|
  let k := a.c*b.c/scale
  have f := mul_le_mul v u.bound (abs_nonneg _) (le_trans (abs_nonneg _) v)
  have g := mul_le_mul_of_nonneg_right u (abs_nonneg (b.c:ℚ))
  have t := round (a.c*b.c) spos.ne'
  rw [Int.cast_mul,abs_of_pos scale_pos] at t
  have z : (n:ℚ) ≤ (((n/scale:ℤ):ℚ)+1)*scale := up n spos
  unfold n at z
  simp only [Int.cast_add,Int.cast_mul,Int.cast_abs] at z
  let U := (scale:ℚ)*x*((scale:ℚ)*y-b.c)
  let V := ((scale:ℚ)*x-a.c)*b.c
  let W := (a.c:ℚ)*b.c-scale*k
  have r : |U+V+W| ≤ |U| + |V| + |W| :=
    (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
  rw [show U+V+W=((scale:ℚ)*(x*y)-k)*scale by unfold U V W;ring,
      abs_mul,abs_of_pos scale_pos] at r
  have p : |U| ≤ (b.e:ℚ)*(|(a.c:ℚ)| + a.e) := by
    unfold U
    rw [abs_mul,mul_comm]
    exact f
  have q : |V| ≤ (a.e:ℚ)* |(b.c:ℚ)| := by unfold V;rw [abs_mul];exact g
  change |(scale:ℚ)*(x*y)-k| ≤ ((n/scale+2:ℤ):ℚ)
  rw [Int.cast_add,Int.cast_ofNat]
  apply le_of_mul_le_mul_right _ scale_pos
  change |W| ≤ (scale:ℚ) at t
  linarith only [r,p,q,t,z]

end A366724.Bay.Scope.Box
#print axioms A366724.Bay.Scope.Box.Has.mul
