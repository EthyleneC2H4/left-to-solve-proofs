import LocalHeight
namespace A366724.Seven
open I
variable {k b d r s t i : ℤ}

/-- Exact error after extracting the linear transverse slope. -/
def remX (k d i s : ℤ) :=
  (12*k-24*d)*s^2+(12*k+8)*s-8*s^3+
    (12*d+12*s+24*d*s+12*s^2)*i-(18*k-1)*i^2-(4*k+6)*i^3-i^4

theorem remBound (kp : 10^13 ≤ k) (dk : 0 ≤ d) (ud : d ≤ k)
    (ip : |i| ≤ 3) (sp : |s| ≤ 50) : |remX k d i s| ≤ 10^6*k := by
  have s2 := power 2 sp
  have i2 := power 2 ip
  have e : |d| ≤ k := by rw [abs_le];omega
  have a : |12*k-24*d| ≤ 12*k := by rw [abs_le];omega
  have b : |12*k+8| ≤ 13*k := by rw [abs_le];omega
  have c : |18*k-1| ≤ 18*k := by rw [abs_le];omega
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have term := minus (plus (times a s2) (times b sp)) (scale 8 (power 3 sp))
  have u := times (plus (plus (plus (scale 12 e) (scale 12 sp))
    (times (scale 24 e) sp)) (scale 12 s2)) ip
  have h := minus (minus (minus (plus term u) (times c i2)) (times f (power 3 ip))) (power 4 ip)
  push_cast at h
  unfold remX
  exact h.trans (by norm_num;linarith only [kp])

def theta (k b : ℤ) := 300*b-1600*k^2

theorem strip_equation
    (hit : cost (k+i) (d+s) t = cost k d r + change k b i) :
    7200*(d+s)*t =
      7200*d*r+localLevel i s*k^2-i*theta k b +
      (3*d-2*k)*(400*(3*d+2*k)*i-800*(3*d-k)*s)+300*remX k d i s := by
  unfold cost change at hit
  unfold localLevel theta remX
  linear_combination -300*hit

theorem strip_noise (kp : 10^13 ≤ k) (dk : 0 ≤ d) (ud : d ≤ k)
    (dc : 25000*|3*d-2*k| ≤ k) (ip : |i| ≤ 3) (sp : |s| ≤ 50) :
    |(3*d-2*k)*(400*(3*d+2*k)*i-800*(3*d-k)*s)+300*remX k d i s| ≤ 4*k^2 := by
  have a : |400*(3*d+2*k)| ≤ 2000*k := by rw [abs_le];omega
  have b : |800*(3*d-k)| ≤ 1600*k := by rw [abs_le];omega
  have f := times (le_refl |3*d-2*k|) (minus (times a ip) (times b sp))
  have m := plus f (scale 300 (remBound kp dk ud ip sp))
  push_cast at m
  have u := mul_le_mul_of_nonneg_right dc (show 0 ≤ k by omega)
  have v := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  exact m.trans (by linarith only [u,v,kp])

theorem strip_cover (kp : 10^13 ≤ k) (dk : 0 ≤ d) (ud : d ≤ k)
    (dc : 25000*|3*d-2*k| ≤ k) (ip : |i| ≤ 3) (sp : |s| ≤ 50)
    (token : Token (k+i) (d+s) t) :
    0 ≤ 7200*(d+s)*t ∧ 7200*(d+s)*t ≤ 1604*k^2 := by
  obtain ⟨lo,up,lt,ut⟩ := token
  have c := mul_le_mul_of_nonneg_left ut (show 0 ≤ 7200*(d+s) by omega)
  have h := times (le_refl |3*d-2*k|) (show |800*(3*d-k)| ≤ 1600*k by rw [abs_le];omega)
  have p := mul_le_mul_of_nonneg_right dc (show 0 ≤ k by omega)
  have q := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have g := plus (minus ip sp) (show |(1:ℤ)| ≤ 1 by decide)
  have j := times (plus ip (show |(1:ℤ)| ≤ 1 by decide))
      (show |d| ≤ k by rw [abs_le];omega)
  have z := times sp (show |k-2*d| ≤ k by rw [abs_le];omega)
  have o := times sp g
  have e : 0 ≤ (d+s)*t := mul_nonneg (by omega) (by omega)
  have a := abs_le.mp h
  have b := abs_le.mp j
  have f := abs_le.mp z
  have w := abs_le.mp o
  constructor
  · linarith only [e]
  · linarith only [c,p,q,kp,a.1,a.2,b.1,b.2,f.1,f.2,w.1,w.2]

end A366724.Seven
#print axioms A366724.Seven.strip_equation
#print axioms A366724.Seven.strip_cover
