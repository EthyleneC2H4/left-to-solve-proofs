import FourthForm
namespace A366724.Fourth
variable {x : ℝ}

theorem substitute (xp : 0 < x) (cap : 8192*x ≤ 1) : ∃ t : ℝ, 0 ≤ t ∧ x=1/(8192+t) := by
  refine ⟨1/x-8192,sub_nonneg.mpr ((le_div_iff₀ xp).mpr cap),?_⟩
  rw [add_comm,sub_add_cancel,one_div,one_div,inv_inv]

set_option maxHeartbeats 2000000 in
theorem sizes (xp : 0 < x) (cap : 8192*x ≤ 1) :
    |u x| ≤ x ∧ |v x| ≤ x^2 ∧ |w x| ≤ x^3 := by
  obtain ⟨t,tp,rfl⟩ := substitute xp cap
  unfold u v w
  rw [abs_le,abs_le,abs_le]
  constructor
  · constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity
  constructor <;> constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

set_option maxHeartbeats 5000000 in
theorem main_term (xp : 0 < x) (cap : 8192*x ≤ 1) :
    -(x^8) ≤ quad (u x) (v x) (w x) ∧
    4*quad (u x) (v x) (w x) ≤ -(x^8) := by
  obtain ⟨t,tp,rfl⟩ := substitute xp cap
  unfold quad u v w
  constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

end A366724.Fourth
#print axioms A366724.Fourth.main_term
#print axioms A366724.Fourth.sizes

