import CrestGroup

/- CrestHeight -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}

theorem realize (h : RealCurve a b c x w r) (i : t ∈ Set.Icc 0 r)
    (e : re x t=v) (p : 0 < d) (d₀ : Cost z d H) (v₀ : Cost z (d*v) H)
    (w₀ : Cost z (d^2*re w t) (H^2)) (l : 1 ≤ H) (b' : H ≤ 2^65536) :
    Target z x w v := by
  refine ⟨t,⟨?_,Height.weaken (H:=H) ?_ b'⟩,e⟩
  · rw [abs_of_nonneg i.1]
    linarith only [i.2,h.cycle.hi]
  refine ⟨(d:ℂ),l,Complex.ofReal_ne_zero.mpr p.ne',?_,?_,?_⟩
  · exact ⟨d,mul_one _,d₀⟩
  · exact ⟨d*v,by rw [← h.flow.value,e,Complex.ofReal_mul],v₀⟩
  exact ⟨d^2*re w t,by rw [Complex.ofReal_mul,Complex.ofReal_pow,h.flow.speed],w₀⟩

theorem sign_cost {y a : ℝ} (e : y^2=a^2) (u : Cost z a H) : Cost z y H := by
  rcases eq_or_eq_neg_of_sq_eq_sq _ _ e with k|k
  · rwa [k]
  rw [k]
  exact u.minus

theorem rational (h : RealCurve a b c x w r) (z : Rind.Basis)
    (p d y : ℤ) (dp : 0 < d) (pp : 0 ≤ p)
    (dl : d ≤ 2^64) (pl : p ≤ 2^64) (yl : |y| ≤ 2^128)
    (e : (d:ℝ)^4*rhs (a:ℝ) b c (p/d) = (y:ℝ)^2) :
    Target z x w ((p:ℝ)/d) := by
  have u : (0:ℝ) < d := by exact_mod_cast dp
  have g : (0:ℝ) ≤ p := by exact_mod_cast pp
  have k : 0 ≤ rhs (a:ℝ) b c (p/d) := by
    apply nonneg_of_mul_nonneg_right _ (pow_pos u 4)
    rw [e]
    exact sq_nonneg _
  obtain ⟨t,i,v⟩ := h.cycle.range (div_nonneg g u.le) k
  apply realize (H:=2^64) h i v u _ _ _ (one_le_pow₀ (by norm_num))
    (pow_le_pow_right₀ (by norm_num) (by decide))
  · apply (integer z d).weak
    rw [abs_of_pos u]
    exact_mod_cast dl
  · rw [mul_div_cancel₀ _ u.ne']
    apply (integer z p).weak
    rw [abs_of_nonneg g]
    exact_mod_cast pl
  apply sign_cost (a:=(y:ℝ))
  · rw [mul_pow,← pow_mul,h.cycle.run.energy,v]
    exact e
  apply (integer z y).weak
  rw [← pow_mul]
  exact_mod_cast yl

end
end A366724.Crest
#print axioms A366724.Crest.realize
#print axioms A366724.Crest.sign_cost
#print axioms A366724.Crest.rational
end

/- CrestTable -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {θ η H : ℝ} {l m : ℤ}

def six (θ η : ℝ) : Rind.Basis := ![1,θ,θ^2,η,η*θ,η*θ^2]

theorem first (θ η : ℝ) : six θ η 0=1 := rfl

set_option maxHeartbeats 600000 in
theorem cubic (e : θ^3=l*θ+m) (p : 0 ≤ l) (q : 0 ≤ m) (b : l+m ≤ 2048)
    (η : ℝ) : Cost (six θ η) θ 2048 := by
  have u : |(l:ℝ)|+|(m:ℝ)| ≤ 2048 := by
    rw [abs_of_nonneg (by exact_mod_cast p : (0:ℝ) ≤ l),
        abs_of_nonneg (by exact_mod_cast q : (0:ℝ) ≤ m)]
    exact_mod_cast b
  refine ⟨by norm_num,?_⟩
  intro i
  fin_cases i
  · exact ⟨![0,1,0,0,0,0],by simp [six,value,Fin.sum_univ_succ],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · exact ⟨![0,0,1,0,0,0],by simp [six,value,Fin.sum_univ_succ,sq],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![m,l,0,0,0,0],?_,?_⟩
    · simp [six,value,Fin.sum_univ_succ]
      linear_combination e
    simpa [amount,Fin.sum_univ_succ,add_comm] using u
  · exact ⟨![0,0,0,0,1,0],by simp [six,value,Fin.sum_univ_succ,mul_comm],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![0,0,0,0,0,1],?_,by norm_num [amount,Fin.sum_univ_succ]⟩
    simp [six,value,Fin.sum_univ_succ]
    ring
  refine ⟨![0,0,0,m,l,0],?_,?_⟩
  · simp [six,value,Fin.sum_univ_succ]
    linear_combination η * e
  simpa [amount,Fin.sum_univ_succ,add_comm] using u

theorem paired (s : Cost (six θ η) (η^2) H) (h : 1 ≤ H) : Cost (six θ η) η H := by
  have step (i j : Fin 6) (e : six θ η i=η*six θ η j) :
      ∃ r, η*six θ η i=value (six θ η) r ∧ amount r ≤ H := by
    obtain ⟨r,g,v⟩ := s.act j
    exact ⟨r,by rw [e,← g,sq,mul_assoc],v⟩
  refine ⟨s.bound,?_⟩
  intro i
  fin_cases i
  · exact ⟨![0,0,0,1,0,0],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact ⟨![0,0,0,0,1,0],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact ⟨![0,0,0,0,0,1],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact step 3 0 (by simp [six])
  · exact step 4 1 rfl
  exact step 5 2 rfl

end
end A366724.Crest
#print axioms A366724.Crest.first
#print axioms A366724.Crest.cubic
#print axioms A366724.Crest.paired
end
