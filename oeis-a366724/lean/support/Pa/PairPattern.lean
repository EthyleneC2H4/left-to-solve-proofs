import PairParity

namespace A366724.Pair
open Secant Contact

structure Distribution (a m d p q : ℕ) : Prop where
  distinct : p ≠ q
  odd : p ≠ 2
  ratio : d=m ∨ d=2*m
  kind : ∃ r k j : ℕ, (r=1 ∨ r=2) ∧ 0 < k ∧ 0 < j ∧ m=p^k*r ∧
    total a m d=p^(2*k)*q^j ∧ r^2*(jval a m d).natAbs=4*q^j ∧ a+(m+d)<q^j ∧
    (d=2*m → r=2) ∧ (r=2 → q%4=3 ∧ j%2=1)

variable {a m d p q i j : ℕ}

theorem Sources.distribution (e : Sources a m d p q) : Distribution a m d p q := by
  have ne : p ≠ q := fun h ↦ e.outside (h ▸ e.inside)
  refine ⟨ne,e.odd,e.ray.prop,?_⟩
  obtain ⟨r,k,l,kp,b⟩ := e.scale
  obtain ⟨s,g,c,f⟩ := e.decompose b l
  have short := e.short_ratio
  have y := (view e.hit).parity short
  rw [e.ray.cm] at y
  have t := Filters.beyond e.hit
  have sp : 0 < s := Nat.pos_of_ne_zero (by intro h;rw [h,pow_zero] at f;omega)
  refine ⟨r,k,s,l,kp,sp,b,g,c,f,?_,?_⟩
  · intro dm
    have w : V m d=2 := by
      have z := (decomp m d).2.1
      rw [e.ray.cm] at z
      exact Nat.eq_of_mul_eq_mul_left e.hit.hl (z.trans (dm.trans (mul_comm _ _)))
    have u := y.1 w
    rcases l with l|l
    · rw [l,mul_one] at b
      have j := e.hp
      have x : 2 ∣ p^k := by rw [← b];omega
      exact (e.odd ((Nat.prime_dvd_prime_iff_eq Nat.prime_two j).mp
        (Nat.prime_two.dvd_of_dvd_pow x) |>.symm)).elim
    exact l
  intro r2
  rw [r2] at b c
  have u := y.2 (by omega)
  have h : (jval a m d).natAbs=q^s := Nat.eq_of_mul_eq_mul_left (by decide : 0 < 4) c
  apply odd_power
  rwa [← h]

theorem detailed (e : Hit a m d) (hp : p.Prime) (hq : q.Prime)
    (w : total a m d ∣ p^i*q^j) : Distribution a m d p q ∨ Distribution a m d q p :=
  (orient e hp hq w).imp Sources.distribution Sources.distribution

end A366724.Pair
#check @A366724.Pair.detailed
#print axioms A366724.Pair.Sources.distribution
#print axioms A366724.Pair.detailed
