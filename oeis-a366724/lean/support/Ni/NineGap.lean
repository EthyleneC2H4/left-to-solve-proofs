import NineTail
namespace A366724.Nine

def quad (U V n x y : ℤ) := 200*(x+y)*U-60000*V-24*n*x*y
def Test (U V n S : ℤ) :=
  S < 3000*quad U V n 64 64 ∧ S < 3000*quad U V n 64 67 ∧ S < 3000*quad U V n 67 67

variable {k d U V n S E W : ℤ}

theorem bern (kp : 1000000 ≤ k) (p : Period k d) (h : Test U V n S) :
    S*k^2 < 30000000*(4*d*k*U-6*k^2*V-24*n*d^2) := by
  obtain ⟨a,b,c⟩ := h
  obtain ⟨l,u⟩ := p
  let x := 67*k-100*d
  let y := 100*d-64*k
  have sx : 0 ≤ x := by unfold x;omega
  have sy : 0 ≤ y := by unfold y;omega
  have R : (x+y)^2*S <
      x^2*(3000*quad U V n 64 64)+2*x*y*(3000*quad U V n 64 67)+
      y^2*(3000*quad U V n 67 67) := by
    have t := mul_le_mul_of_nonneg_left b.le (show 0 ≤ 2*x*y by positivity)
    rcases sx.eq_or_lt with e|e
    · have zp : 0 < y := by unfold x at e;unfold y;omega
      linarith only [t,mul_le_mul_of_nonneg_left a.le (sq_nonneg x),
        mul_lt_mul_of_pos_left c (show 0 < y^2 by positivity)]
    linarith only [t,mul_lt_mul_of_pos_left a (show 0 < x^2 by positivity),
      mul_le_mul_of_nonneg_left c.le (sq_nonneg y)]
  unfold quad x y at R
  linarith only [R]

theorem narrow (kp : 1000000 ≤ k) (p : Period k d) (h : Test U V n S)
    (err : 30*|E| ≤ S*k) : |E| < 4*d*k*U-6*k^2*V-24*n*d^2 := by
  have t := mul_le_mul_of_nonneg_right kp (abs_nonneg E)
  have g := mul_le_mul_of_nonneg_right err (show 0 ≤ k by omega)
  linarith only [t,g,bern kp p h]

theorem impossible (kp : 1000000 ≤ k) (p : Period k d)
    (l : Test U V n S) (u : Test (-U) (-V) (-n-1) S)
    (err : 30*|E| ≤ S*k) (eq : 24*d^2*W= -4*d*k*U+6*k^2*V+E) : False := by
  have x := narrow kp p l err
  have y := narrow kp p u err
  rcases le_or_gt (-n) W with a|a
  · have w := mul_le_mul_of_nonneg_left a (sq_nonneg d)
    linarith only [x,eq,w,le_abs_self E]
  have w := mul_le_mul_of_nonneg_left (show W ≤ -n-1 by omega) (sq_nonneg d)
  linarith only [y,eq,w,neg_le_abs E]

end A366724.Nine
#print axioms A366724.Nine.bern
#print axioms A366724.Nine.impossible
