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

namespace A366724.Joint

def quartic {R : Type} [CommRing R] (t : R) := t^4-58*t^2+768*t-2247
def slope {R : Type} [CommRing R] (t : R) := t^3-29*t+192
def chord {R : Type} [CommRing R] (t m : R) := slope t+t*m^2
def pair (t m : ℤ) := quartic (t+m)=2*quartic (t-m)

variable {t m : ℤ}

theorem factor (h : pair t m) : quartic (t-m)=8*m*chord t m := by
  unfold pair quartic at h
  unfold quartic chord slope
  linear_combination -h

theorem reflected (h : pair t m) :
    quartic (t-3*m)=8*m^2*(6*(t-m)^2+4*m^2-58) := by
  unfold pair quartic at h
  unfold quartic
  linear_combination -h

theorem center (h : pair t m) :
    quartic t=12*m*chord t m-m^2*(6*t^2+m^2-58) := by
  unfold pair quartic at h
  unfold quartic chord slope
  linear_combination -h

theorem bezout (t : ℤ) :
    817587312=(-72*t^5-193*t^4+3480*t^3-23366*t^2-148224*t+473072)*quartic t+
      (72*t^3+193*t^2-3480*t+51014)*slope t^2 := by
  unfold quartic slope
  ring

theorem forced (h : pair t m) {g : ℤ} (u : g ∣ m) (v : g ∣ chord t m) :
    g^2 ∣ 817587312 := by
  have s : g ∣ slope t :=
    (dvd_add_left (dvd_mul_of_dvd_right (u.pow (by decide : (2:ℕ) ≠ 0)) t)).mp v
  have y : g^2 ∣ quartic t := by
    rw [center h,mul_assoc 12]
    exact dvd_sub (dvd_mul_of_dvd_right (by rw [sq];exact mul_dvd_mul u v) _)
      (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd u _) _)
  rw [bezout t]
  exact dvd_add (dvd_mul_of_dvd_right y _) (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd s 2) _)

theorem radical : Squarefree (3*1789*9521:ℕ) := by
  rw [Nat.squarefree_mul_iff,Nat.squarefree_mul_iff]
  refine ⟨by decide,⟨by decide,?_,?_⟩,?_⟩ <;> apply Prime.squarefree <;> rw [← Nat.prime_iff] <;> norm_num

theorem small {d : ℕ} (h : d^2 ∣ 817587312) : d ∣ 4 := by
  have z : d*d ∣ (3*1789*9521)*16 := by rw [← sq];exact h
  have g := radical.dvd_of_squarefree_of_mul_dvd_mul_right z
  have k : ∀ j : Fin 17, j.val^2 ∣ 817587312 → j.val ∣ 4 := by decide +kernel
  exact k ⟨d,by have := Nat.le_of_dvd (by decide) g;omega⟩ h

theorem joint (h : pair t m) : Int.gcd m (chord t m) ∣ 4 := by
  apply small
  have z := forced h (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  exact_mod_cast z

end A366724.Joint
#print axioms A366724.Joint.joint
