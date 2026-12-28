import AxisAll

namespace A366724.Mirror
open A366724.Fiber
open A366724.PellPoint (power)
variable {b c d j t : ℕ}

def near (b c : ℕ) := c-b
def far (b c : ℕ) := c+b+1
def M0 (b c : ℕ) : ℤ := 192*(b:ℤ)-96*c-145
def sq1 (b c : ℕ) := power (2*(b:ℤ)-c)^2 + M0 b c
def sq2 (b c : ℕ) := power (2*(b:ℤ)+c+1)^2 + M0 b c

def hits (b c : ℕ) : Prop :=
  ((near b c:ℤ)^2 ∣ sq1 b c) ∧ ((far b c:ℤ)^2 ∣ sq2 b c)

theorem moves (a : Cone b c) :
    (near b c:ℤ)=(c:ℤ)-b ∧ (b:ℤ) ≤ 6*(near b c:ℤ) ∧ 2*(b:ℤ) ≤ far b c := by
  have e := a.cl
  unfold lft denom at e
  norm_num at e
  unfold near far
  omega

theorem twin (a : Cone b c) :
    Fiber.residual b c + sq1 b c =
        2*(near b c:ℤ)^2*(6*(b:ℤ)^2+6*b-13+(near b c:ℤ)^2) ∧
    Fiber.residual b c + sq2 b c =
        2*(far b c:ℤ)^2*(6*(b:ℤ)^2+6*b-13+(far b c:ℤ)^2) := by
  rw [(moves a).1]
  unfold far Fiber.residual rhs sq1 sq2 power M0
  push_cast
  constructor <;> ring

theorem divides (a : Cone b c) :
    hits b c ↔ near b c ^ 2 ∣ (Fiber.residual b c).natAbs ∧
               far b c ^ 2 ∣ (Fiber.residual b c).natAbs := by
  have f : ∀ (u : ℕ) (x y z : ℤ), x+y=2*(u:ℤ)^2*z →
      ((u:ℤ)^2 ∣ y ↔ u^2 ∣ x.natAbs) := by
    intro u x y z e
    have t : (u:ℤ)^2 ∣ x+y := by rw [e];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _
    rw [← Int.ofNat_dvd,Nat.cast_pow,Int.dvd_natAbs]
    constructor
    · exact fun j ↦ (dvd_add_left j).mp t
    exact fun i ↦ (dvd_add_right i).mp t
  exact and_congr (f _ _ _ _ (twin a).1) (f _ _ _ _ (twin a).2)

theorem crossover (r : d ∣ j^2) (s : d ∣ t^2) : d ∣ j*t := by
  apply (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
  rw [mul_pow,sq d]
  exact mul_dvd_mul r s

end A366724.Mirror
#print axioms A366724.Mirror.twin
#print axioms A366724.Mirror.divides
