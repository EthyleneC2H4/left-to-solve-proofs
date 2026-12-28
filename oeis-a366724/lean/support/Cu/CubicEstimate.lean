import CubicTable
namespace A366724.Jet
open Series
variable {s x : Vec ℝ} {y z : ℝ} {c : Coeff}

theorem combination (c : Coeff) (y z : ℝ) (s : Vec ℝ) :
    lin (pred s y z) c.c + lin (fun i ↦ y*F i z) c.l=predict c s y z := by
  have eq : lin (pred s y z) c.c =
      y^3*lin (product (f z)) c.c + (29/2)*y*lin (tangent (f z) (g z)) c.c -
      dot (ratio s) (fun i ↦ lin (tangent (f z) (cut z i)) c.c) :=
    evaluate (p:=fun j i ↦ tangent (f z) (cut z i) j) (l:=c.c)
      (fun t ↦ by rw [pred,combine_dot])
  have e (l : Line) : lin (fun i ↦ y*F i z) l=y*lin (f z) l := by
    induction l with
    | nil => simp [lin]
    | cons a l ih =>
      obtain ⟨w,i⟩ := a
      rw [lin,ih,lin]
      unfold f
      ring
  rw [predict,eq,e]
  simp only [leadingForm,lower,disp,real_pol,eval_top,sum,factor,grad,eval_disp]
  unfold f g F L
  push_cast
  ring

def exactForm {R : Type} [CommRing R] (c : Coeff) (x : Vec R) :=
  lin (product x) c.c + lin x c.l

theorem cast_form (c : Coeff) (x : Vec ℤ) :
    ((exactForm c x:ℤ):ℝ) = exactForm c (fun i ↦ (x i:ℝ)) := by
  unfold exactForm
  rw [Int.cast_add,real_lin,real_lin]
  simp only [product,Int.cast_mul]
  rfl

set_option maxHeartbeats 1000000 in
theorem actual (w : cost c.c + cost c.l ≤ 10^16)
    (h : ∀ i, Point i y z (x i) (s i)) :
    10^75*|exactForm c x-predict c s y z| ≤ z^2 := by
  rw [← combination,exactForm,show lin (product x) c.c+lin x c.l-
      (lin (pred s y z) c.c + lin (fun i ↦ y*F i z) c.l) =
      (lin (product x) c.c - lin (pred s y z) c.c) +
      (lin x c.l - lin (fun i ↦ y*F i z) c.l) by ring]
  have a := near (cubic h) c.c
  have b := near (fun i ↦ (h i).one) c.l
  have g : (cost c.c:ℝ)+cost c.l ≤ 10^16 := by exact_mod_cast w
  refine (mul_le_mul_of_nonneg_left (abs_add_le _ _) (by norm_num : (0:ℝ) ≤ 10^75)).trans ?_
  linarith only [a,b,mul_le_mul_of_nonneg_right g (sq_nonneg z),sq_nonneg z]

end A366724.Jet
#print axioms A366724.Jet.actual
#print axioms A366724.Jet.cast_form
