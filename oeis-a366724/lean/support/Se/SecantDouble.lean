import SecantSlope
namespace A366724.Secant
open A366724.Contact
variable {a m d p q i j w : ℕ}

theorem squeeze {f : ℕ} (hp : p.Prime) (hq : q.Prime)
    (r : ¬p ∣ f) (s : ¬q ∣ f) (h : f ∣ p^i*q^j*w) : f ∣ w := by
  have u := (hp.coprime_iff_not_dvd.mpr r).pow_left i
  have v := (hq.coprime_iff_not_dvd.mpr s).pow_left j
  exact (Nat.coprime_mul_iff_left.mpr ⟨u,v⟩).symm.dvd_of_dvd_mul_left h

namespace Solution
variable (e : Hit a m d)
include e

theorem missed (hp : p.Prime) (hq : q.Prime)
    (s : ¬p ∣ common m d) (t : ¬q ∣ common m d) (wp : 0 < w)
    (h : gap a m d ∣ p^i*q^j*w) : m+d < 6*w := by
  have y {r : ℕ} (u : ¬r ∣ common m d) (b : r ∣ m) :
      ¬r ∣ m+d ∧ ¬r ∣ m+d+m := by
    have f (a : r ∣ m+d) := u (Nat.dvd_gcd ((Nat.dvd_add_iff_right b).mpr a) b)
    exact ⟨f,fun j ↦ f ((Nat.dvd_add_iff_left b).mpr j)⟩
  have z {r : ℕ} (u : ¬r ∣ common m d) (l : r ∣ m+d) : ¬r ∣ m+d+m := by
    intro a
    exact (y u ((Nat.dvd_add_iff_right l).mpr a)).1 l
  have one (a : ¬p ∣ m+d) (b : ¬q ∣ m+d) : m+d < 6*w := by
    have k := Nat.le_of_dvd wp (squeeze hp hq a b ((firstDiv _ _ _).trans h))
    omega
  have two (a : ¬p ∣ m+d+m) (b : ¬q ∣ m+d+m) : m+d < 6*w := by
    have k := (pairDiv e).trans (mul_dvd_mul (dvd_refl 2) h)
    rw [mul_left_comm 2] at k
    have j := Nat.le_of_dvd (by omega : 0 < 2*w) (squeeze hp hq a b k)
    omega
  by_cases i : p ∣ m
  · by_cases j : q ∣ m+d
    · exact two (y s i).2 (z t j)
    exact one (y s i).1 j
  by_cases j : q ∣ m
  · by_cases b : p ∣ m+d
    · exact two (z s b) (y t j).2
    exact one b (y t j).1
  have k := Nat.le_of_dvd wp (squeeze hp hq i j ((secondDiv e).trans h))
  have l := e.right
  omega

theorem shared_once (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (s : p ∣ common m d) (wp : 0 < w) (z : gap a m d ∣ p*q^i*w) :
    m+d < (2*w)^2 := by
  have g : gap a m d ∣ q^i*(p*w) := by rwa [← mul_assoc, mul_comm (q^i) p]
  have r := gap_bound e hq (Nat.mul_pos hp.pos wp) g
  have f := force e hp hq ne s z
  have l := (decomp m d).2.1
  have e0 := Nat.le_of_dvd e.cp s
  have h : V m d < 2*w := by
    apply Nat.lt_of_mul_lt_mul_left
    have t := Nat.mul_le_mul_right (V m d) e0
    exact (show p*V m d < p*(2*w) by linarith only [t,r,l,Nat.zero_le m])
  have p0 : p ≤ 2*w := by
    rcases hp.dvd_mul.mp f with a|a
    · have x : 0 < V m d := by
        have := e.positive
        exact Nat.pos_of_ne_zero (by intro b;rw [b,mul_zero] at l;omega)
      exact (Nat.le_of_dvd x a).trans h.le
    have t := Nat.le_of_dvd wp a
    omega
  linarith only [r,Nat.mul_le_mul_right (2*w) p0]

end Solution
end A366724.Secant
#print axioms A366724.Secant.Solution.shared_once
#print axioms A366724.Secant.Solution.missed
