import ContactBase
namespace A366724.Contact
open A366724.Moving
variable {a m d g G : ℤ}

theorem z_dvd (s : G ∣ m^2) (r : G ∣ d) : G ∣ z a m d := by
  unfold z
  exact dvd_add (dvd_mul_of_dvd_right r _)
    (dvd_mul_of_dvd_right (dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right s _)) _)

theorem e3_dvd (l : g ∣ m) (s : G ∣ m^2) : g*G ∣ e3 a m := by
  unfold e3
  rw [show m^3=m*m^2 by ring]
  exact dvd_mul_of_dvd_right (mul_dvd_mul l s) _

theorem e4_dvd (s : G ∣ m^2) (r : G ∣ d) : G^2 ∣ e4 a m d := by
  unfold e4
  rw [show m^4=(m^2)^2 by ring,mul_assoc (6*A a)]
  refine dvd_sub (dvd_add (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd s 2) _) ?_)
    (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd r 2) _)
  rw [sq G]
  exact dvd_mul_of_dvd_right (mul_dvd_mul s r) _

theorem e5_dvd (l : g ∣ m) (j : g ∣ d) (s : G ∣ m^2) (r : G ∣ d) :
    g*G^2 ∣ e5 a m d := by
  have t : g*G^2 ∣ d^3 := by
    rw [pow_succ' d 2]
    exact mul_dvd_mul j (pow_dvd_pow_of_dvd r 2)
  have u : g*G^2 ∣ m^3*d := by
    rw [show m^3=m*m^2 by ring,sq G,← mul_assoc g]
    exact mul_dvd_mul (mul_dvd_mul l s) r
  have v : g*G^2 ∣ m^2*d^2 := by
    rw [sq m]
    exact mul_dvd_mul (dvd_mul_of_dvd_left l m) (pow_dvd_pow_of_dvd r 2)
  unfold e5
  rw [mul_assoc 24,mul_assoc 12,pow_succ d 3]
  exact dvd_sub (dvd_sub (dvd_add (dvd_mul_of_dvd_right u _) (dvd_mul_of_dvd_right v _))
    (dvd_mul_of_dvd_right t _)) (dvd_mul_of_dvd_left t _)

theorem conic_dvd (h : kernel a m d) (l : g ∣ m) (j : g ∣ d)
    (s : G ∣ m^2) (r : G ∣ d) (w : g ∣ G) : g*G^2 ∣ conic a m d := by
  have k := z_dvd (a:=a) s r
  rw [identity h]
  refine dvd_add (dvd_add ?_ ?_) (dvd_mul_of_dvd_right (e5_dvd l j s r) _)
  · rw [show g*G^2=G*(g*G) by ring]
    exact mul_dvd_mul k (e3_dvd l s)
  exact mul_dvd_mul (dvd_sub (w.trans k) (dvd_mul_of_dvd_right l _)) (e4_dvd s r)

end A366724.Contact
#print axioms A366724.Contact.conic_dvd
