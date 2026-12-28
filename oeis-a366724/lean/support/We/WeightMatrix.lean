import BinomialMix
namespace A366724.Powers
open Finset Matrix
variable {n : ℕ}

def slot (i : Fin n) : ℕ := i.val+1
def node (i : Fin n) : ℚ := 1/(2*(slot i:ℚ)^2)

theorem slot_pos (i : Fin n) : 0 < slot i := Nat.succ_pos _
theorem slot_le (i : Fin n) : slot i ≤ n := i.isLt

theorem distinct : Function.Injective (node (n:=n)) := by
  intro i j e
  have u : 0 < (slot i:ℚ) := by exact_mod_cast slot_pos i
  have v : 0 < (slot j:ℚ) := by exact_mod_cast slot_pos j
  unfold node at e
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  have f : (slot i:ℚ) = slot j := by nlinarith
  have g : slot i=slot j := by exact_mod_cast f
  exact Fin.ext (Nat.succ.inj g)

theorem rational_weights (n : ℕ) :
    ∃ w : Fin n → ℚ, ∀ d : ℕ, d < n →
      ∑ j, w j*(slot j:ℚ)*coeff half d*(node j)^d=conv d := by
  let M := (vandermonde (node (n:=n)))ᵀ
  have h : IsUnit M.det := by
    unfold M
    rw [det_transpose,isUnit_iff_ne_zero]
    exact det_vandermonde_ne_zero_iff.mpr distinct
  have s : Function.Surjective M.mulVec :=
    mulVec_surjective_iff_isUnit.mpr ((Matrix.isUnit_iff_isUnit_det M).mpr h)
  obtain ⟨w,p⟩ := s (fun d ↦ conv d.val / coeff half d.val)
  refine ⟨fun j ↦ w j/slot j,fun d hd ↦ ?_⟩
  have u := congrFun p (⟨d,hd⟩ : Fin n)
  change (∑ j, (node j)^d*w j) = conv d / coeff half d at u
  rw [← (eq_div_iff (nonzero half_ok d)).mp u,Finset.sum_mul]
  apply sum_congr rfl
  intro j _
  rw [div_mul_cancel₀ _ (show (slot j:ℚ)≠0 by exact_mod_cast (slot_pos j).ne')]
  ring

theorem clear (w : Fin n → ℚ) :
    ∃ D : ℕ, 0 < D ∧ ∃ z : Fin n → ℤ, ∀ i, (z i:ℚ)=(D:ℚ)*w i := by
  let D := ∏ j, (w j).den
  have pos : 0 < D := Finset.prod_pos (fun j _ ↦ Rat.den_pos _)
  have h : ∀ i, ∃ v : ℤ, (v:ℚ)=(D:ℚ)*w i := by
    intro i
    have d : (w i).den ∣ D := Finset.dvd_prod_of_mem _ (mem_univ i)
    obtain ⟨t,eq⟩ := d
    refine ⟨(w i).num*t,?_⟩
    rw [eq]
    push_cast
    rw [mul_right_comm, Rat.den_mul_eq_num]
  choose z hz using h
  exact ⟨D,pos,z,hz⟩

def Matches (D : ℕ) (z : Fin n → ℤ) :=
  ∀ d : ℕ, d < n →
    ∑ j, (z j:ℚ)*(slot j:ℚ)*coeff half d*(node j)^d = (D:ℚ)*conv d

theorem integral (n : ℕ) : ∃ D : ℕ, 0 < D ∧ ∃ z : Fin n → ℤ, Matches D z := by
  obtain ⟨w,k⟩ := rational_weights n
  obtain ⟨D,h,z,u⟩ := clear w
  refine ⟨D,h,z,fun d hd ↦ ?_⟩
  rw [← k d hd,Finset.mul_sum]
  apply sum_congr rfl
  intro i _
  rw [u]
  ring

end A366724.Powers
#print axioms A366724.Powers.integral
