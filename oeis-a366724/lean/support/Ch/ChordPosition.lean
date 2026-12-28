import ChordCheck
import NineCenter
namespace A366724.Chord
open Seven (Token cost change)
variable {k d e s i t r b : ℤ}

def ratio (k d : ℤ) := 68*k ≤ 100*d ∧ 100*d ≤ 80*k
def band (k a : ℤ) := 306*k^3 ≤ 100*a ∧ 100*a ≤ 357*k^3
def headingOK (k b : ℤ) := 0 ≤ b ∧ 10*b ≤ 121*k^2

theorem center (kp : 560 ≤ k) (c : Token k d r) (h : band k (cost k d r)) :
    ratio k d := by
  obtain ⟨dl,du,rl,ru⟩ := c
  obtain ⟨l,u⟩ := h
  have f := mul_le_mul_of_nonneg_left du (show 0 ≤ 3*k+2 by omega)
  have z := mul_le_mul_of_nonneg_right kp (sq_nonneg k)
  have w := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  unfold cost at l u
  constructor
  · by_contra! g
    have t := Nine.increase (show 0 ≤ 100*d by omega) g.le (show 68*k ≤ 100*k by omega)
    unfold Nine.F at t
    linarith only [t,l,f,z,w,kp,show 0 ≤ d*r by positivity]
  · by_contra! g
    have t := Nine.increase (show 0 ≤ 80*k by omega) g.le (show 100*d ≤ 100*k by omega)
    unfold Nine.F at t
    have a := mul_nonneg (show 0 ≤ 3*k+2-6*r by omega) (show 0 ≤ d by omega)
    linarith only [t,u,a,show 0 < k^3 by positivity]

theorem change_bound (kp : 560 ≤ k) (ip : |i| ≤ 3) (bp : headingOK k b) :
    |change k b i| ≤ 92*k^2 := by
  have kk := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have d : |6*k^2+18*k-1| ≤ 6*k^2+18*k := by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have h := Seven.I.plus (Seven.I.plus (Seven.I.plus
    (Seven.I.times (show |b| ≤ b by rw [abs_of_nonneg bp.1]) ip)
    (Seven.I.times d (Seven.I.power 2 ip))) (Seven.I.times f (Seven.I.power 3 ip)))
    (Seven.I.power 4 ip)
  unfold change
  exact h.trans (by linarith only [bp.2,kk,kp])

theorem natural_box (kp : 560 ≤ k) (ip : |i| ≤ 3) (c : Token (k+i) e t) :
    0 ≤ 24*e*t ∧ 24*e*t ≤ 7*k^2 := by
  obtain ⟨h,_,u,v⟩ := c
  have g := mul_le_mul_of_nonneg_left v (show 0 ≤ e by omega)
  have w := mul_le_mul_of_nonneg_left (abs_le.mp ip).2 (show 0 ≤ e by omega)
  have p := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  exact ⟨by positivity,by linarith only [g,w,sq_nonneg (k+4-2*e),p,kp]⟩

theorem displacement (kp : 560 ≤ k) (ip : |i| ≤ 3) (dc : ratio k d)
    (bp : headingOK k b) (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r+change k b i) : |e-d| ≤ 90 := by
  have ik := abs_le.mp ip
  have g := change_bound kp ip bp
  have bc := natural_box kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := natural_box kp ip c'
  have le := c'.1
  have re := c'.2.1
  have k0 : 0 < k := by omega
  have kk := mul_le_mul_of_nonneg_right kp k0.le
  have w : 4*Seven.chord k d e*(e-d)=change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold Seven.chord
    unfold cost at hit
    linear_combination hit
  have m : |12*i*e*(e+1)| ≤ 38*k^2 := by
    have v := Seven.I.times (Seven.I.times (Seven.I.scale 12 ip)
      (show |e| ≤ k+3 by rw [abs_le];omega)) (show |e+1| ≤ k+4 by rw [abs_le];omega)
    push_cast at v
    exact v.trans (by linarith only [kk,kp])
  obtain ⟨l,u⟩ := dc
  have f := mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ k+3-e by omega)
  have y := mul_nonneg (show 0 ≤ 80*k-100*d by omega) (show 0 ≤ 100*d-20*k by omega)
  have a : 2*k^2 ≤ 5*Seven.chord k d e := by
    unfold Seven.chord
    linarith only [f,sq_nonneg (d-e),y,kk,kp,show e ≤ k+3 by omega]
  have z := Seven.I.plus (Seven.I.minus g m) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  rw [← w,abs_mul] at z
  have x := mul_le_mul_of_nonneg_right (le_abs_self (4*Seven.chord k d e)) (abs_nonneg (e-d))
  apply le_of_mul_le_mul_left _ (show 0 < k^2 by positivity)
  linarith only [x,z,mul_le_mul_of_nonneg_right a (abs_nonneg (e-d)),sq_nonneg k]

end A366724.Chord
#print axioms A366724.Chord.center
#print axioms A366724.Chord.displacement
