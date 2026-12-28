import OrchidResultant

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

def px (p : Poly) : Poly := swap (derivative (swap p))
def py (p : Poly) : Poly := derivative p

theorem px_add (p q : Poly) : px (p+q)=px p+px q := by simp [px]
theorem py_add (p q : Poly) : py (p+q)=py p+py q := by simp [py]
theorem px_sub (p q : Poly) : px (p-q)=px p-px q := by simp [px]
theorem py_sub (p q : Poly) : py (p-q)=py p-py q := by simp [py]
theorem px_mul (p q : Poly) : px (p*q)=px p*q+p*px q := by simp [px,derivative_mul,swap_swap_apply]
theorem py_mul (p q : Poly) : py (p*q)=py p*q+p*py q := by simp [py,derivative_mul]
theorem px_sq (p : Poly) : px (p^2)=2*p*px p := by rw [sq,px_mul];ring
theorem py_sq (p : Poly) : py (p^2)=2*p*py p := by rw [sq,py_mul];ring
theorem px_C (f : Polynomial ℚ) : px (C f)=C (derivative f) := by
  simp only [px,swap_C,derivative_map,swap_map_C]
theorem py_C (f : Polynomial ℚ) : py (C f)=0 := by simp [py]
theorem px_map (f : Polynomial ℚ) : px (f.map C)=0 := by rw [px,swap_map_C,derivative_C,map_zero]
theorem py_map (f : Polynomial ℚ) : py (f.map C)=(derivative f).map C := by
  rw [py,derivative_map]

theorem coeff_px (p : Poly) (n : ℕ) : (px p).coeff n=derivative (p.coeff n) := by
  ext j
  rw [px,swap_coeff,coeff_derivative,coeff_derivative,← C_eq_natCast,
    ← map_one (C : ℚ →+* Polynomial ℚ),← map_add,coeff_mul_C,swap_coeff]

theorem dy_px (p : Poly) : dy (px p) ≤ dy p := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro n h
  rw [coeff_px,coeff_eq_zero_of_natDegree_lt h,map_zero]

theorem dx_py (p : Poly) : dx (py p) ≤ dx p := by
  simpa only [dx,dy,px,py,swap_swap_apply] using dy_px (swap p)

theorem dy_py (p : Poly) : dy (py p) ≤ dy p-1 := natDegree_derivative_le _

theorem dx_px (p : Poly) : dx (px p) ≤ dx p-1 := by
  unfold dx px
  rw [swap_swap_apply]
  exact natDegree_derivative_le _

theorem miss_py {p : Poly} (q : 0 < dy p) : ¬ p ∣ py p := by
  intro u
  exact (natDegree_derivative_lt q.ne').not_ge
    (natDegree_le_of_dvd u (derivative_ne_zero.mpr q.ne'))

theorem miss_px {p : Poly} (q : 0 < dx p) : ¬ p ∣ px p := by
  intro u
  have l := map_dvd swap u
  rw [px,swap_swap_apply] at l
  exact miss_py (p:=swap p) q l

def cross (p f g : Poly) := f * px p^2 - g * py p^2
def along (p q : Poly) := py p * px q - px p * py q

theorem moves {p q : Poly} (d : p ∣ q) : p ∣ along p q := by
  obtain ⟨r,rfl⟩ := d
  refine ⟨along p r,?_⟩
  unfold along
  rw [px_mul,py_mul]
  ring

end
end A366724.Orchid
#print axioms A366724.Orchid.coeff_px
#print axioms A366724.Orchid.miss_px
#print axioms A366724.Orchid.moves
