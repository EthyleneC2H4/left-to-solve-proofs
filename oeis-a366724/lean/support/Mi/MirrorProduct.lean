import TwinMirror
namespace A366724.Mirror
open A366724.Fiber
variable {b c j t n d : ℕ}

theorem tail_id (a : Cone b c) :
    ∃ u v : ℤ, 2247 = 16*Fiber.residual b c + ((near b c:ℤ)*u+(far b c:ℤ)*v) := by
  let x : ℤ := near b c
  let y : ℤ := far b c
  refine ⟨x^3-58*x-2304,y^3-12*y^2*x+6*y*x^2-12*x^3-58*y+348*x+768,?_⟩
  unfold x y
  rw [(moves a).1]
  unfold far Fiber.residual rhs
  push_cast
  ring

theorem paired_squares (u v : ℤ) (r : d ∣ j^2) (s : d ∣ t^2) :
    (d:ℤ) ∣ ((j:ℤ)*u+(t:ℤ)*v)^2 := by
  have e := Int.ofNat_dvd.mpr r
  have f := Int.ofNat_dvd.mpr s
  have g := Int.ofNat_dvd.mpr (crossover r s)
  rw [Nat.cast_pow] at e f
  rw [Nat.cast_mul] at g
  rw [show ((j:ℤ)*u+(t:ℤ)*v)^2 =
    (j:ℤ)^2*u^2+(j:ℤ)*t*(2*u*v)+(t:ℤ)^2*v^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left g _))
    (dvd_mul_of_dvd_left f _)

theorem meet (a : Cone b c) (z : hits b c) :
    (near b c^2).gcd (far b c^2) ∣ 2247^2 := by
  let d := (near b c^2).gcd (far b c^2)
  have l : d ∣ near b c ^ 2 := Nat.gcd_dvd_left _ _
  have r : d ∣ far b c ^ 2 := Nat.gcd_dvd_right _ _
  have v : (d:ℤ) ∣ Fiber.residual b c :=
    Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr (l.trans ((divides a).mp z).1))
  obtain ⟨u,t,eq⟩ := tail_id a
  have p := paired_squares u t l r
  apply Int.ofNat_dvd.mp
  rw [Nat.cast_pow,Nat.cast_ofNat,eq,add_sq]
  exact dvd_add (dvd_add ((dvd_mul_of_dvd_right v (16:ℤ)).pow (by decide : 2 ≠ 0))
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (dvd_mul_of_dvd_right v _) _) _)) p

theorem lower (a : Cone b c) (z : hits b c) :
    near b c^2 * far b c^2 ∣ 2247^2 * (Fiber.residual b c).natAbs := by
  obtain ⟨q,r⟩ := (divides a).mp z
  rw [← Nat.gcd_mul_lcm]
  exact mul_dvd_mul (meet a z) (Nat.lcm_dvd q r)

end A366724.Mirror
#print axioms A366724.Mirror.meet
#print axioms A366724.Mirror.lower
