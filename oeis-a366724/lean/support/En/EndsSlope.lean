import EndsForce

namespace A366724.LastFour
variable {r d x y : ℤ}

/- Keep a positive slope margin down to first phase 1, including unequal long jumps. -/
set_option maxHeartbeats 8000000 in
theorem half (hr : 6 ≤ r) (hd : 1 ≤ d) (hx : 2*(r+d)+3 ≤ x)
    (hy : 2*(r+d)+3 ≤ y) :
    d*x^2*y^2 ≤ 2*(4*d*x^2*y^2-V r d*d*x*y+(G r d-W r d)*(x+y)) := by
  obtain ⟨s,hs,rfl⟩ := exists_nonneg_add_of_le hx
  obtain ⟨t,ht,rfl⟩ := exists_nonneg_add_of_le hy
  rcases le_total (d+5) r with b|b
  · obtain ⟨a,ha,rfl⟩ := exists_nonneg_add_of_le b
    obtain ⟨b,hb,rfl⟩ := exists_nonneg_add_of_le hd
    unfold V G W X Z
    rw [← sub_nonneg]
    ring_nf
    positivity
  have gp : r-5 ≤ d := by omega
  obtain ⟨a,ha,rfl⟩ := exists_nonneg_add_of_le gp
  obtain ⟨b,hb,rfl⟩ := exists_nonneg_add_of_le hr
  unfold V G W X Z
  rw [← sub_nonneg]
  ring_nf
  positivity

theorem slope (hr : 6 ≤ r) (hd : 1 ≤ d) (hx : 2*(r+d)+3 ≤ x)
    (hy : 2*(r+d)+3 ≤ y) (xy : x ≤ y) :
    d*(y-x)*x^2*y^2 ≤ 2*(R r d x*y^2-R r d y*x^2) := by
  rw [identity]
  linarith only [mul_le_mul_of_nonneg_left (half hr hd hx hy) (sub_nonneg.mpr xy)]

theorem separate (hr : 6 ≤ r) (hd : 1 ≤ d) (hx : 2*(r+d)+3 ≤ x)
    (hy : 2*(r+d)+3 ≤ y) (xy : x+2 ≤ y) :
    R r d x*2 < x^2 → -y^2 < R r d y*2 → False := by
  intro a b
  have px : 0 < x^2 := pow_pos (by omega) _
  have py : 0 < y^2 := pow_pos (by omega) _
  have w := slope hr hd hx hy (by omega)
  have base : 2 ≤ d*(y-x) := (by
    have u := mul_le_mul hd (show 2 ≤ y-x by omega) (by decide) (by omega)
    omega)
  linarith only [w,mul_lt_mul_of_pos_right a py,mul_lt_mul_of_pos_right b px,
    mul_le_mul_of_nonneg_right base (mul_pos px py).le]

end A366724.LastFour
#print axioms A366724.LastFour.half
#print axioms A366724.LastFour.separate
