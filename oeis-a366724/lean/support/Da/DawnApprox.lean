import DawnTower
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Order.Archimedean.Basic
namespace A366724.Dawn
open Polynomial
noncomputable section

variable {n : ℕ} {p : Row}

theorem recovered (f : Fn) (p : Row) (b : Input) :
    f b=atU (p 0) b+b.h*shift f p b := by
  rw [shift,mul_div_cancel₀ _ b.posh.ne']
  ring

theorem linear_term (q : P) :
    ∃ K : ℚ, 0 ≤ K ∧ ∀ b : Input, |atU q b - (q.coeff 0:ℚ)| ≤ K*b.u := by
  obtain ⟨r,f⟩ := (X_dvd_sub_C : X ∣ q-C (q.coeff 0))
  obtain ⟨k,kp,g⟩ := bounded.poly r
  refine ⟨k,kp,fun b ↦ ?_⟩
  have w := congrArg (fun m : P ↦ atU m b) f
  simp only [atU,eval₂_sub,eval₂_C,eval₂_mul,eval₂_X,Int.coe_castRingHom] at w
  rw [atU,w,abs_mul,abs_of_pos b.posu,mul_comm b.u]
  exact mul_le_mul_of_nonneg_right (g b) b.posu.le

theorem Ready.approx (v : Ready n p) :
    ∃ f : Fn, integral f ∧ ∃ K : ℚ, 0 ≤ K ∧
      ∀ b : Input, |f b/b.h-((p 1).coeff 0:ℚ)| ≤ K*(b.u + (b.d:ℚ)*b.u^n) := by
  obtain ⟨f,w,k⟩ := v.represents
  obtain ⟨s,sp,lo⟩ := linear_term (p 1)
  have z := (k 2).2.2.bound
  obtain ⟨m,mp,u⟩ := z
  let a := (lead n p:ℚ)
  let K := m+s+1568*|a|
  refine ⟨f,w,K,by unfold K;positivity,fun b ↦ ?_⟩
  let y := shift (shift f p) (tail p) b
  have t : |y| ≤ m := u b
  have h0 := b.posh
  have x0 := b.posu
  have d0 := b.posd
  have j : atU (p 0) b=a*b.u^n := by
    simp only [a,v.mono,atU,eval₂_mul,eval₂_C,eval₂_pow,eval₂_X,Int.coe_castRingHom]
  have l := recovered (shift f p) (tail p) b
  change shift f p b=atU (p 1) b+b.h*y at l
  have e : f b/b.h-((p 1).coeff 0:ℚ)=
      a*(1568*(b.d:ℚ)*b.u^n) + (atU (p 1) b-((p 1).coeff 0:ℚ))+b.h*y := by
    rw [recovered f p b,j,l,add_div,mul_div_cancel_left₀ _ h0.ne',Input.h]
    field_simp
    ring
  rw [e]
  apply (abs_add_le _ _).trans
  apply (add_le_add (abs_add_le _ _) le_rfl).trans
  rw [abs_mul a,abs_of_pos (by positivity : 0 < 1568*(b.d:ℚ)*b.u^n),
    abs_mul b.h,abs_of_pos h0]
  have r := mul_le_mul b.below t (abs_nonneg _) x0.le
  unfold K
  linarith only [lo b,r,show 0 ≤ |a| * b.u by positivity,
    show 0 ≤ (m+s)*(b.d:ℚ)*b.u^n by positivity]

end
end A366724.Dawn
#print axioms A366724.Dawn.Ready.approx
