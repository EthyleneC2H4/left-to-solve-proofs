import SpanSpace
import SpanDelta
namespace A366724.Beam

variable {d i b : ℕ} {c : Chart} {s : ℝ}

theorem allowance {y : ℝ} (dp : 0 < d)
    (h : 300000000*(d:ℝ)*level c d*y ≤
      100000000*(45000+116*d)+(d:ℝ)^2*level c d) : y*S+T ≤ (tol c d:ℝ) := by
  let l := level c d
  let a := S*(100000000*(45000+116*d)+d*d*l)
  let k := 300000000*d*l
  have lp : 0 < l := by unfold l level;omega
  have kp : 0 < k := by unfold k;positivity
  have g : (a:ℝ) < k*((↑(a/k):ℝ)+1) := by exact_mod_cast Nat.lt_mul_div_succ a kp
  have w : (k:ℝ)*(y*S) ≤ a := by
    unfold k a l
    push_cast
    linarith only [mul_le_mul_of_nonneg_right h S_pos.le]
  have f := le_of_mul_le_mul_left (w.trans g.le) (by exact_mod_cast kp : 0 < (k:ℝ))
  change y*S+T ≤ (↑(T+1+a/k):ℝ)
  rw [Nat.cast_add,Nat.cast_add,Nat.cast_one]
  linarith only [f]

theorem Region.level_bound (h : Region c d) (u : i < len c d)
    (e : Zone (angle c d i) s d) : (level c d:ℝ) ≤ d*s := by
  rw [level,Nat.cast_max]
  apply max_le (by exact_mod_cast e.ylo)
  have w : (3:ℝ)*((↑(4*c.a^2*d/3:ℕ)):ℝ) ≤ 4*(c.a:ℝ)^2*d := by
    exact_mod_cast (Nat.mul_div_le (4*c.a^2*d) 3)
  have v := pow_le_pow_left₀ (by positivity : 0 ≤ (c.a:ℝ)) (h.bounded u).2.1 2
  have b := e.range.1
  linarith only [w,mul_le_mul_of_nonneg_right v (Nat.cast_nonneg (α:=ℝ) d),
    mul_le_mul_of_nonneg_right b (Nat.cast_nonneg (α:=ℝ) d)]

theorem Region.near (h : Region c d) (u : i < len c d)
    (e : Zone (angle c d i) s d) (eq : (d:ℝ)*s=2*b+1) :
    (2*b+1)*S ≤ sample c d i+tol c d ∧ sample c d i ≤ (2*b+1)*S+tol c d := by
  have a : 0 < (level c d:ℝ) := by
    exact_mod_cast (show 0 < level c d by unfold level;omega)
  have t := allowance h.dp (e.restrict (h.fit u) a (h.level_bound u e))
  have w := abs_le.mp (h.real_sample u)
  rw [eq] at t
  let q := approx c (angle c d i)
  have l := mul_le_mul_of_nonneg_right (le_abs_self (2*(b:ℝ)+1-d*q)) S_pos.le
  have m := mul_le_mul_of_nonneg_right (neg_le_abs (2*(b:ℝ)+1-d*q)) S_pos.le
  have j : (2*(b:ℝ)+1)*S ≤ sample c d i+(tol c d:ℝ) := by linarith only [t,w.2,l]
  have k : (sample c d i:ℝ) ≤ (2*(b:ℝ)+1)*S+tol c d := by linarith only [t,w.1,m]
  exact_mod_cast And.intro j k

end A366724.Beam
#print axioms A366724.Beam.Region.near
