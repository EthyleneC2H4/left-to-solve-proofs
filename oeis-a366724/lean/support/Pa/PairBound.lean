import SecantCriterion

namespace A366724.Pair
open Contact Secant
variable {a m d x y z p q i j : ℕ}

theorem not_both (hp : p.Prime) (c : x.Coprime y) (t : p ∣ x) : ¬p ∣ y := by
  intro f
  exact hp.ne_one ((c.of_dvd_left t).eq_one_of_dvd f)

theorem spare (hp : p.Prime) (hq : q.Prime)
    (xy : x.Coprime y) (xz : x.Coprime z) (yz : y.Coprime z)
    (h : x*y*z ∣ p^i*q^j*48) : x ∣ 48 ∨ y ∣ 48 ∨ z ∣ 48 := by
  have l := (dvd_mul_right x y).trans ((dvd_mul_right _ z).trans h)
  have r := (dvd_mul_left y x).trans ((dvd_mul_right _ z).trans h)
  have s := (dvd_mul_left z _).trans h
  by_cases a : p ∣ x
  · by_cases b : q ∣ y
    · exact .inr (.inr (squeeze hp hq (not_both hp xz a) (not_both hq yz b) s))
    exact .inr (.inl (squeeze hp hq (not_both hp xy a) b r))
  by_cases b : q ∣ x
  · by_cases c : p ∣ y
    · exact .inr (.inr (squeeze hp hq (not_both hp yz c) (not_both hq xz b) s))
    exact .inr (.inl (squeeze hp hq c (not_both hq xy b) r))
  exact .inl (squeeze hp hq a b l)

theorem packs (e : Hit a m d) (z : total a m d ∣ p^i*q^j) :
    pack m d ∣ p^i*q^j*48 := by
  have f := (dvd_mul_left (pack m d) _).trans
    ((dvd_mul_right _ (jval a m d).natAbs).trans (dvd_of_eq (Solution.split e).symm))
  rw [relate] at f
  have g : pack m d ∣ (pack m d).gcd (V m d)*(24*total a m d) :=
    dvd_gcd_mul_of_dvd_mul f
  exact g.trans ((mul_dvd_mul (Solution.packed_coprime e) (mul_dvd_mul (dvd_refl 24) z)).trans
    (dvd_of_eq (by ring)))

def amount (u v : ℕ) := u*(v+u)*(v+2*u)

theorem value (m d : ℕ) : amount (U m d) (V m d) = pack m d := by
  rw [pack,factor,factor,one_mul,amount]

structure Size (u v : ℕ) : Prop where
  pos : 0 < u
  vp : 0 < v
  low : u ≤ 48
  comp : 10*v < 43*u
  cop : v.Coprime u

theorem bounded (e : Hit a m d) (hp : p.Prime) (hq : q.Prime)
    (z : total a m d ∣ p^i*q^j) : Size (U m d) (V m d) := by
  have t := e.ff (i:=1) (j:=2) (by decide)
  have y := Nat.coprime_iff_gcd_eq_one.mpr (Nat.eq_one_of_dvd_one t)
  have k := spare hp hq (e.uf 1) (e.uf 2) y (packs e z)
  refine ⟨e.up,Solution.vp e,?_,?_,e.primitive⟩
  · unfold factor at k
    rcases k with r|r|r <;> have := Nat.le_of_dvd (by decide : 0 < 48) r <;> omega
  apply Nat.lt_of_mul_lt_mul_left
  exact (show common m d*(10*V m d) < common m d*(43*U m d) by
    rw [mul_left_comm,mul_left_comm (common m d) 43,(decomp m d).1,(decomp m d).2.1]
    exact e.right)

end A366724.Pair
#print axioms A366724.Pair.packs
#print axioms A366724.Pair.bounded
