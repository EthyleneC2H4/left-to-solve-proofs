import R2Now
/-! Consecutive samples in four equally spaced rows. -/
namespace A366724.RowTest
open Local
def T (k j : ℤ) := j*(j-1)*(3*k+4-2*j)

theorem formula {k j : ℕ} (a : j ≤ k+1) :
    6*(Local.span k j : ℤ) = T k j := by
  rw [span_agree]
  exact Cross.span_closed k j a

theorem second {k j d p a b c : ℤ} (dj : k+1-j=d)
    (e : (T k j+6*d*a) + (T k (j+2*p)+6*(d-2*p)*c) =
      2*(T k (j+p)+6*(d-p)*b)) :
    (d-p)*((c+a-2*b)+2*p^2) = p*(k*p+c-a) := by
  subst d
  unfold T at e
  apply mul_left_cancel₀ (show (6:ℤ) ≠ 0 by decide)
  linear_combination e

theorem third {k d p a b c f : ℤ}
    (l : (d-p)*((c+a-2*b)+2*p^2) = p*(k*p+c-a))
    (r : (d-2*p)*((f+b-2*c)+2*p^2) = p*(k*p+f-b)) :
    let u := f-3*c+3*b-a
    d*u = p*(2*p^2+3*(f+b-2*c)) ∧
     d*(d-2*p)*u = p^2*((3*k-4*(d-2*p))*p+3*(f-b)) := by
  dsimp
  have z : d*(f-3*c+3*b-a)=p*(2*p^2+3*(f+b-2*c)) := by
    linear_combination r - l
  exact ⟨z,by linear_combination (d-2*p)*z + (3*p)*r⟩

def barred (k d p : ℤ) : Prop :=
  p%3 ≠ 0 ∧ 3*p < d ∧
  -(d*(d-2*p)) < p^2*((3*k-4*(d-2*p))*p-3*(k+1-d+p)) ∧
  p^2*((3*k-4*(d-2*p))*p+3*(k+1-d+3*p)) < d*(d-2*p)

theorem exclude {k j d p a b c f : ℤ} (dj : k+1-j=d) (hp : 1 ≤ p)
    (bb : 0 ≤ b) (ub : b ≤ j+p) (bf : 0 ≤ f) (uf : f ≤ j+3*p)
    (l : (T k j+6*d*a)+(T k (j+2*p)+6*(d-2*p)*c) =
      2*(T k (j+p)+6*(d-p)*b))
    (r : (T k (j+p)+6*(d-p)*b)+(T k (j+3*p)+6*(d-3*p)*f) =
      2*(T k (j+2*p)+6*(d-2*p)*c))
    (gate : barred k d p) : False := by
  have e := second dj l
  have e' : (d-2*p)*((f+b-2*c)+2*p^2)=p*(k*p+f-b) := by
    rw [show d-2*p=d-p-p by ring]
    apply second (show k+1-(j+p)=d-p by omega)
    rw [show j+p+2*p=j+3*p by ring,show j+p+p=j+2*p by ring,
      show d-p-2*p=d-3*p by ring,show d-p-p=d-2*p by ring]
    exact r
  obtain ⟨z,t⟩ := third e e'
  obtain ⟨prime,h,lo,hi⟩ := gate
  have lt : -(d*(d-2*p)) < d*(d-2*p)*(f-3*c+3*b-a) := by
    rw [t]
    exact lt_of_lt_of_le lo (mul_le_mul_of_nonneg_left (by omega) (sq_nonneg p))
  have gt : d*(d-2*p)*(f-3*c+3*b-a) < d*(d-2*p) := by
    rw [t]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left (by omega) (sq_nonneg p)) hi
  have sg : 0 ≤ d*(d-2*p) := mul_nonneg (by omega) (by omega)
  have u : f-3*c+3*b-a=0 := by
    rcases lt_trichotomy (f-3*c+3*b-a) 0 with g|g|g
    · have t0 := mul_le_mul_of_nonneg_left (show f-3*c+3*b-a ≤ -1 by omega) sg
      rw [mul_neg_one] at t0
      omega
    · exact g
    · have t0 := mul_le_mul_of_nonneg_left (show 1 ≤ f-3*c+3*b-a by omega) sg
      rw [mul_one] at t0
      omega
  rw [u,mul_zero] at z
  have aa := (mul_eq_zero.mp z.symm).resolve_left (by omega)
  have modp : p^2%3 = 1 := by
    rw [sq,Int.mul_emod]
    rcases (show p%3=1 ∨ p%3=2 by omega) with a1|a2
    · rw [a1]; decide
    · rw [a2]; decide
  omega
end A366724.RowTest
#print axioms A366724.RowTest.exclude
