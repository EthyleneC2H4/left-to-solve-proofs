import SecantSquareFree
namespace A366724.Secant
open A366724.Contact
variable {a m d p q r i j w : ℕ}

theorem low_product (e : Hit a m d) (wp : 0 < w)
    (h : total a m d ∣ (m+d)*m*(m+d+m)*w) : a+(m+d) < 8*w := by
  have g := Nat.le_of_dvd (by have := e.hl;positivity) h
  have t := Solution.exact_product e
  rw [relate] at t
  have p := Solution.big e
  have k : 3*(a+(m+d))^2 < (jval a m d).natAbs := by
    apply Int.ofNat_lt.mp
    rw [Int.natCast_natAbs]
    rw [Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow,Nat.cast_add,Nat.cast_add]
    exact p.trans_le (le_abs_self _)
  have h1 : (jval a m d).natAbs ≤ 24*d*w := by
    apply Nat.le_of_mul_le_mul_left _ (by have := e.hl;positivity :
      0 < (m+d)*m*(m+d+m))
    linarith only [t,Nat.mul_le_mul_left (24*d) g]
  apply Nat.lt_of_mul_lt_mul_left
  exact (show (3*(a+(m+d)))*(a+(m+d)) < 3*(a+(m+d))*(8*w) by
    linarith only [k,h1,Nat.mul_le_mul_right (24*w) (show d ≤ a+(m+d) by omega)])

theorem unassigned (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (e : Hit a m d) (pq : p ≠ q) (wp : 0 < w)
    (miss : ¬r ∣ (m+d)*m*(m+d+m))
    (z : total a m d ∣ p*q*r*w) : m+d ≤ (48*w)^2 := by
  have t := (initial e).mono (mul_dvd_mul (dvd_refl 2) (show gap a m d ∣ 24*(p*q*r*w) by
    rw [relate];exact mul_dvd_mul (dvd_refl 24) z))
  rw [show 2*(24*(p*q*r*w))=r*(p*q*(48*w)) by ring] at t
  exact raw_two hp hq pq e (by omega) (t.cancel hr miss)

theorem three_bound (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (e : Hit a m d) (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (wp : 0 < w)
    (z : total a m d ∣ p*q*r*w) : m+d ≤ (48*w)^2 := by
  by_cases t : r ∣ (m+d)*m*(m+d+m)
  · by_cases l : q ∣ (m+d)*m*(m+d+m)
    · by_cases k : p ∣ (m+d)*m*(m+d+m)
      · have u1 := hp.coprime_iff_not_dvd.mpr
          (fun s ↦ pq ((Nat.prime_dvd_prime_iff_eq hp hq).mp s))
        have u2 := hp.coprime_iff_not_dvd.mpr
          (fun s ↦ pr ((Nat.prime_dvd_prime_iff_eq hp hr).mp s))
        have u3 := hq.coprime_iff_not_dvd.mpr
          (fun s ↦ qr ((Nat.prime_dvd_prime_iff_eq hq hr).mp s))
        have j := (Nat.coprime_mul_iff_left.mpr ⟨u2,u3⟩).mul_dvd_of_dvd_of_dvd
          (u1.mul_dvd_of_dvd_of_dvd k l) t
        have f := low_product e wp (z.trans (mul_dvd_mul j (dvd_refl _)))
        nlinarith only [wp,f,Nat.zero_le a]
      exact unassigned hq hr hp e qr wp k (by rwa [show q*r*p=p*q*r by ring])
    exact unassigned hp hr hq e pr wp l (by rwa [mul_right_comm p r q])
  exact unassigned hp hq hr e pq wp t z

theorem three (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (e : Hit a m d) (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (wp : 0 < w)
    (z : total a m d ∣ p*q*r*w) : 5 ≤ w := by
  have u := three_bound hp hq hr e pq pr qr wp z
  have t := Filters.beyond e
  by_contra! small
  have y := Nat.pow_le_pow_left (show 48*w ≤ 192 by omega) 2
  norm_num at y
  omega

end A366724.Secant
#check @A366724.Secant.three
#print axioms A366724.Secant.three_bound
#print axioms A366724.Secant.three
