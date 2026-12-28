import FourthMoment
namespace A366724.Fourth
variable {x a b c d l r s z R : ℝ}

theorem dev {p q f g : ℝ} (da : |a-p| ≤ f) (db : |b-q| ≤ g)
    (pa : |p| ≤ l) (pb : |b| ≤ r) :
    |a*b-p*q| ≤ f*r+l*g := by
  rw [show a*b-p*q=(a-p)*b+p*(b-q) by ring]
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_mul da pb (abs_nonneg b) ((abs_nonneg _).trans da))
    (mul_le_mul pa db (abs_nonneg _) ((abs_nonneg _).trans pa))

theorem isolated (xp : 0 < x) (cap : 8192*x ≤ 1) (f : Window x l s r) :
    -(2*x^8) ≤ quad l s r ∧ quad l s r < 0 := by
  obtain ⟨u1,v1,w1⟩ := sizes xp cap
  obtain ⟨s1,r1⟩ := close xp cap f
  have a := abs_le.mp (dev f.first f.third u1 r1)
  have b := abs_le.mp (dev f.second f.second v1 s1)
  have c := abs_le.mp (dev f.third f.third w1 r1)
  have h := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 2)
    (pow_nonneg xp.le 8)
  have g := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 4)
    (pow_nonneg xp.le 8)
  have t := main_term xp cap
  unfold quad at t ⊢
  constructor <;> linarith only [a.1,a.2,b.1,b.2,c.1,c.2,t.1,t.2,h,g,pow_pos xp 8]

theorem integral_loss {L S W : ℤ} (xp : 0 < x) (cap : 8192*x ≤ 1) (rp : 0 < R)
    (f : Window x ((L:ℝ)/R) ((S:ℝ)/R) ((W:ℝ)/R)) :
    1 ≤ 2*R^2*x^8 ∧ quad L S W < 0 := by
  obtain ⟨a,b⟩ := isolated xp cap f
  have e : R^2 * quad ((L:ℝ)/R) ((S:ℝ)/R) ((W:ℝ)/R) = ((quad L S W:ℤ):ℝ) := by
    unfold quad
    push_cast
    field_simp
  have neg : ((quad L S W:ℤ):ℝ)<0 := by
    rw [← e]
    exact mul_neg_of_pos_of_neg (sq_pos_of_pos rp) b
  have w : quad L S W < 0 := by exact_mod_cast neg
  have v : ((quad L S W:ℤ):ℝ) ≤ -1 := by
    exact_mod_cast (show quad L S W ≤ -1 by omega)
  exact ⟨by linarith only [e,v,mul_le_mul_of_nonneg_left a (sq_nonneg R)],w⟩

end A366724.Fourth
#print axioms A366724.Fourth.isolated
#print axioms A366724.Fourth.integral_loss
