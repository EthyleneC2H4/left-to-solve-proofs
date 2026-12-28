import OrchidDiff

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

structure Sizes (f g : Poly) : Prop where
  fx : dx f ≤ 4
  fy : dy f = 0
  gx : dx g = 0
  gy : dy g ≤ 4

variable {p q f g : Poly}

theorem dx_sub (p q : Poly) : dx (p-q) ≤ max (dx p) (dx q) := by
  unfold dx
  rw [map_sub]
  exact natDegree_sub_le _ _

theorem dx_mul_le (p q : Poly) : dx (p*q) ≤ dx p+dx q := by
  unfold dx
  rw [map_mul]
  exact natDegree_mul_le

theorem dx_mul (a : p ≠ 0) (b : q ≠ 0) : dx (p*q)=dx p+dx q := by
  unfold dx
  rw [map_mul,natDegree_mul (by simpa using a) (by simpa using b)]

theorem dx_pow (p : Poly) (n : ℕ) : dx (p^n)=n*dx p := by
  unfold dx
  rw [map_pow,natDegree_pow]

theorem dy_pow (p : Poly) (n : ℕ) : dy (p^n)=n*dy p := natDegree_pow _ _

theorem dy_mul_le (p q : Poly) : dy (p*q) ≤ dy p+dy q := natDegree_mul_le

theorem dx_cross (s : Sizes f g) (h : 0 < dx p) :
    dx (cross p f g) ≤ 2*dx p+2 := by
  apply (dx_sub _ _).trans
  apply max_le
  · apply (dx_mul_le _ _).trans
    rw [dx_pow]
    have := s.fx
    have := dx_px p
    omega
  apply (dx_mul_le _ _).trans
  rw [dx_pow,s.gx]
  have := dx_py p
  omega

theorem dy_cross (s : Sizes f g) (h : 0 < dy p) :
    dy (cross p f g) ≤ 2*dy p+2 := by
  apply (natDegree_sub_le _ _).trans
  apply max_le
  · apply (dy_mul_le _ _).trans
    rw [dy_pow,s.fy]
    have := dy_px p
    omega
  apply (dy_mul_le _ _).trans
  rw [dy_pow]
  have := s.gy
  have := dy_py p
  omega

theorem cross_elim (s : Sizes f g) (x : 0 < dx p) (y : 0 < dy p)
    (h : Irreducible p) (w : ¬p ∣ cross p f g) :
    ∃ t : Polynomial ℚ, t ≠ 0 ∧ t.natDegree ≤ 4*dx p*dy p+2*dx p+2*dy p ∧
      ∃ a b : Poly, C t=p*a+cross p f g*b := by
  obtain ⟨t,n,b,d⟩ := remove_y h y w
  refine ⟨t,n,b.trans ?_,d⟩
  have u := Nat.mul_le_mul_left (dy p) (dx_cross s x)
  have v := Nat.mul_le_mul_right (dx p) (dy_cross s y)
  linarith only [u,v]

end
end A366724.Orchid
#print axioms A366724.Orchid.cross_elim
