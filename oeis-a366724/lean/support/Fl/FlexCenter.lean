import NineBan
namespace A366724.Flex
open Seven Nine
variable {k i b d e t r : ℤ}

def Span (k d : ℤ) := 66*k ≤ 100*d ∧ 100*d ≤ 75*k
def Zone (k a : ℤ) := 2930*k^3 ≤ 1000*a ∧ 1000*a ≤ 3372*k^3

theorem centered (kp : 22000 ≤ k) (c : Token k d r) (h : Zone k (cost k d r)) :
    Span k d := by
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
    have t := increase (show 0 ≤ 100*d by omega) g.le (show 66*k ≤ 100*k by omega)
    unfold F at t
    linarith only [t,l,f,z,w,kp,show 0 ≤ d*r by positivity]
  · by_contra! g
    have t := increase (show 0 ≤ 75*k by omega) g.le (show 100*d ≤ 100*k by omega)
    unfold F at t
    linarith only [t,u,v,z,a,show 0 < k^2 by positivity]


theorem change_bound (kp : 22000 ≤ k) (ip : |i| ≤ 4) (bp : 0 ≤ b ∧ 10*b ≤ 121*k^2) :
    |change k b i| ≤ 145*k^2 := by
  have kk := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have d : |6*k^2+18*k-1| ≤ 6*k^2+18*k := by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have h := I.plus (I.plus (I.plus (I.times (show |b| ≤ b by rw [abs_of_nonneg bp.1]) ip)
    (I.times d (I.power 2 ip))) (I.times f (I.power 3 ip))) (I.power 4 ip)
  unfold change
  exact h.trans (by linarith only [bp.2,kk,kp])

theorem natural_box (kp : 22000 ≤ k) (ip : |i| ≤ 4) (c : Token (k+i) e t) :
    0 ≤ 24*e*t ∧ 24*e*t ≤ 7*k^2 := by
  obtain ⟨h,_,u,v⟩ := c
  have g := mul_le_mul_of_nonneg_left v (show 0 ≤ e by omega)
  have w := mul_le_mul_of_nonneg_left (abs_le.mp ip).2 (show 0 ≤ e by omega)
  have p := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  exact ⟨by positivity,by linarith only [g,w,sq_nonneg (k+5-2*e),p,kp]⟩

theorem wide (dc : Span k d) : 9*k^2 ≤ 2*Nine.width k d := by
  obtain ⟨l,u⟩ := dc
  have a := mul_nonneg (show 0 ≤ 75*k-100*d by omega) (show 0 ≤ 100*d-25*k by omega)
  unfold Nine.width
  linarith only [a]

end A366724.Flex
#print axioms A366724.Flex.centered
#print axioms A366724.Flex.wide
