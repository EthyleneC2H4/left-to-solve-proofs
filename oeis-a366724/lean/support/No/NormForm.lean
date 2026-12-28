import TrioPath
namespace A366724.Radical
open Trio
variable {X Y Z W K A v x m : ℕ} {r q h a b c d t : ℝ}

def P (x y z w : ℤ) := 4*x^2+2*z^2-4*y*w
def Q (x y z w : ℤ) := 4*x*z-w^2-2*y^2
def norm (x y z w : ℤ) := P x y z w^2-2*Q x y z w^2

theorem indivisible (x y z w : ℤ) (hw : Odd w) :
    2 ≤ |norm x y z w| := by
  obtain ⟨u,rfl⟩ := hw
  have eq : Q x y z (2*u+1)=2*(2*x*z-2*u^2-2*u-y^2-1)+1 := by unfold Q;ring
  have ep : P x y z (2*u+1)=2*(2*x^2+z^2-2*y*(2*u+1)) := by unfold P;ring
  unfold norm
  rw [eq,ep]
  generalize 2*x^2+z^2-2*y*(2*u+1)=j
  generalize 2*x*z-2*u^2-2*u-y^2-1=k
  rw [show (2*j)^2-2*(2*k+1)^2=4*(j^2-2*k^2-2*k)-2 by ring,le_abs]
  omega

def plus (r q a b c d : ℝ) := 2*a+q*c+r*(d+q*b)
def minus (r q a b c d : ℝ) := 2*a+q*c-r*(d+q*b)
def alt (q a b c d : ℝ) := (2*a-q*c)^2+q*(d-q*b)^2

theorem factors (A B C D : ℕ) (r2 : r^2=q) (q2 : q^2=2) :
    (norm A B C D:ℝ)=plus r q A B C D*minus r q A B C D*alt q A B C D := by
  have f : plus r q A B C D*minus r q A B C D = (P A B C D:ℝ)+q*Q A B C D := by
    unfold plus minus P Q
    push_cast
    rw [show (2*(A:ℝ)+q*C+r*(D+q*B))*(2*(A:ℝ)+q*C-r*(D+q*B))=
        (2*(A:ℝ)+q*C)^2-r^2*(D+q*B)^2 by ring,r2]
    linear_combination ((C:ℝ)^2-q*(B:ℝ)^2-2*B*(D:ℝ))*q2
  have g : alt q A B C D=(P A B C D:ℝ)-q*Q A B C D := by
    unfold alt P Q
    push_cast
    linear_combination ((C:ℝ)^2+q*(B:ℝ)^2-2*B*(D:ℝ))*q2
  rw [f,g,norm]
  push_cast
  linear_combination ((Q A B C D:ℝ)^2)*q2

theorem values (_r0 : 0 ≤ r) (r2 : r^2=q) (q2 : q^2=2) :
    0 ≤ q ∧ q ≤ 3/2 ∧ r ≤ 6/5 ∧ r*q ≤ 17/10 := by
  have q0 : 0 ≤ q := r2 ▸ sq_nonneg _
  have uq : q ≤ 3/2 := by nlinarith only [q2]
  have ur : r ≤ 6/5 := by
    apply Trio.power _ (by norm_num)
    rw [show r^4=(r^2)^2 by ring,r2,q2]
    norm_num
  refine ⟨q0,uq,ur,?_⟩
  apply Trio.power _ (by norm_num)
  rw [mul_pow,show 4=2*2 by rfl,pow_mul,pow_mul,r2,q2]
  norm_num
end A366724.Radical
#print axioms A366724.Radical.indivisible
#print axioms A366724.Radical.factors
#print axioms A366724.Radical.values
