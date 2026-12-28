import ContactDiv
namespace A366724.Contact
open A366724.Moving
variable {a m d : ℤ}

def slope (a : ℤ) := 400*B a^4+2400*A a*C a*B a^2-1849*lead a

set_option maxHeartbeats 1200000 in
theorem coefficients (ha : 3 ≤ a) :
    0 < A a ∧ 0 < B a ∧ 0 < C a ∧ 0 < lead a ∧ 0 < slope a ∧
    860*B a^3*C a < 100*a*slope a ∧
    4*B a^4+30*A a*C a*B a^2 < 10^8*a^8 := by
  obtain ⟨r,hr,rfl⟩ := exists_nonneg_add_of_le ha
  unfold slope lead A B C
  repeat' apply And.intro
  all_goals rw [← sub_pos];ring_nf;positivity

theorem sign (ha : 3 ≤ a) (hm : 100*a ≤ m) (l : 4*m ≤ d) (r : 10*d ≤ 43*m) :
    conic a m d < 0 ∧ -(10^8*a^8*m^2) ≤ conic a m d := by
  obtain ⟨ap,bp,cp,jp,kp,lo,hi⟩ := coefficients ha
  have mp : 0 < m := by omega
  have dp : 0 < d := by omega
  have c1 := mul_lt_mul_of_pos_right lo mp
  have c2 := mul_le_mul_of_nonneg_right hm (mul_nonneg mp.le kp.le)
  have s := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) r 2) jp.le
  have g := mul_le_mul_of_nonneg_left l (show 0 ≤ A a*C a*B a^2*m by positivity)
  have p := mul_le_mul_of_nonneg_left r (show 0 ≤ B a^3*C a by positivity)
  have v := mul_le_mul_of_nonneg_left (show d ≤ 5*m by omega)
    (show 0 ≤ A a*C a*B a^2*m by positivity)
  unfold slope at c1 c2
  unfold conic
  constructor
  · linarith only [c1,c2,s,g,p]
  linarith only [v,mul_le_mul_of_nonneg_right hi.le (sq_nonneg m),
    show 0 ≤ B a^3*C a*d by positivity,mul_nonneg jp.le (sq_nonneg d)]

theorem tiny_sign (ha : 1 ≤ a) (u : a ≤ 2)
    (hm : 100*a ≤ m) (l : 4*m ≤ d) (r : 10*d ≤ 43*m) :
    0 < conic a m d ∧ conic a m d ≤ 10^8*a^8*m^2 := by
  have mp : 1 ≤ m := by omega
  have d0 : 0 ≤ d := by omega
  have md := mul_le_mul_of_nonneg_right (show d ≤ 5*m by omega) (show 0 ≤ m by omega)
  have ld := mul_le_mul_of_nonneg_right l (show 0 ≤ m by omega)
  have s := pow_le_pow_left₀ d0 (show d ≤ 5*m by omega) 2
  have t := pow_le_pow_left₀ (show 0 ≤ 4*m by omega) l 2
  have p := mul_le_mul_of_nonneg_right mp (show 0 ≤ m by omega)
  interval_cases a <;> unfold conic lead A B C <;> norm_num <;> constructor <;>
    linarith only [s,t,md,ld,p,mp,l,r]

end A366724.Contact
#print axioms A366724.Contact.sign
#print axioms A366724.Contact.tiny_sign
