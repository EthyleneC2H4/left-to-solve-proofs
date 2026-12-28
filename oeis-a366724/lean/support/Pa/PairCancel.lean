import PairBound
namespace A366724.Pair
open Contact Secant

def fine (u v : ℕ) := (amount u v).gcd (24*v)
def D (u v : ℕ) := amount u v / fine u v
def C (u v : ℕ) := 24*v / fine u v

variable {a m d p q i j r s n u v : ℕ}

theorem fine_pos (t : 0 < v) : 0 < fine u v :=
  Nat.gcd_pos_of_pos_right _ (by positivity)

theorem reduced (t : 0 < v) : (D u v).Coprime (C u v) :=
  Nat.coprime_div_gcd_div_gcd (fine_pos t)

theorem core (e : Hit a m d) :
    D (U m d) (V m d) * (common m d ^ 2 * (jval a m d).natAbs) =
    C (U m d) (V m d) * total a m d := by
  let u := U m d
  let v := V m d
  apply Nat.eq_of_mul_eq_mul_left (fine_pos (u:=u) (Solution.vp e))
  have l : fine u v * D u v=amount u v := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have b : fine u v * C u v=24*v := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have w := Solution.split e
  rw [relate] at w
  change fine u v*(D u v*_) = fine u v*(C u v*_)
  rw [← mul_assoc,l,← mul_assoc (fine u v) (C u v),b,value]
  unfold v
  linarith only [w]

theorem D_dvd (e : Hit a m d) : D (U m d) (V m d) ∣ total a m d :=
  (reduced (Solution.vp e)).dvd_of_dvd_mul_left (by rw [← core e];exact dvd_mul_right _ _)

theorem gd (_e : Hit a m d) : common m d ∣ Secant.gap a m d :=
  (dvd_add (Nat.gcd_dvd_right d m) (Nat.gcd_dvd_left d m)).trans (firstDiv _ _ _)

structure Sources (a m d p q : ℕ) : Prop where
  hit : Hit a m d
  hp : p.Prime
  hq : q.Prime
  inside : p ∣ common m d
  outside : ¬ q ∣ common m d
  covered : ∃ i j : ℕ, total a m d ∣ p^i*q^j

namespace Sources
variable (e : Sources a m d p q)
include e

theorem shape : Size (U m d) (V m d) := by
  obtain ⟨i,j,f⟩ := e.covered
  exact bounded e.hit e.hp e.hq f

theorem left (h : n ∣ common m d^2 * (jval a m d).natAbs)
    (x : ¬ p ∣ n) (y : ¬ q ∣ n) : n ∣ C (U m d) (V m d) := by
  obtain ⟨i,j,f⟩ := e.covered
  have t := (h.trans (dvd_mul_left _ _)).trans (dvd_of_eq (core e.hit))
  rw [mul_comm] at t
  exact squeeze e.hp e.hq x y (t.trans (mul_dvd_mul f (dvd_refl _)))

theorem base : ∃ r k : ℕ, 0 < r ∧ r ∣ 24 ∧ r^2 ∣ C (U m d) (V m d) ∧
    ¬ p ∣ r ∧ ¬ q ∣ r ∧ 0 < k ∧ common m d = p^k*r := by
  obtain ⟨k,r,x,b⟩ := Nat.exists_eq_pow_mul_and_not_dvd e.hit.cp.ne' p e.hp.ne_one
  have w : r ∣ common m d := by rw [b];exact dvd_mul_left _ _
  have y : ¬ q ∣ r := fun f ↦ e.outside (f.trans w)
  have t := gd e.hit
  rw [relate,mul_comm] at t
  obtain ⟨i,j,z⟩ := e.covered
  have c : r ∣ 24 := squeeze e.hp e.hq x y
    ((w.trans t).trans (mul_dvd_mul z (dvd_refl _)))
  have l := e.left (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd w 2) _)
    (fun f ↦ x (e.hp.dvd_of_dvd_pow f)) (fun f ↦ y (e.hq.dvd_of_dvd_pow f))
  refine ⟨r,k,Nat.pos_of_dvd_of_pos c (by decide),c,l,x,y,?_,b⟩
  have f := e.inside
  by_contra! bad
  rw [show k=0 by omega,pow_zero,one_mul] at b
  exact x (by rwa [← b])

end Sources
end A366724.Pair
#print axioms A366724.Pair.core
#print axioms A366724.Pair.D_dvd
#print axioms A366724.Pair.Sources.base
