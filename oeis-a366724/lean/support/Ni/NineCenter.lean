import LocalHeight

/-! A wider interval of periods, covering a positive fraction of a phase. -/
namespace A366724.Nine
open Seven Seven.I
variable {k i b d e t r : ℤ}

def Period (k d : ℤ) := 64*k ≤ 100*d ∧ 100*d ≤ 67*k
def Zone (k a : ℤ) := 282*k^3 ≤ 100*a ∧ 100*a ≤ 298*k^3
def F (k d : ℤ) := 12*k*d^2-8*d^3

theorem increase {K u v : ℤ} (p : 0 ≤ u) (q : u ≤ v) (h : v ≤ K) :
    F K u ≤ F K v := by
  have a := mul_nonneg p (show 0 ≤ K-u by omega)
  have b := mul_nonneg (show 0 ≤ v by omega) (show 0 ≤ K-v by omega)
  have c := mul_nonneg (sub_nonneg.mpr q)
    (show 0 ≤ 3*(u*(K-u)+v*(K-v))+(u-v)^2 by linarith only [a,b,sq_nonneg (u-v)])
  unfold F
  linarith only [c]

theorem centered (kp : 1000000 ≤ k) (c : Token k d r) (h : Zone k (cost k d r)) :
    Period k d := by
  obtain ⟨dl,du,rl,ru⟩ := c
  obtain ⟨l,u⟩ := h
  have v := mul_le_mul du (show r ≤ k by omega) (by omega) (by omega)
  have f := mul_le_mul_of_nonneg_left du (show 0 ≤ 3*k+2 by omega)
  have z := mul_le_mul_of_nonneg_right kp (sq_nonneg k)
  have w := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have a := mul_nonneg (show 0 ≤ 3*k+2 by omega) (show 0 ≤ d by omega)
  unfold cost at l u
  constructor
  · by_contra! g
    have t := increase (show 0 ≤ 100*d by omega) g.le (show 64*k ≤ 100*k by omega)
    unfold F at t
    linarith only [t,l,f,z,w,kp,show 0 ≤ d*r by positivity]
  · by_contra! g
    have t := increase (show 0 ≤ 67*k by omega) g.le (show 100*d ≤ 100*k by omega)
    unfold F at t
    linarith only [t,u,v,z,a,show 0 < k^2 by positivity]

theorem move (kp : 1000000 ≤ k) (ip : |i| ≤ 4) (bp : 10*|b| ≤ 61*k^2) :
    |change k b i| ≤ 121*k^2 := by
  have kk := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have d : |6*k^2+18*k-1| ≤ 6*k^2+18*k := by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have h := plus (plus (plus (times (le_refl |b|) ip) (times d (Seven.I.power 2 ip)))
    (times f (Seven.I.power 3 ip))) (Seven.I.power 4 ip)
  unfold change
  exact h.trans (by linarith only [bp,kk,kp])

theorem gap (kp : 1000000 ≤ k) (ip : |i| ≤ 4) (c : Token (k+i) e t) :
    0 ≤ 24*e*t ∧ 24*e*t ≤ 7*k^2 := by
  obtain ⟨h,_,u,v⟩ := c
  have g := mul_le_mul_of_nonneg_left v (show 0 ≤ e by omega)
  have w := mul_le_mul_of_nonneg_left (abs_le.mp ip).2 (show 0 ≤ e by omega)
  have p := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  exact ⟨by positivity,by linarith only [g,w,sq_nonneg (k+5-2*e),p,kp]⟩

theorem axis (h : Period k d) :
    2211*k^2 ≤ 10000*d*(k-d) ∧ 10000*d*(k-d) ≤ 2304*k^2 := by
  obtain ⟨l,u⟩ := h
  constructor
  · have c := mul_nonneg (show 0 ≤ 67*k-100*d by omega) (show 0 ≤ 100*d-33*k by omega)
    linarith only [c]
  · have c := mul_nonneg (show 0 ≤ 100*d-64*k by omega) (show 0 ≤ 100*d-36*k by omega)
    linarith only [c]

end A366724.Nine
#print axioms A366724.Nine.centered
#print axioms A366724.Nine.axis
