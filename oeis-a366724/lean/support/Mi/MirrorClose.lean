import MirrorProduct
namespace A366724.Mirror
open A366724.Fiber
variable {b c : ℕ}

theorem coarse (a : Cone b c) : 10^8*(Fiber.residual b c).natAbs < b^4 := by
  have f := a.cl
  have g := a.cr
  have u := a.bh
  unfold M at u
  unfold lft denom at f
  unfold rgt denom at g
  obtain ⟨bp,cp,z⟩ := a.limits
  have r := pow_le_pow_left₀ (by positivity) f 4
  have s := pow_le_pow_left₀ (by positivity) g 4
  have v := pow_le_pow_left₀ cp z 2
  have w := pow_le_pow_left₀ cp z 3
  have l := mul_le_mul_of_nonneg_right u (show 0 ≤ (b:ℤ)^3 by positivity)
  have i := pow_le_pow_right₀ bp (by decide : 1 ≤ (3:ℕ))
  have j := pow_le_pow_right₀ bp (by decide : 2 ≤ (3:ℕ))
  have k := pow_le_pow_right₀ bp (by decide : 0 ≤ (3:ℕ))
  apply Int.ofNat_lt.mp
  rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Int.natCast_natAbs,Nat.cast_pow,
    ← abs_of_nonneg (show (0:ℤ) ≤ 10^8 by decide),← abs_mul,abs_lt]
  unfold Fiber.residual rhs
  constructor <;>
    linarith only [f,g,r,s,v,w,l,i,j,k,bp,cp,z,sq_nonneg (c:ℤ),pow_nonneg cp 3]

theorem scale (a : Cone b c) :
    b^4 ≤ 9*(near b c^2*far b c^2) := by
  obtain ⟨_,u,v⟩ := moves a
  have f : b ≤ 6*near b c := by exact_mod_cast u
  have g : 2*b ≤ far b c := by exact_mod_cast v
  have t : b^2 ≤ 3*(near b c*far b c) := by
    have r := Nat.mul_le_mul f g
    rw [sq]
    nlinarith only [r]
  have j := Nat.pow_le_pow_left t 2
  rw [← pow_mul,mul_pow,mul_pow] at j
  exact j

theorem exact_hit (a : Cone b c) :
    hits b c ↔ 24+Fiber.poly c=2*Fiber.poly b := by
  have t : Fiber.residual b c=0 ↔ 24+Fiber.poly c=2*Fiber.poly b := by
    unfold Fiber.residual rhs Fiber.poly
    constructor <;> intro h <;> linear_combination h
  rw [← t]
  constructor
  · intro z
    by_contra nz
    have u := Nat.le_of_dvd
      (Nat.mul_pos (by decide : 0<2247^2) (Int.natAbs_pos.mpr nz)) (lower a z)
    have l := Nat.mul_le_mul_left 9 u
    rw [← mul_assoc 9 (2247^2)] at l
    exact (coarse a).not_ge ((scale a).trans (l.trans
      (Nat.mul_le_mul_right _ (by decide : 9*2247^2 ≤ 10^8))))
  intro h
  rw [divides a,h]
  exact ⟨dvd_zero _,dvd_zero _⟩

end A366724.Mirror
#print axioms A366724.Mirror.coarse
#print axioms A366724.Mirror.exact_hit
