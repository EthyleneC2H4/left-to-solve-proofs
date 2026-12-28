import Packet
namespace A366724.Seven
open I
variable {k b d r s t i a e : ℤ}

def Token (k d r : ℤ) : Prop := 1 ≤ d ∧ d ≤ k ∧ 1 ≤ r ∧ r ≤ k+1-d

theorem small_change (kp : 10^13 ≤ k) (ip : |i| ≤ 3) (bp : 6*|b| ≤ 37*k^2) :
    |change k b i| ≤ 74*k^2 := by
  have kk := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have d : |6*k^2+18*k-1| ≤ 6*k^2+18*k := by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have h := plus (plus (plus (times (le_refl |b|) ip) (times d (power 2 ip)))
    (times f (power 3 ip))) (power 4 ip)
  unfold change
  exact h.trans (by linarith only [bp,kk,kp])

theorem box (kp : 10^13 ≤ k) (ip : |i| ≤ 3) (c : Token (k+i) e t) :
    0 ≤ 24*e*t ∧ 24*e*t ≤ 7*k^2 := by
  obtain ⟨h,_,u,v⟩ := c
  have g := mul_le_mul_of_nonneg_left v (show 0 ≤ e by omega)
  have w := mul_le_mul_of_nonneg_left (abs_le.mp ip).2 (show 0 ≤ e by omega)
  have p := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  exact ⟨by positivity,by linarith only [g,w,sq_nonneg (k+4-2*e),p,kp]⟩

theorem centered (kp : 10^13 ≤ k) (c : Token k d r)
    (near : 1000*|27*cost k d r-80*k^3| ≤ k^3) :
    25000*|3*d-2*k| ≤ k := by
  obtain ⟨ld,ud,lr,ur⟩ := c
  have k0 : 0 < k := by omega
  have d0 : 0 < d := by omega
  have r0 : 0 < r := by omega
  have a := mul_nonneg (show 0 ≤ d by omega) (show 0 ≤ k-d by omega)
  have y := mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ k-d by omega)
  have gt : 28*k^2 ≤ -72*d^2+60*d*k+40*k^2 := by linarith only [a,y]
  have eq : (3*d-2*k)*(-72*d^2+60*d*k+40*k^2) =
      (27*cost k d r-80*k^3)-108*(3*k+2)*d+648*d*r := by unfold cost;ring
  have y1 := mul_le_mul_of_nonneg_left gt (abs_nonneg (3*d-2*k))
  rw [← abs_of_nonneg (show 0 ≤ -72*d^2+60*d*k+40*k^2 from
     le_trans (by positivity) gt),← abs_mul,eq] at y1
  have v1 := mul_le_mul ud (show r ≤ k by omega) (by omega) (by omega)
  have v2 := mul_le_mul_of_nonneg_right kp (sq_nonneg k)
  have ax : |(27*cost k d r-80*k^3)-108*(3*k+2)*d+648*d*r| ≤
      |27*cost k d r-80*k^3|+108*(3*k+2)*d+648*d*r := by
    have g := plus (minus (le_refl |27*cost k d r-80*k^3|)
       (le_refl |108*(3*k+2)*d|)) (le_refl |648*d*r|)
    rwa [abs_of_pos (by positivity : 0 < 108*(3*k+2)*d),abs_of_pos (by positivity : 0 < 648*d*r)] at g
  have t := y1.trans ax
  have c := mul_le_mul_of_nonneg_left ud (show 0 ≤ 3*k+2 by omega)
  apply le_of_mul_le_mul_right _ (show 0 < k^2 by positivity)
  linarith only [t,c,v1,v2,near,kp,mul_le_mul_of_nonneg_right kp k0.le]

def chord (k d e : ℤ) := (3*k+2)+3*k*(d+e)-2*(d^2+d*e+e^2)

theorem steep (kp : 10^13 ≤ k) (dc : 25000*|3*d-2*k| ≤ k)
    (e1 : 1 ≤ e) (e2 : e ≤ k+3) : 5*k^2 ≤ 8*chord k d e := by
  have l := neg_le_abs (3*d-2*k)
  have u := le_abs_self (3*d-2*k)
  have a := mul_le_mul (show 66*k ≤ 100*d by omega)
    (show 16*k ≤ 10*(3*k-2*d) by omega) (by omega) (by omega)
  have b := mul_le_mul (show 2*d+2*e-3*k ≤ 36*k/100 by omega)
    (show e ≤ k+3 by omega) (by omega) (by omega)
  have t := mul_le_mul_of_nonneg_right (show 100*(36*k/100) ≤ 36*k by omega)
    (show 0 ≤ k+3 by omega)
  unfold chord
  linarith only [a,b,t,kp,sq_nonneg k]

theorem displacement (kp : 10^13 ≤ k) (ip : |i| ≤ 3)
    (dc : 25000*|3*d-2*k| ≤ k) (bp : 6*|b| ≤ 37*k^2)
    (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r+change k b i) : |e-d| ≤ 50 := by
  have ix := abs_le.mp ip
  have g := small_change kp ip bp
  have bc := box kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := box kp ip c'
  have le := c'.1
  have re := c'.2.1
  have h := steep kp dc le (by omega)
  have m : |12*i*e*(e+1)| ≤ 37*k^2 := by
    have v := times (times (scale 12 ip)
      (show |e| ≤ k+3 by rw [abs_le];omega)) (show |e+1| ≤ k+4 by rw [abs_le];omega)
    push_cast at v
    exact v.trans (by linarith only [mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega),kp])
  have w : 4*chord k d e*(e-d) = change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold chord
    unfold cost at hit
    linear_combination hit
  have p := mul_le_mul_of_nonneg_right h (abs_nonneg (e-d))
  have z := plus (minus g m) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  rw [← w,abs_mul,abs_of_nonneg (show 0 ≤ 4*chord k d e by linarith only [h,sq_nonneg k])] at z
  have k0 : 0 < k := by omega
  apply le_of_mul_le_mul_right _ (show 0 < k^2 by positivity)
  linarith only [p,z,sq_nonneg k]
end A366724.Seven
#print axioms A366724.Seven.displacement
