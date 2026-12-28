import PeakTiny
import PeakGrid

/-! Convert embedding bounds to the integral boxes certified by ArkGrid. -/
namespace A366724.Peak
open Elm

theorem rounding {r s u v : ℝ} (p : |r-s| ≤ 1) (q : |u-v| ≤ 1) (a b c : ℝ) :
    |(a+r*b+u*c)-(a+s*b+v*c)| ≤ |b|+|c| := by
  rw [show (a+r*b+u*c)-(a+s*b+v*c)=(r-s)*b+(u-v)*c by ring]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) p
  rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) q

structure Frame (H : ℕ) (x y z : ℤ) : Prop where
  i : |3087*y-919600*z| ≤ 2*H+|y|+|z|
  o : low H y z ≤ x
  c : x ≤ high H y z

variable {P : Base} {e : Sky} {H : ℕ} {a d : Elm ℤ}

theorem frame (h : Tiny e H a) : Frame H a.x a.y a.z := by
  have x := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.tb.1,e.tb.2] :
    |(3571:ℝ)-e.t| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.ub.1,e.ub.2] :
    |(1059288:ℝ)-e.u| ≤ 1) a.x a.y a.z)
  have y := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.rb.1,e.rb.2] :
    |(-1785:ℝ)-e.r| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.vb.1,e.vb.2] :
    |(-529644:ℝ)-e.v| ≤ 1) a.x a.y a.z)
  have z := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.sb.1,e.sb.2] :
    |(3087:ℝ)-e.s| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.wb.1,e.wb.2] :
    |(-919600:ℝ)-e.w| ≤ 1) 0 a.y a.z)
  obtain ⟨u,v,w,t⟩ := h
  rw [abs_le] at w t
  unfold Sky.a at u v
  unfold Sky.b at w
  unfold Sky.c at t
  constructor
  · rw [abs_le];constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;>
      push_cast <;> linarith only [z.1,z.2,t.1,t.2]
  · rw [low,max_le_iff]
    constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
      linarith only [x.1,y.1,u,w.1]
  rw [high,le_min_iff]
  constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
    linarith only [x.2,y.2,v,w.2]

theorem Frame.bounds {x b c : ℤ} (v : Frame H x b c) :
    |b| ≤ ((H/1600+1:ℕ):ℤ) ∧ |c| ≤ ((H/480000+1:ℕ):ℤ) := by
  obtain ⟨i,l,u⟩ := v
  rw [low,max_le_iff] at l
  rw [high,le_min_iff] at u
  rw [abs_le] at i
  rcases le_total 0 b with h|h <;> rcases le_total 0 c with j|j
  · rw [abs_of_nonneg h,abs_of_nonneg j] at *
    omega
  · rw [abs_of_nonneg h,abs_of_nonpos j] at *
    omega
  · rw [abs_of_nonpos h,abs_of_nonneg j] at *
    omega
  rw [abs_of_nonpos h,abs_of_nonpos j] at *
  omega

theorem box_inside (h : Block P a) (y : P.A*a=d^2) (n : d ≠ 0) (t : Tiny e H a)
    (v : ¬(a.y=0 ∧ a.z=0)) : Inside P.g H a.x a.y a.z := by
  have r := frame t
  exact ⟨v,h.content.1,h.content.2,r.bounds.1,r.bounds.2,r.i,r.o,r.c,norm_square y n⟩

end A366724.Peak
#print axioms A366724.Peak.box_inside
