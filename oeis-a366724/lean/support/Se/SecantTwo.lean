import SecantDouble
namespace A366724.Secant.Solution
open A366724.Contact
variable {a m d p q i j w : ℕ}
variable (e : Hit a m d)
include e

theorem cofactor (hp : p.Prime) (hq : q.Prime) (wp : 0 < w)
    (z : total a m d ∣ p^i*q*w) (big : (48*w)^2 ≤ m+d) :
    p ≠ q ∧ p ∣ common m d ∧ ¬q ∣ common m d ∧ a+(m+d) < 8*q*w := by
  have f : 0 < 24*w := by omega
  have t : gap a m d ∣ p^i*q*(24*w) := by
    rw [relate,mul_left_comm (p^i*q)]
    exact mul_dvd_mul (dvd_refl 24) z
  have g := Nat.mul_le_mul_left w (show 1 ≤ w from wp)
  have ne : p ≠ q := by
    intro r
    subst q
    rw [← pow_succ] at z
    have m1 := date_bound e hp wp z
    nlinarith only [m1,g,big,wp]
  have nq : ¬q ∣ common m d := by
    intro r
    rw [mul_comm (p^i)] at t
    have s := shared_once e hq hp ne.symm r f t
    linarith only [s,big]
  have y : p ∣ common m d := by
    by_contra h
    have r := missed e hp hq h nq f (i:=i) (j:=1) (by rwa [pow_one])
    nlinarith only [r,wp,g,big]
  have r : gap a m d ∣ p^i*(q*(24*w)) := by rwa [← mul_assoc]
  have l := large_cofactor e hp (Nat.mul_pos hq.pos f) r y
  exact ⟨ne,y,nq,by linarith only [l]⟩

theorem semiprime (hp : p.Prime) (hq : q.Prime) (wp : 0 < w)
    (z : total a m d ∣ p*q*w) : m+d < (48*w)^2 := by
  by_contra! big
  have m1 := cofactor e hp hq wp (i:=1) (by rwa [pow_one]) big
  have m2 := cofactor e hq hp wp (i:=1) (by rwa [pow_one,mul_comm q p]) big
  exact m2.2.2.1 m1.2.1

theorem large_prime (hp : p.Prime) (hq : q.Prime) (wp : 0 < w)
    (z : total a m d ∣ p^i*q^j*w) (big : 144*w ≤ m+d) :
    (p ∣ common m d ∧ ¬q ∣ common m d) ∨ (q ∣ common m d ∧ ¬p ∣ common m d) := by
  have f : 0 < 24*w := by omega
  have t : gap a m d ∣ p^i*q^j*(24*w) := by
    rw [relate,mul_left_comm (p^i*q^j)]
    exact mul_dvd_mul (dvd_refl 24) z
  have any : p ∣ common m d ∨ q ∣ common m d := by
    by_contra! no
    have h := missed e hp hq no.1 no.2 f t
    omega
  have ne : p ≠ q := by
    intro e1
    subst q
    rw [← pow_add] at z
    have u := date_bound e hp wp z
    omega
  have avoid (x : p ∣ common m d) (y : q ∣ common m d) : False := by
    have v := (secant_div a m d).trans t
    rw [mul_assoc] at v
    have k := small hp (nonsquare hp x) v
    rw [mul_left_comm] at k
    have r := small hq (nonsquare hq y) k
    have g : p*q ∣ common m d :=
      (hp.coprime_iff_not_dvd.mpr (fun t ↦ ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp t))).mul_dvd_of_dvd_of_dvd x y
    have w1 := (Nat.mul_le_mul_left _ (Nat.le_of_dvd e.cp g)).trans_lt (large e)
    have z1 := w1.trans_le (Nat.le_of_dvd (Nat.mul_pos hq.pos (Nat.mul_pos hp.pos f)) r)
    have fin : a+(m+d) < 8*w := by
      apply Nat.lt_of_mul_lt_mul_left
      exact (show (p*q)*(a+(m+d)) < p*q*(8*w) by linarith only [z1])
    omega
  exact any.elim (fun h ↦ .inl ⟨h,avoid h⟩) (fun h ↦ .inr ⟨h,fun z ↦ avoid z h⟩)

end A366724.Secant.Solution
#print axioms A366724.Secant.Solution.cofactor
#print axioms A366724.Secant.Solution.semiprime
#print axioms A366724.Secant.Solution.large_prime
