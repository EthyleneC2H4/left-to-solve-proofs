import CubicCombine

namespace A366724.Jet
open Series

structure Coeff where
  c : Form
  l : Line

def topPoly (t : Key) := root t.1 *ₚ root t.2.1 *ₚ root t.2.2

def gradient (a : Vec Poly) (t : Key) :=
  let (i,j,k) := t
  a i *ₚ root j *ₚ root k +ₚ a j *ₚ root i *ₚ root k +ₚ a k *ₚ root i *ₚ root j

def delta (k i : Index) : Poly := if i=k then Series.half i else []

def leadingForm (C : Coeff) := pol topPoly C.c
def lower (C : Coeff) := scale 29 (pol (gradient inverse) C.c) +ₚ scale 2 (pol root C.l)
def disp (C : Coeff) (k : Index) := pol (gradient (delta k)) C.c

noncomputable def cut (z : ℝ) (k i : Index) := if i=k then H i z else 0
noncomputable def ratio (s : Vec ℝ) (i : Index) := fee (s i)
noncomputable def predict (C : Coeff) (s : Vec ℝ) (y z : ℝ) :=
  y^3*val (z/8) (leadingForm C) + y/2*val (z/8) (lower C) -
    dot (ratio s) (fun i ↦ val (z/8) (disp C i))

theorem grad (a : Vec Poly) (z : ℝ) (t : Key) :
    val (z/8) (gradient a t)=tangent (f z) (fun i ↦ val (z/8) (a i)) t := by
  obtain ⟨i,j,k⟩ := t
  simp only [gradient,tangent,sum,prod,f,F]

theorem eval_top (z : ℝ) (t : Key) :
    val (z/8) (topPoly t)=product (f z) t := by
  simp only [topPoly,prod,product,f,F]

theorem eval_disp (z : ℝ) (k i : Index) : val (z/8) (delta k i)=cut z k i := by
  unfold delta cut
  split <;> simp [H,val]

theorem dot_formula (s p : Vec ℝ) (z : ℝ) (i : Index) :
    dot (ratio s) (fun j ↦ cut z j i*p j)=fee (s i)*H i z*p i := by
  have h : ∀ a : Index, a=0 ∨ a=1 ∨ a=2 ∨ a=3 := by decide
  have h01 : (0:Index) ≠ 1 := by decide
  have h02 : (0:Index) ≠ 2 := by decide
  have h03 : (0:Index) ≠ 3 := by decide
  have h12 : (1:Index) ≠ 2 := by decide
  have h13 : (1:Index) ≠ 3 := by decide
  have h23 : (2:Index) ≠ 3 := by decide
  rcases h i with rfl|rfl|rfl|rfl <;>
    simp [dot,ratio,cut,mul_assoc,h01,h02,h03,h12,h13,h23,
      Ne.symm h01,Ne.symm h02,Ne.symm h03,Ne.symm h12,Ne.symm h13,Ne.symm h23]

theorem combine_dot (s : Vec ℝ) (z : ℝ) (t : Key) :
    tangent (f z) (charge s z) t=
      dot (ratio s) (fun j ↦ tangent (f z) (cut z j) t) := by
  obtain ⟨i,j,k⟩ := t
  simp only [tangent,charge]
  have l (i : Index) (p q : ℝ) :
      fee (s i)*H i z*p*q=dot (ratio s) (fun j ↦ cut z j i*(p*q)) := by
    rw [dot_formula s (fun _ ↦ p*q)]
    ring
  rw [l,l,l]
  unfold dot
  ring

end A366724.Jet
#print axioms A366724.Jet.combine_dot
