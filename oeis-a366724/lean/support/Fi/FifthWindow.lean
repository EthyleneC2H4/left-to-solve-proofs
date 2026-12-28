import FifthForm
namespace A366724.Fifth
open A366724.Fourth
variable {x l s r dx : ℝ}

set_option maxHeartbeats 5000000 in
theorem older (xp : 0 < x) (cap : 10^10*x ≤ 1) :
    -(49348*x^8) ≤ 100000*quad (u x) (v x) (w x) ∧
    100000*quad (u x) (v x) (w x) ≤ -(49346*x^8) := by
  obtain ⟨t,tp,rfl⟩ := Fifth.inv xp cap
  unfold quad u v w
  constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

theorem scaled (xp : 0 < x) (cap : 10^10*x ≤ 1) (f : Window x l s r) :
    -(49349*x^8) ≤ 100000*quad l s r ∧ 100000*quad l s r ≤ -(49345*x^8) := by
  have ck : 8192*x ≤ 1 := by linarith
  obtain ⟨u1,v1,w1⟩ := sizes xp ck
  obtain ⟨s1,r1⟩ := close xp ck f
  have a := abs_le.mp (dev f.first f.third u1 r1)
  have b := abs_le.mp (dev f.second f.second v1 s1)
  have c := abs_le.mp (dev f.third f.third w1 r1)
  have h := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 2)
    (pow_nonneg xp.le 8)
  have g := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 4)
    (pow_nonneg xp.le 8)
  have t := older xp cap
  unfold quad at t ⊢
  constructor <;> linarith only [a.1,a.2,b.1,b.2,c.1,c.2,t.1,t.2,h,g,pow_pos xp 8]


theorem model (xp : 0 < x) (cap : 10^10*x ≤ 1) (dp : 0 ≤ dx) (dz : dx ≤ 4*x^6) :
    31706*x^10-14700200*dx*x^2 ≤ 100000*energyAt (weighted dx) x ∧
    100000*energyAt (weighted dx) x ≤ 31707*x^10-14699800*dx*x^2 := by
  have g : 10^7*dx ≤ x^2 := by
    have h := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 4) (sq_nonneg x)
    linarith only [h,dz,pow_nonneg xp.le 6]
  have f := mul_le_mul_of_nonneg_left g dp
  have t := mul_le_mul_of_nonneg_left (second xp cap).1 dp
  have s := mul_le_mul_of_nonneg_left (second xp cap).2 dp
  have k := abs_le.mp (last xp cap)
  rw [expand]
  constructor <;> linarith only [f,mul_le_mul_of_nonneg_left k.1 (sq_nonneg dx),
    mul_le_mul_of_nonneg_left k.2 (sq_nonneg dx),t,s,(first xp cap).1,(first xp cap).2]

end A366724.Fifth
#print axioms A366724.Fifth.scaled
#print axioms A366724.Fifth.model

