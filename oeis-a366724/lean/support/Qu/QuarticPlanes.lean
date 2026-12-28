import QuarticAxes
namespace A366724.Planes
variable {a b c x y z : ℝ}

theorem cubed (p : a^2=b^2) (q : a*x=b*y) (k : b ≠ 0) : a*x^3=b*y^3 := by
  apply mul_left_cancel₀ (pow_ne_zero 2 k)
  calc
    b^2*(a*x^3) = (a*x)^3 := by rw [← p];ring
    _ = b^2*(b*y^3) := by rw [q];ring

theorem only_line (h : containsLine a b c x y z) (d : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    a=b ∧ c=b ∧ x=y ∧ z=y := by
  have k := direction h d
  obtain ⟨l,r,p,q⟩ := slopes h k
  have t : a+c=2*b := by
    linarith only [(line_coeffs h).2.2.2,cubed l p k,cubed r q k,p,q]
  have w : (a-c)^2=0 := by
    linarith only [congrArg (fun m : ℝ ↦ m^2) t,l,r]
  have u := eq_zero_of_pow_eq_zero w
  have f : a=b := by linarith only [u,t]
  have g : c=b := by linarith only [u,t]
  rw [f] at p
  rw [g] at q
  exact ⟨f,g,mul_left_cancel₀ k p,mul_left_cancel₀ k q⟩

def value24 (k : ℕ) := ((k:ℤ)-1)*((k:ℤ)^3+3*(k:ℤ)^2-10*k+72)
def odd (k : ℕ) : ℤ := 2*(k:ℤ)+1

theorem transform (k : ℕ) : quartic 1 (odd k)=16*value24 k+1863 := by
  unfold quartic value24 odd
  ring

theorem equation {i j k : ℕ} (e : value24 i+value24 k=2*value24 j) :
    quartic 1 (odd i)+quartic 1 (odd k)=2*quartic 1 (odd j) := by
  rw [transform,transform,transform]
  linarith only [e]

theorem unequal {i j k : ℕ} (f : 1 ≤ i) (u : i < j)
    (e : value24 i+value24 k=2*value24 j) : odd i+odd k ≠ 2*odd j := by
  intro w
  have t := equation e
  rw [show odd k=2*odd j-odd i by omega] at t
  have h : 2*(odd i-odd j)^2*((odd i-odd j)^2+6*(odd j)^2-58)=0 := by
    unfold quartic at t
    linarith only [t]
  have z : 5 ≤ odd j := by unfold odd;omega
  have l : 0 < (odd i-odd j)^2 := sq_pos_of_ne_zero (by unfold odd;omega)
  have g : 0 < (odd i-odd j)^2+6*(odd j)^2-58 := by nlinarith only [l,z]
  exact (by positivity : 0 < 2*(odd i-odd j)^2*((odd i-odd j)^2+6*(odd j)^2-58)).ne' h

theorem no_split {i j k : ℕ} (f : 1 ≤ i) (u : i < j)
    (e : value24 i+value24 k=2*value24 j)
    {A B C D : ℚ} (inside : A*odd i+B*odd j+C*odd k=D) : ¬Section A B C D :=
  avoidance (by exact_mod_cast unequal f u e) inside

end A366724.Planes
#check @A366724.Planes.no_split
#print axioms A366724.Planes.only_line
#print axioms A366724.Planes.no_split
