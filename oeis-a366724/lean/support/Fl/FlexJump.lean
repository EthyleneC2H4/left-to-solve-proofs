import FlexCenter
namespace A366724.Flex
open Seven Nine
variable {k i d e b t r : ℤ}

theorem jump (kp : 22000 ≤ k) (ip : |i| ≤ 4) (dc : Span k d)
    (bp : 0 ≤ b ∧ 10*b ≤ 121*k^2) (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r+change k b i) : |e-d| ≤ 30 := by
  have ik := abs_le.mp ip
  have g := change_bound kp ip bp
  have bc := natural_box kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := natural_box kp ip c'
  have le := c'.1
  have re := c'.2.1
  have k0 : 0 < k := by omega
  have kk := mul_le_mul_of_nonneg_right kp k0.le
  have dw := wide dc
  unfold Nine.width at dw
  have w : 4*chord k d e*(e-d)=change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold chord
    unfold cost at hit
    linear_combination hit
  have coarse : |e-d| ≤ 102 := by
    have m : |12*i*e*(e+1)| ≤ 50*k^2 := by
      have v := I.times (I.times (I.scale 12 ip)
        (show |e| ≤ k+4 by rw [abs_le];omega)) (show |e+1| ≤ k+5 by rw [abs_le];omega)
      push_cast at v
      exact v.trans (by linarith only [kk,kp])
    have f := mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ k+4-e by omega)
    have a : 2*k^2 ≤ 4*chord k d e := by
      unfold chord
      linarith only [f,sq_nonneg (d-e),dw,kk,kp,show e ≤ k+4 by omega]
    have z := I.plus (I.minus g m) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
    rw [← w,abs_mul] at z
    have x := mul_le_mul_of_nonneg_right (a.trans (le_abs_self _)) (abs_nonneg (e-d))
    apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
    linarith only [x,z,sq_nonneg k]
  have bounds := abs_le.mp coarse
  obtain ⟨ld,ud⟩ := dc
  have el : 655*k ≤ 1000*e := by omega
  have eh : 1000*e ≤ 755*k := by omega
  have tight : 446*k^2 ≤ 400*chord k d e := by
    have a := mul_nonneg (show 0 ≤ 755*k-1000*e by omega)
      (show 0 ≤ 1000*e-245*k by omega)
    unfold chord
    linarith only [a,dw,sq_nonneg (d-e),kp,sq_nonneg k]
  have cap : |b-12*e*(e+1)| ≤ 7*k^2 := by
    have l := pow_le_pow_left₀ (show 0 ≤ 655*k by omega) el 2
    have u := pow_le_pow_left₀ (show 0 ≤ 1000*e by omega) eh 2
    rw [abs_le]
    constructor <;> linarith only [l,u,bp.1,bp.2,eh,le,kk,kp]
  have p := I.times cap ip
  have z := I.times (show |6*k^2+18*k-1| ≤ 6*k^2+18*k by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]) (I.power 2 ip)
  have x := I.times (show |4*k+6| ≤ 5*k by rw [abs_le];omega) (I.power 3 ip)
  have u := I.plus (I.plus (I.plus (I.plus p z) x) (I.power 4 ip))
    (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  rw [show (b-12*e*(e+1))*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4=
      change k b i-12*i*e*(e+1) by unfold change;ring,← w,abs_mul] at u
  have h := mul_le_mul_of_nonneg_right (le_abs_self (4*chord k d e)) (abs_nonneg (e-d))
  apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
  linarith only [u,h,mul_le_mul_of_nonneg_right tight (abs_nonneg (e-d)),kk,kp]

end A366724.Flex
#print axioms A366724.Flex.jump
