import StoneCubic
import Mathlib.Algebra.Field.ZMod
namespace A366724.Stone

abbrev H (x y : ℤ) := x^2+x*y+y^2-29
abbrev V (x y : ℤ) := 576-29*(x+y)

theorem co {p : ℕ} (hp : p.Prime) {k : ℤ} (n : ¬ (p:ℤ) ∣ k) : IsCoprime (p:ℤ) k := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact hp.coprime_iff_not_dvd.mpr (by
    intro t
    exact n (Int.natAbs_dvd_natAbs.mp (by simpa using t)))

theorem drop {g x y p : ℤ} (r : g ∣ p*x) (s : g ∣ x*y) (z : IsCoprime p y) :
    g ∣ x := by
  obtain ⟨a,b,h⟩ := z
  have k := dvd_add (dvd_mul_of_dvd_right r a) (dvd_mul_of_dvd_right s b)
  rwa [show a*(p*x)+b*(x*y)=x by linear_combination x*h] at k

theorem p3check : ∀ x y : ZMod 3, x^2+x*y+y^2-29=0 → 576-29*(x+y) ≠ 0 := by
  decide +kernel

theorem p3 (x y : ℤ) : ¬ (3:ℤ) ∣ H x y ∨ ¬ (3:ℤ) ∣ V x y := by
  by_contra! bad
  apply p3check x y
  · have e := (ZMod.intCast_zmod_eq_zero_iff_dvd (H x y) 3).mpr (by simpa using bad.1)
    unfold H at e
    push_cast at e
    exact e
  have e := (ZMod.intCast_zmod_eq_zero_iff_dvd (V x y) 3).mpr (by simpa using bad.2)
  unfold V at e
  push_cast at e
  exact e

theorem pbig : Nat.Prime 224443 := by norm_num

theorem diff {x y : ℤ} (u : (224443:ℤ) ∣ H x y) (v : (224443:ℤ) ∣ V x y) :
    224443 ∣ y-x ∧ 224443 ∣ 3*x^2-29 := by
  have h : (224443:ℤ) ∣ 841*(y-x)^2 := by
    rw [show 841*(y-x)^2=3364*H x y + (3*(576+29*(x+y)))*V x y-4*224443 by unfold H V;ring]
    exact dvd_sub (dvd_add (dvd_mul_of_dvd_right u _) (dvd_mul_of_dvd_right v _)) (dvd_mul_left _ _)
  have j : (224443:ℤ) ∣ (y-x)^2 :=
    (co pbig (k:=841) (by decide)).dvd_of_dvd_mul_left h
  have a : (224443:ℤ) ∣ y-x := by
    have l := Int.natAbs_dvd_natAbs.mpr j
    rw [Int.natAbs_pow] at l
    exact Int.natAbs_dvd_natAbs.mp (pbig.dvd_of_dvd_pow l)
  refine ⟨a,?_⟩
  rw [show 3*x^2-29=H x y-(2*x+y)*(y-x) by unfold H;ring]
  exact dvd_sub u (dvd_mul_of_dvd_right a _)

theorem once {g x : ℤ} (u : g ∣ d x) (v : (224443:ℤ) ∣ 3*x^2-29) :
    ¬ (224443:ℤ)^2 ∣ g := by
  intro k
  have l : (224443:ℤ)^2 ∣ 897772 := by
    rw [repeated_formula x]
    exact dvd_add (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd v 2) _)
      (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (k.trans u) _) _)
  exact (by decide : ¬ (224443:ℤ)^2 ∣ 897772) l

end A366724.Stone
#print axioms A366724.Stone.diff
#print axioms A366724.Stone.once
