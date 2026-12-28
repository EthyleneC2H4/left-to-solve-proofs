import Vectors
namespace A366724.Seven
variable {k d a b c g : ℤ} {s z e : ℤ → ℤ} {w : Six}

def dot (w : Six) (f : ℤ → ℤ) :=
  eval6 w (f (-1)) (f 1) (f (-2)) (f 2) (f (-3)) (f 3)

theorem dot_bound (_kp : 0 < k) (small : weightBound w)
    (bound : ∀ i, |i| ≤ 3 → |e i| ≤ 10^7*k) : |dot w e| ≤ 4*10^9*k := by
  have h {r i : ℤ} (r0 : |r| ≤ 64) (i0 : |i| ≤ 3) :
      |r*e i| ≤ 64*(10^7*k) := by
    rw [abs_mul]
    exact mul_le_mul r0 (bound i i0) (abs_nonneg _) (by decide)
  obtain ⟨h1,h2,h3,h4,h5,h6⟩ := small
  have t1 := abs_le.mp (h (i:=-1) h1 (by decide))
  have t2 := abs_le.mp (h (i:=1) h2 (by decide))
  have t3 := abs_le.mp (h (i:=-2) h3 (by decide))
  have t4 := abs_le.mp (h (i:=2) h4 (by decide))
  have t5 := abs_le.mp (h (i:=-3) h5 (by decide))
  have t6 := abs_le.mp (h (i:=3) h6 (by decide))
  rw [dot,eval6,abs_le]
  constructor <;> linarith only [t1.1,t1.2,t2.1,t2.2,t3.1,t3.2,t4.1,t4.2,
    t5.1,t5.2,t6.1,t6.2]

theorem project (ok : Legal w (tab s))
    (hit : ∀ i, |i| ≤ 3 →
      24*d^2*z i = a*i+b*i^2+c*s i+g*(i*s i) -
       4*d*k*(i^3+3*(s i)^2)+6*k^2*(i^2*s i)+e i) :
    24*d^2*dot w z = -4*d*k*U w (tab s)+6*k^2*V w (tab s)+dot w e := by
  obtain ⟨_,h1,h2,h3,h4,_⟩ := ok
  have x1 := hit (-1) (by decide)
  have x2 := hit 1 (by decide)
  have x3 := hit (-2) (by decide)
  have x4 := hit 2 (by decide)
  have x5 := hit (-3) (by decide)
  have x6 := hit 3 (by decide)
  unfold U V
  simp only [dot,moment,eval6,tab] at h1 h2 h3 h4 ⊢
  linear_combination w.a*x1+w.b*x2+w.c*x3+w.d*x4+w.e*x5+w.f*x6
    +a*h1+b*h2+c*h3+g*h4

theorem residual {u v : ℤ} (kp : 10^13 ≤ k) (dp : 0 ≤ d) (dk : d ≤ k)
    (close : 25000*|3*d-2*k| ≤ k) (a : |u| ≤ 2000) (b : |v| ≤ 500)
    (small : |g| ≤ 4*10^9*k) :
    |(3*d-2*k)*(32*d*u-24*(3*d+2*k)*v)+16*g| < 24*d^2 := by
  have du : |32*d*u| ≤ 32*d*2000 := by
    rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ 32*d)]
    exact mul_le_mul_of_nonneg_left a (by positivity)
  have u1 := abs_le.mp du
  have v1 : |24*(3*d+2*k)*v| ≤ 24*(3*d+2*k)*500 := by
    have h : 0 ≤ 24*(3*d+2*k) := by omega
    rw [abs_mul,abs_of_nonneg h]
    exact mul_le_mul_of_nonneg_left b h
  have t : |32*d*u-24*(3*d+2*k)*v| ≤ 124000*k := by
    obtain ⟨h₁,h₂⟩ := abs_le.mp v1
    rw [abs_le]
    omega
  have eb := mul_le_mul close t (abs_nonneg _) (by omega)
  have band := abs_le.mp (show |25000*(3*d-2*k)| ≤ k by rw [abs_mul];norm_num;exact close)
  have r := pow_le_pow_left₀ (by omega : 0 ≤ 3*k) (show 3*k ≤ 5*d by omega) 2
  have sc := mul_le_mul_of_nonneg_right kp (by omega : 0 ≤ k)
  refine lt_of_le_of_lt (abs_add_le _ _) ?_
  rw [abs_mul,abs_mul,abs_of_pos (by decide : (0:ℤ) < 16)]
  linarith only [eb,small,r,sc,kp]

theorem coefficient_ban (kp : 10^13 ≤ k) (dp : 0 ≤ d) (dk : d ≤ k)
    (close : 25000*|3*d-2*k| ≤ k) (ok : Legal w (tab s))
    (hit : ∀ i, |i| ≤ 3 →
      24*d^2*z i = a*i+b*i^2+c*s i+g*(i*s i) -
       4*d*k*(i^3+3*(s i)^2)+6*k^2*(i^2*s i)+e i)
    (bound : ∀ i, |i| ≤ 3 → |e i| ≤ 10^7*k) : False := by
  have m := project ok hit
  obtain ⟨small,_,_,_,_,u,v,nd⟩ := ok
  have r := residual kp dp dk close u v (dot_bound (by omega) small bound)
  let X := 16*dot w z - (-4*U w (tab s)+9*V w (tab s))
  have eq : 24*d^2*X = (3*d-2*k)*(32*d*U w (tab s)-24*(3*d+2*k)*V w (tab s))+16*dot w e := by
    unfold X
    linear_combination 16*m
  rw [← eq,abs_mul,abs_of_nonneg (by positivity : 0 ≤ 24*d^2)] at r
  have xn : 1 ≤ |X| := by
    have x0 : X ≠ 0 := by unfold X;omega
    have := abs_pos.mpr x0
    omega
  have ge := mul_le_mul_of_nonneg_left xn (by positivity : 0 ≤ 24*d^2)
  rw [mul_one] at ge
  exact r.not_ge ge
end A366724.Seven
#print axioms A366724.Seven.coefficient_ban
