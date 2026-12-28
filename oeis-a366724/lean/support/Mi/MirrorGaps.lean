import MirrorWindow
namespace A366724.Mirror
open A366724.Fiber
variable {b c m t d : ℕ}

def shortPoly (x : ℤ) := x^4-58*x^2+768*x-2247
def shortTilt (x : ℤ) := 12*x^3-348*x+2304
def longPoly (x : ℤ) := (x+1)*(x^3-x^2-57*x-2247)
def longTilt (x : ℤ) := 12*x^3-348*x-768
def cross (m t : ℕ) := (m:ℤ)^2 ∣ shortPoly t-m*shortTilt t ∧
   (t:ℤ)^2 ∣ longPoly m-t*longTilt m

theorem first_gap (a : Cone b c) (u : m=near b c) (v : t=far b c) :
    16*Fiber.residual b c+(shortPoly t-m*shortTilt t) =
      (m:ℤ)^2*(-6*(t:ℤ)^2+12*t*m-(m:ℤ)^2+58) := by
  rw [u,v,(moves a).1]
  unfold shortPoly shortTilt Fiber.residual rhs far
  push_cast
  ring

theorem second_gap (a : Cone b c) (u : m=near b c) (v : t=far b c) :
    16*Fiber.residual b c+(longPoly m-t*longTilt m) =
      (t:ℤ)^2*(-6*(m:ℤ)^2+12*t*m-(t:ℤ)^2+58) := by
  rw [u,v,(moves a).1]
  unfold longPoly longTilt Fiber.residual rhs far
  push_cast
  ring

theorem gap_dvd (a : Cone b c) :
    cross (near b c) (far b c) ↔
      near b c^2 ∣ (16*Fiber.residual b c).natAbs ∧
      far b c^2 ∣ (16*Fiber.residual b c).natAbs := by
  have k : ∀ (j : ℕ) (x y z : ℤ), x+y=(j:ℤ)^2*z →
      ((j:ℤ)^2 ∣ y ↔ j^2 ∣ x.natAbs) := by
    intro j x y z e
    have t : (j:ℤ)^2 ∣ x+y := ⟨z,e⟩
    rw [← Int.ofNat_dvd,Nat.cast_pow,Int.dvd_natAbs]
    exact ⟨fun q ↦ (dvd_add_left q).mp t,fun q ↦ (dvd_add_right q).mp t⟩
  exact and_congr (k _ _ _ _ (first_gap a rfl rfl)) (k _ _ _ _ (second_gap a rfl rfl))

theorem no_three (h : cross m t) : ¬ (3 ∣ m ∧ 3 ∣ t) := by
  rintro ⟨u,v⟩
  have w : (9:ℤ) ∣ shortPoly t-m*shortTilt t := by
    have d : (3:ℤ) ∣ (m:ℤ) := Int.ofNat_dvd.mpr u
    exact (pow_dvd_pow_of_dvd d 2).trans h.1
  obtain ⟨i,hi⟩ := Int.ofNat_dvd.mpr u
  obtain ⟨j,hj⟩ := Int.ofNat_dvd.mpr v
  norm_num only [Nat.cast_ofNat] at hi hj
  have g : (9:ℤ) ∣ shortPoly t-m*shortTilt t+2247 := by
    unfold shortPoly shortTilt
    rw [hi,hj]
    exact ⟨9*j^4-58*j^2+256*j-i*(108*j^3-348*j+768),by ring⟩
  exact (by decide : ¬ (9:ℤ) ∣ 2247) ((dvd_add_right w).mp g)

end A366724.Mirror
#print axioms A366724.Mirror.gap_dvd
#print axioms A366724.Mirror.no_three
