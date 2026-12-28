import NormForm
namespace A366724.Radical
variable {X Y Z W K : ℕ} {r q h a b c d t : ℝ}

structure Powers (r q : ℝ) : Prop where
  pos : 0 ≤ r
  eq : r^2=q
  next : q^2=2

theorem kill (f : Powers r q) (t : ℝ) :
    minus r q t (r*t) (q*t) (r*q*t)=0 ∧
    2*t-q*(q*t)=0 ∧ r*q*t-q*(r*t)=0 := by
  unfold minus
  refine ⟨?_,?_,by ring⟩
  · linear_combination -2*q*t*f.eq-t*f.next
  linear_combination -t*f.next

theorem noise (f : Powers r q) (hp : 0 ≤ h)
    (la : 0 ≤ a) (lb : 0 ≤ b) (lc : 0 ≤ c) (ld : 0 ≤ d)
    (ua : a ≤ h) (ub : b ≤ h) (uc : c ≤ h) (ud : d ≤ h) :
    2*|minus r q a b c d| ≤ 7*h ∧ 0 ≤ alt q a b c d ∧ alt q a b c d ≤ 7*h^2 := by
  obtain ⟨qp,qu,ru,z⟩ := values f.pos f.eq f.next
  have top : 0 ≤ 2*a+q*c := by positivity
  have bot : 0 ≤ r*(d+q*b) := mul_nonneg f.pos (by positivity)
  have a1 := mul_le_mul uc qu qp hp
  have b1 := mul_le_mul ud ru f.pos hp
  have c1 := mul_le_mul ub z (mul_nonneg f.pos qp) hp
  refine ⟨?_,by unfold alt;positivity,?_⟩
  · unfold minus
    rw [← abs_of_pos (show (0:ℝ) < 2 by norm_num),← abs_mul,abs_le,abs_of_pos (show (0:ℝ)<2 by norm_num)]
    constructor <;> linarith only [a1,b1,c1,top,bot,ua,hp]
  have h0 : |2*a-q*c| ≤ 2*h := by
    rw [abs_le]
    constructor <;> linarith only [a1,hp,la,ua,mul_nonneg qp lc]
  have h1 : |d-q*b| ≤ q*h := by
    have v : 1 ≤ q := by nlinarith only [qp,f.next]
    rw [abs_le]
    constructor <;> linarith only [mul_nonneg qp lb,ld,ud,mul_le_mul_of_nonneg_left ub qp,
      mul_le_mul_of_nonneg_right v hp]
  have v0 := pow_le_pow_left₀ (abs_nonneg _) h0 2
  have v1 := pow_le_pow_left₀ (abs_nonneg _) h1 2
  rw [sq_abs] at v0
  rw [sq_abs,mul_pow,f.next] at v1
  unfold alt
  linarith only [v0,mul_le_mul v1 qu qp (by positivity)]

theorem shared (f : Powers r q) (hp : 0 ≤ h)
    (A : t ≤ a ∧ a ≤ t+h) (B : r*t ≤ b ∧ b ≤ r*t+h)
    (C : q*t ≤ c ∧ c ≤ q*t+h) (D : r*q*t ≤ d ∧ d ≤ r*q*t+h) :
    2*|minus r q a b c d| ≤ 7*h ∧ 0 ≤ alt q a b c d ∧ alt q a b c d ≤ 7*h^2 := by
  have z := noise f hp (sub_nonneg.mpr A.1) (sub_nonneg.mpr B.1) (sub_nonneg.mpr C.1)
    (sub_nonneg.mpr D.1) (by linarith only [A.2]) (by linarith only [B.2])
    (by linarith only [C.2]) (by linarith only [D.2])
  obtain ⟨u,v,w⟩ := kill f t
  have one : minus r q (a-t) (b-r*t) (c-q*t) (d-r*q*t)=minus r q a b c d := by
    unfold minus at u ⊢
    linarith only [u]
  have two : alt q (a-t) (b-r*t) (c-q*t) (d-r*q*t)=alt q a b c d := by
    unfold alt
    rw [show 2*(a-t)-q*(c-q*t)=2*a-q*c by linarith only [v],
      show d-r*q*t-q*(b-r*t)=d-q*b by linarith only [w]]
  rwa [one,two] at z

theorem whole (f : Powers r q) (big : (100:ℝ) ≤ t)
    (la : 0 ≤ a) (lb : 0 ≤ b) (lc : 0 ≤ c) (ld : 0 ≤ d)
    (ua : a ≤ 2*t+1) (ub : b ≤ 2*t+1) (uc : c ≤ 2*t+1) (ud : d ≤ 2*t+1) :
    |plus r q a b c d| ≤ 13*t := by
  obtain ⟨qp,qu,ru,z⟩ := values f.pos f.eq f.next
  have t0 : 0 ≤ 2*t+1 := by linarith only [big]
  have rp := f.pos
  unfold plus
  rw [abs_of_nonneg (by positivity)]
  linarith only [ua,mul_le_mul uc qu qp t0,mul_le_mul ud ru rp t0,
    mul_le_mul ub z (mul_nonneg rp qp) t0,big]

end A366724.Radical
#print axioms A366724.Radical.shared
#print axioms A366724.Radical.whole
