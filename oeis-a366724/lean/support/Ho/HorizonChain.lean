import HorizonData
import HorizonSlope

/-! Rational recurrences read from the group law at infinity. -/
namespace A366724.Horizon
noncomputable section

variable {i : ℕ}
theorem incidence (j : ℕ) : slopeAt j*t j = v j := by
  rcases j with _|_|n
  · exact div_mul_cancel₀ _ (by norm_num [t,abscissa])
  · rw [one.1,one.2.1,mul_zero]
  exact div_mul_cancel₀ _ (away (by omega))

theorem slope_sum (h : 1 ≤ i) : (30+slopeAt i+slopeAt (i+1))*t (i+1)=1568 := by
  rw [add_mul,incidence]
  by_cases z : 2 ≤ i
  · rw [(step z).2]
    ring
  rw [show i=1 by omega,one.2.2]
  change (30+0)*t 2+v 2=1568
  rw [two.2]
  ring

theorem horizontal (h : 1 ≤ i) :
    784*(t i+t (i+1))= -(19041+30*slopeAt i+(slopeAt i)^2) := by
  by_cases z : 2 ≤ i
  · rw [(step z).1]
    ring
  rw [show i=1 by omega,one.2.2,one.1,show 1+1=2 from rfl,two.1]
  norm_num

theorem slope_product (h : 1 ≤ i) : t i*t (i+1)= -2*slopeAt i := by
  by_cases z : 2 ≤ i
  · have k := eqn i h
    rw [← incidence i] at k
    apply mul_left_cancel₀ (show 784*t i ≠ 0 from mul_ne_zero (by decide) (away z))
    linear_combination (t i)^2*horizontal h-k
  rw [show i=1 by omega,one.1,one.2.2,zero_mul,mul_zero]

def sequence : Chords :=
  ⟨t,slopeAt,one.1,two.1,one.2.2,fun _ h ↦ away h,fun _ h ↦ slope_sum h,
   fun _ h ↦ slope_product h,fun _ h ↦ horizontal h⟩
theorem chords_exist : Nonempty Chords := ⟨sequence⟩

end
end A366724.Horizon
#print axioms A366724.Horizon.chords_exist
