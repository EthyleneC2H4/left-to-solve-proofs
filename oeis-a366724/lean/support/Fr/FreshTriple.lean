import FreshShared

namespace A366724.Fresh
open Contact Secant

variable {a m d p q r w : ℕ}

theorem off (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (t : ¬r ∣ raw m d) (s : 0 < w)
    (v : total a m d ∣ p*q*r*w) : 10*(m+d) < 1272*w := by
  have y := after_cancel e hr t v
  by_cases f : p ∣ common m d
  · have z := shared e hp hq pq f s y
    omega
  by_cases g : q ∣ common m d
  · rw [mul_comm p q] at y
    have z := shared e hq hp pq.symm g s y
    omega
  exact clear_three e hp hq hr f g t s v

theorem linear (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w)
    (v : total a m d ∣ p*q*r*w) : 10*(m+d) < 1272*w := by
  by_cases f : r ∣ raw m d
  · by_cases g : q ∣ raw m d
    · by_cases h : p ∣ raw m d
      · have c1 := hp.coprime_iff_not_dvd.mpr
          (fun a ↦ pq ((Nat.prime_dvd_prime_iff_eq hp hq).mp a))
        have c2 := hp.coprime_iff_not_dvd.mpr
          (fun a ↦ pr ((Nat.prime_dvd_prime_iff_eq hp hr).mp a))
        have c3 := hq.coprime_iff_not_dvd.mpr
          (fun a ↦ qr ((Nat.prime_dvd_prime_iff_eq hq hr).mp a))
        have b := (Nat.coprime_mul_iff_left.mpr ⟨c2,c3⟩).mul_dvd_of_dvd_of_dvd
          (c1.mul_dvd_of_dvd_of_dvd h g) f
        have t := low_product e s (v.trans (mul_dvd_mul b (dvd_refl _)))
        omega
      exact off e hq hr hp qr h s (by rwa [show q*r*p=p*q*r by ring])
    exact off e hp hr hq pr g s (by rwa [mul_right_comm p r q])
  exact off e hp hq hr pq f s v

theorem weight (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w)
    (v : total a m d ∣ p*q*r*w) : 394 ≤ w := by
  have t := linear e hp hq hr pq pr qr s v
  have f := Filters.beyond e
  omega

theorem by_date {a b c W : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(W:ℤ)) (r0 : Q c-Q b=24*(W:ℤ))
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w) (v : W ∣ p*q*r*w) :
    10*(b-a) < 1272*w ∧ 394 ≤ w := by
  obtain ⟨d,m,rfl,rfl,h,rfl⟩ := recover ha ab bc l r0
  rw [Nat.add_sub_cancel_left]
  exact ⟨linear h hp hq hr pq pr qr s v,weight h hp hq hr pq pr qr s v⟩

end A366724.Fresh
#check @A366724.Fresh.by_date
#print axioms A366724.Fresh.by_date
