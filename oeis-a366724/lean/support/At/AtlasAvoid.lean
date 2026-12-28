import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.FinCases
namespace A366724.Atlas
variable {x y p q r i j k w : ℕ}

theorem prize (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (d : x ∣ p^i*q^j*r^k*w) (l : 0 < w) (u : 0 < x)
    (z : x.gcd y*w < x) :
    ∃ s n : ℕ, (s=p ∨ s=q ∨ s=r) ∧ s^n ∣ x ∧ ¬s^n ∣ y := by
  have no : ¬x ∣ x.gcd y*w := fun v ↦ z.not_ge
    (Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_left _ u) l) v)
  rw [Nat.dvd_iff_prime_pow_dvd_dvd] at no
  push Not at no
  obtain ⟨s,n,t,a,b⟩ := no
  have f : ¬s^n ∣ w := fun c ↦ b (dvd_mul_of_dvd_right c _)
  refine ⟨s,n,?_,a,fun h ↦ b (dvd_mul_of_dvd_left (Nat.dvd_gcd a h) _)⟩
  by_contra! v
  have c : s.Coprime (p^i*q^j*r^k) :=
    ((t.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq t hp).mp v.1)).pow_right i).mul_right
      ((t.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq t hq).mp v.2.1)).pow_right j)
      |>.mul_right ((t.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq t hr).mp v.2.2)).pow_right k)
  exact f ((c.pow_left n).dvd_of_dvd_mul_left (a.trans d))

theorem avoid (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (l : 0 < w)
    (f t : Fin 4 → ℕ) (u : ∀ x, 0 < f x) (m : ∀ x y, x ≠ y → f x ∣ t y)
    (d : ∀ x, f x ∣ p^i*q^j*r^k*w) : ∃ x, f x ≤ (f x).gcd (t x)*w := by
  by_contra! z
  choose s n h using fun x ↦ prize hp hq hr (d x) l (u x) (z x)
  let a (x : Fin 3) := if x=0 then p else if x=1 then q else r
  have b (x : Fin 4) : ∃ t : Fin 3, s x=a t := by
    rcases (h x).1 with v|v|v
    · exact ⟨0,v⟩
    · exact ⟨1,v⟩
    exact ⟨2,v⟩
  choose g e using b
  obtain ⟨x,y,o,v⟩ := Fintype.exists_ne_map_eq_of_card_lt g (by simp)
  have eq : s x=s y := by rw [e,e,v]
  rcases le_total (n x) (n y) with c|c
  · apply (h x).2.2
    rw [eq]
    exact (pow_dvd_pow _ c).trans ((h y).2.1.trans (m y x o.symm))
  apply (h y).2.2
  rw [← eq]
  exact (pow_dvd_pow _ c).trans ((h x).2.1.trans (m x y o))

end A366724.Atlas
#print axioms A366724.Atlas.avoid
