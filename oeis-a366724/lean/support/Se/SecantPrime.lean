import SecantLimit
namespace A366724.Secant
open A366724.Contact
variable {a m d p i w : ℕ}

theorem small (hp : p.Prime) {z : ℕ} (u : ¬p^2 ∣ z) (l : z ∣ p^i*w) : z ∣ p*w := by
  have g : z ∣ z.gcd (p^i)*w := dvd_gcd_mul_of_dvd_mul l
  obtain ⟨k,_,r⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right z (p^i))
  have t : k ≤ 1 := by
    by_contra! v
    have a := Nat.gcd_dvd_left z (p^i)
    rw [r] at a
    exact u ((pow_dvd_pow _ (by omega : 2 ≤ k)).trans a)
  rw [r] at g
  exact g.trans (mul_dvd_mul (by simpa using pow_dvd_pow p t) (dvd_refl _))

namespace Solution
variable (h : Hit a m d)
include h

theorem large_cofactor (hp : p.Prime) (mp : 0 < w)
    (z : gap a m d ∣ p^i*w) (l : p ∣ common m d) : 3*(a+(m+d)) < w := by
  have s := (secant_div a m d).trans z
  have t := small hp (nonsquare hp l) s
  have r := (large h).trans_le (Nat.le_of_dvd (Nat.mul_pos hp.pos mp) t)
  have k := Nat.mul_le_mul_left (3*(a+(m+d))) (Nat.le_of_dvd h.cp l)
  apply Nat.lt_of_mul_lt_mul_right
  exact (k.trans_lt r).trans_eq (Nat.mul_comm p w)

theorem two_left (hp : p.Prime) (z : gap a m d ∣ p^i*w)
    (l : ¬p ∣ common m d) :
    ((m+d) ∣ w ∨ (m+d+m) ∣ 2*w) ∧
    (m ∣ w ∨ (m+d+m) ∣ 2*w) ∧ ((m+d) ∣ w ∨ m ∣ w) := by
  have up (n : ℕ) (e : ¬p ∣ n) : Nat.Coprime n (p^i) :=
    ((hp.coprime_iff_not_dvd.mpr e).pow_left _).symm
  have f (e : ¬p ∣ m+d) := (up _ e).dvd_of_dvd_mul_left ((firstDiv a m d).trans z)
  have t (e : ¬p ∣ m) := (up _ e).dvd_of_dvd_mul_left ((secondDiv h).trans z)
  have k (e : ¬p ∣ m+d+m) : m+d+m ∣ 2*w := by
    have v := (pairDiv h).trans (mul_dvd_mul (dvd_refl 2) z)
    rw [mul_left_comm] at v
    exact (up _ e).dvd_of_dvd_mul_left v
  have ne (b : p ∣ m+d) : ¬p ∣ m :=
    fun c ↦ l (Nat.dvd_gcd ((Nat.dvd_add_iff_right c).mpr b) c)
  by_cases a1 : p ∣ m+d
  · have q := ne a1
    exact ⟨.inr (k (fun e ↦ q ((Nat.dvd_add_iff_right a1).mpr e))),.inl (t q),.inr (t q)⟩
  refine ⟨.inl (f a1),?_,.inl (f a1)⟩
  by_cases a2 : p ∣ m
  · exact .inr (k (fun e ↦ a1 ((Nat.dvd_add_iff_left a2).mpr e)))
  exact .inl (t a2)

theorem gap_bound (hp : p.Prime) (mp : 0 < w) (z : gap a m d ∣ p^i*w) :
    m+d < 2*w := by
  by_cases p0 : p ∣ common m d
  · have q := large_cofactor h hp mp z p0
    omega
  rcases (two_left h hp z p0).1 with u|u
  · have r := Nat.le_of_dvd mp u
    omega
  have k := Nat.le_of_dvd (by omega : 0 < 2*w) u
  have t := h.hl
  omega

theorem date_bound (hp : p.Prime) (mp : 0 < w) (z : total a m d ∣ p^i*w) :
    m+d < 48*w := by
  have g : gap a m d ∣ p^i*(24*w) := by
    rw [relate,mul_left_comm (p^i)]
    exact mul_dvd_mul (dvd_refl 24) z
  have t := gap_bound h hp (by omega) g
  omega

end Solution
end A366724.Secant
#print axioms A366724.Secant.Solution.large_cofactor
#print axioms A366724.Secant.Solution.date_bound
