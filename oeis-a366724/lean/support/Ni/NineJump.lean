import NineCenter
namespace A366724.Nine
open Seven Seven.I
variable {k i b d e t r : ℤ}

theorem disp0 (kp : 1000000 ≤ k) (ip : |i| ≤ 4)
    (_dc : Period k d) (bp : 10*|b| ≤ 61*k^2)
    (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r + change k b i) :
    4*chord k d e*|e-d| ≤ 180*k^2 := by
  have ix := abs_le.mp ip
  have g := move kp ip bp
  have bc := gap kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := gap kp ip c'
  have le := c'.1
  have re := c'.2.1
  have m : |12*i*e*(e+1)| ≤ 50*k^2 := by
    have v := times (times (scale 12 ip)
      (show |e| ≤ k+4 by rw [abs_le];omega)) (show |e+1| ≤ k+5 by rw [abs_le];omega)
    push_cast at v
    exact v.trans (by linarith only [mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega),kp])
  have w : 4*chord k d e*(e-d) = change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold chord
    unfold cost at hit
    linear_combination hit
  have z := plus (minus g m) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  rw [← w,abs_mul] at z
  exact (mul_le_mul_of_nonneg_right (le_abs_self _) (abs_nonneg (e-d))).trans
    (z.trans (by linarith only [sq_nonneg k]))

theorem disp (kp : 1000000 ≤ k) (ip : |i| ≤ 4) (dc : Period k d)
    (bp : 10*|b| ≤ 61*k^2) (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r + change k b i) : |e-d| ≤ 30 := by
  have step := disp0 kp ip dc bp c c' hit
  have ix := abs_le.mp ip
  have le := c'.1
  have re := c'.2.1
  have k0 : 0 < k := by omega
  have kk := mul_le_mul_of_nonneg_right kp k0.le
  have lo := (axis dc).1
  have coarse : |e-d| ≤ 75 := by
    have f := mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ k+4-e by omega)
    have w : 3*k^2 ≤ 5*chord k d e := by
      unfold chord
      linarith only [f,sq_nonneg (d-e),lo,kk,kp,show e ≤ k+4 by omega]
    apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
    linarith only [step,mul_le_mul_of_nonneg_right w (abs_nonneg (e-d))]
  have cd := abs_le.mp coarse
  obtain ⟨ld,ud⟩ := dc
  have tight : 130*k^2 ≤ 100*chord k d e := by
    have a := mul_nonneg (show 0 ≤ 68*k-100*e by omega) (show 0 ≤ 100*e-32*k by omega)
    unfold chord
    linarith only [a,lo,sq_nonneg (d-e),kp,sq_nonneg k]
  have f : |12*i*e*(e+1)| ≤ 23*k^2 := by
    have v := times (scale 12 ip) (le_refl |e*(e+1)|)
    rw [← mul_assoc,abs_of_pos (show 0 < e*(e+1) by positivity)] at v
    have r := pow_le_pow_left₀ (show 0 ≤ 100*e by omega)
      (show 100*e ≤ 68*k by omega) 2
    push_cast at v
    have t : e ≤ k := by omega
    linarith only [r,v,t,kk,kp]
  have g := move kp ip bp
  have bc := gap kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := gap kp ip c'
  have z := plus (minus g f) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  have w : 4*chord k d e*(e-d) = change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold chord
    unfold cost at hit
    linear_combination hit
  rw [← w,abs_mul] at z
  have h := mul_le_mul_of_nonneg_right (le_abs_self (4*chord k d e)) (abs_nonneg (e-d))
  apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
  linarith only [z,h,mul_le_mul_of_nonneg_right tight (abs_nonneg (e-d)),sq_nonneg k]

end A366724.Nine
#print axioms A366724.Nine.disp
