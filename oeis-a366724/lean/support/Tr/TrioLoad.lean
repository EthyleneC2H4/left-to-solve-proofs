import TrioFact
namespace A366724.Trio
variable {x y w d a b c z : ℕ} {R S T U V : ℝ}

theorem charge (s : Target x y w d) (fz : z^5 ≤ a^3) (ax : a ≤ x)
    (t : 4*(x:ℝ)^3*U ≤ 64*(x:ℝ)^2+d) :
    32*(a:ℝ)*z*U ≤ 512*(z:ℝ)+a := by
  have l := s.big
  have size : (0:ℝ) < x := by exact_mod_cast (show 0 < x by omega)
  have r : (a:ℝ) ≤ x := by exact_mod_cast ax
  have f : 8*(d:ℝ)*z ≤ (x:ℝ)^3 := by exact_mod_cast toll s fz ax
  have g := mul_le_mul_of_nonneg_right t (by positivity : (0:ℝ) ≤ 8*z)
  have e : 32*(x:ℝ)*z*U ≤ 512*(z:ℝ)+x := by
    apply le_of_mul_le_mul_right _ (show 0 < (x:ℝ)^2 by positivity)
    linarith only [g,f]
  apply le_of_mul_le_mul_right _ size
  linarith only [mul_le_mul_of_nonneg_left e (show (0:ℝ) ≤ a by positivity),
    mul_le_mul_of_nonneg_right r (show (0:ℝ) ≤ z by positivity)]

theorem fees (s : Target x y w d) (fz : z^5 ≤ a^3) (ax : a ≤ x) :
    32*(a:ℝ)*z*|y-root 2*x| ≤ 512*(z:ℝ)+a ∧
    32*(a:ℝ)*z*|w-root 3*x| ≤ 512*(z:ℝ)+a := by
  exact ⟨charge s fz ax (main_y s),charge s fz ax
    (by linarith only [main_w s,sq_nonneg (x:ℝ)])⟩

theorem close (n t f : ℕ)
    (l : f^4 ≤ n*t^4) (h : n*t^4 ≤ (f+1)^4) : |t*root n-f| ≤ 1 := by
  have r : (t*(root n):ℝ)^4=n*(t:ℝ)^4 := by rw [mul_pow,root_eq,mul_comm]
  have a : (f:ℝ) ≤ t*root n := by
    apply power _ (mul_nonneg (by positivity) (root_pos _))
    rw [r]
    exact_mod_cast l
  have b : (t:ℝ)*root n ≤ f+1 := by
    apply power _ (by positivity)
    rw [r]
    exact_mod_cast h
  rw [abs_le]
  constructor <;> linarith only [a,b]

theorem double (h : |U| ≤ R) (g : |V| ≤ S) : |T+U+V| ≤ |T|+R+S := by
  exact (abs_add_le _ _).trans (add_le_add
    ((abs_add_le _ _).trans (add_le_add le_rfl h)) g)

structure Const where
  t : ℕ
  u : ℕ
  v : ℕ

def valid (h : Const) :=
  0 < h.t ∧ h.u^4 ≤ 2*h.t^4 ∧ 2*h.t^4 ≤ (h.u+1)^4 ∧
  h.v^4 ≤ 3*h.t^4 ∧ 3*h.t^4 ≤ (h.v+1)^4

def residue (h : Const) (p q r : ℤ) :=
  |p*(h.t:ℤ)+q*h.u+r*h.v|+|q|+|r|

theorem coeff {h : Const} (ok : valid h) (p q r : ℤ) :
    (h.t:ℝ)*|p+q*root 2+r*root 3| ≤ residue h p q r := by
  have a := close 2 h.t h.u ok.2.1 ok.2.2.1
  have b := close 3 h.t h.v ok.2.2.2.1 ok.2.2.2.2
  have u : |(q:ℝ)*(h.t*root 2-h.u)| ≤ |(q:ℝ)| := by
    rw [abs_mul];exact mul_le_of_le_one_right (abs_nonneg _) a
  have v : |(r:ℝ)*(h.t*root 3-h.v)| ≤ |(r:ℝ)| := by
    rw [abs_mul];exact mul_le_of_le_one_right (abs_nonneg _) b
  rw [← abs_of_nonneg (Nat.cast_nonneg h.t : (0:ℝ) ≤ h.t),← abs_mul]
  unfold residue
  push_cast
  rw [show (h.t:ℝ)*(p+q*root 2+r*root 3) = (p:ℝ)*h.t+q*h.u+r*h.v+
    q*(h.t*root 2-h.u)+r*(h.t*root 3-h.v) by ring]
  exact double u v

end A366724.Trio
#print axioms A366724.Trio.coeff
#print axioms A366724.Trio.fees
