import PairCoprime
import PairAll

namespace A366724.Pair
open Contact Secant
variable {a m d p q i j r : ℕ}

theorem Sources.ray (e : Sources a m d p q) : Ray m d :=
  ⟨(jumps e.short_ratio).2⟩

theorem Sources.coeff (e : Sources a m d p q) : C (U m d) (V m d)=4 := by
  obtain ⟨u,v⟩ := e.short_ratio
  rcases v with k|k <;> rw [u,k] <;> decide

theorem Sources.scale (e : Sources a m d p q) :
    ∃ r k : ℕ, (r=1 ∨ r=2) ∧ 0 < k ∧ m=p^k*r := by
  obtain ⟨r,k,rp,_,u,_,_,kp,t⟩ := e.base
  rw [e.coeff] at u
  rw [e.ray.cm] at t
  have y := Nat.le_of_dvd (by decide : 0 < 4) u
  have b : r ≤ 2 := by nlinarith only [y]
  exact ⟨r,k,by omega,kp,t⟩

theorem Sources.odd (e : Sources a m d p q) : p ≠ 2 := by
  intro f
  obtain ⟨r,k,u,kp,t⟩ := e.scale
  have b : 2 ≤ k := by
    by_contra! l
    rw [show k=1 by omega,pow_one,f] at t
    have x := e.ray.prop
    have y := Filters.beyond e.hit
    omega
  rw [f] at t
  exact e.ray.no_four e.hit (by
    rw [t];exact dvd_mul_of_dvd_left (pow_dvd_pow 2 b) _)

theorem Sources.clean (e : Sources a m d p q) : ¬ p ∣ (jval a m d).natAbs :=
  e.ray.avoid e.hit e.hp (by rw [← e.ray.cm];exact e.inside)

theorem Sources.decompose (e : Sources a m d p q) (t : m=p^i*r)
    (u : r=1 ∨ r=2) :
    ∃ j : ℕ, total a m d=p^(2*i)*q^j ∧
      r^2*(jval a m d).natAbs=4*q^j ∧ a+(m+d)<q^j := by
  have pp := e.hp
  have pr : ¬ p ∣ r := by
    rcases u with f|f
    · rw [f];exact pp.not_dvd_one
    rw [f]
    exact fun z ↦ e.odd ((Nat.prime_dvd_prime_iff_eq pp Nat.prime_two).mp z)
  have p4 : ¬ p ∣ 4 := fun z ↦ e.odd ((Nat.prime_dvd_prime_iff_eq pp Nat.prime_two).mp
    (pp.dvd_of_dvd_pow (n:=2) z))
  have l := e.ray.square e.hit
  rw [show m^2=p^(2*i)*r^2 by rw [t,mul_pow,← pow_mul,mul_comm i 2],mul_assoc] at l
  have v : p^(2*i) ∣ total a m d :=
    ((pp.coprime_iff_not_dvd.mpr p4).pow_left _).dvd_of_dvd_mul_left
      (by rw [l];exact dvd_mul_right _ _)
  obtain ⟨n,y⟩ := v
  rw [y,mul_left_comm] at l
  have pn := pow_pos pp.pos (2*i)
  have c := Nat.eq_of_mul_eq_mul_left pn l
  have x : ¬p ∣ n := by
    intro f
    exact pp.not_dvd_mul (fun h ↦ pr (pp.dvd_of_dvd_pow h)) e.clean
      (by rw [← c];exact dvd_mul_of_dvd_right f _)
  obtain ⟨k,h,z⟩ := e.covered
  have j := (pp.coprime_iff_not_dvd.mpr x).symm.pow_right k
  obtain ⟨s,_,b⟩ := (Nat.dvd_prime_pow e.hq).mp
    (j.dvd_of_dvd_mul_left ((dvd_mul_left n _).trans ((dvd_of_eq y.symm).trans z)))
  rw [b] at c y
  refine ⟨s,y,c.symm,?_⟩
  have r1 := Solution.big e.hit
  have r2 : 3*(a+(m+d))^2 < (jval a m d).natAbs := by
    apply Int.ofNat_lt.mp
    rw [Int.natCast_natAbs,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow,Nat.cast_add,Nat.cast_add]
    exact r1.trans_le (le_abs_self _)
  have w := Nat.le_mul_of_pos_left (jval a m d).natAbs
    (pow_pos (show 0 < r by omega) 2)
  rw [← c] at w
  have z1 := Filters.beyond e.hit
  nlinarith only [r2,w,z1,Nat.zero_le a]

end A366724.Pair
#print axioms A366724.Pair.Sources.odd
#print axioms A366724.Pair.Sources.clean
#print axioms A366724.Pair.Sources.decompose
