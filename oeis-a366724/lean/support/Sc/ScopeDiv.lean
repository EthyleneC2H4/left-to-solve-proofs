import ScopeOps

namespace A366724.Bay.Scope.Box
variable {x y : ℚ} {a b : Box}

theorem Has.div (u : a.Has x) (v : b.Has y) (s : b.free=true) :
    (a.div b).Has (x/y) := by
  let k := a.c*scale/b.c
  let n := a.e*scale+|k| * b.e+|b.c|
  let d := |b.c| - b.e
  have ne := v.ne s
  have t : b.e < |b.c| := of_decide_eq_true s
  have w : b.c ≠ 0 := abs_pos.mp (v.pos.trans_lt t)
  have dp : 0 < d := sub_pos.mpr t
  have du : 0 < (d:ℚ) := by exact_mod_cast dp
  have z : (d:ℚ) ≤ |(scale:ℚ)*y| := by
    unfold d
    rw [Int.cast_sub,Int.cast_abs]
    have h := abs_sub_abs_le_abs_sub (b.c:ℚ) (scale*y)
    rw [abs_sub_comm (b.c:ℚ)] at h
    exact sub_le_comm.mp (h.trans v)
  let U := ((scale:ℚ)*x-a.c)*scale
  let V := (k:ℚ)*((scale:ℚ)*y-b.c)
  let W := (a.c:ℚ)*scale-b.c*k
  have r : |U-V+W| ≤ |U| + |V| + |W| :=
    (abs_add_le _ _).trans (add_le_add (abs_sub _ _) le_rfl)
  rw [show U-V+W=((scale:ℚ)*(x/y)-k)*(scale*y) by
    unfold U V W;field_simp;ring,abs_mul] at r
  have g : |U| ≤ (a.e:ℚ)*scale := by
    unfold U
    rw [abs_mul,abs_of_pos scale_pos]
    exact mul_le_mul_of_nonneg_right u scale_pos.le
  have h : |V| ≤ |(k:ℚ)| * b.e := by
    unfold V;rw [abs_mul];exact mul_le_mul_of_nonneg_left v (abs_nonneg _)
  have f : |W| ≤ |(b.c:ℚ)| := by
    have p := round (a.c*scale) w
    rw [Int.cast_mul] at p
    exact p
  change |(scale:ℚ)*(x/y)-k| ≤ ((n/d+1:ℤ):ℚ)
  rw [Int.cast_add,Int.cast_one]
  apply le_of_mul_le_mul_right _ du
  apply le_trans (mul_le_mul_of_nonneg_left z (abs_nonneg _))
  apply le_trans r
  apply le_trans _ (up n dp)
  unfold n
  simp only [Int.cast_add,Int.cast_mul,Int.cast_abs]
  exact add_le_add (add_le_add g h) f

end A366724.Bay.Scope.Box
#print axioms A366724.Bay.Scope.Box.Has.div
