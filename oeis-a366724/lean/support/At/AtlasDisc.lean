import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace A366724.Atlas

def value (a : ℤ) := 4*a^3+6*a^2-26*a+82
def delta (a : ℤ) := 4*(4*a^6+12*a^5-101*a^4+738*a^3+2321*a^2-10814*a+53271)
def disc (A B C : ℤ) := A^2*B^2-4*B^3-4*A^3*C-27*C^2+18*A*B*C

theorem shifted (a h : ℤ) :
    disc (4*a+2+3*h) (3*h^2+2*(4*a+2)*h+(6*a^2+6*a-13))
      (h^3+(4*a+2)*h^2+(6*a^2+6*a-13)*h+value a) = -delta a := by
  unfold disc value delta
  ring

theorem repeated {b A B C : ℤ} (x : b ∣ B) (y : b^2 ∣ C) : b^2 ∣ disc A B C := by
  obtain ⟨i,rfl⟩ := x
  obtain ⟨j,rfl⟩ := y
  refine ⟨A^2*i^2-4*b*i^3-4*A^3*j-27*b^2*j^2+18*A*b*i*j,?_⟩
  unfold disc
  ring

theorem positive (a : ℕ) (u : 1 ≤ a) :
    0 < value a ∧ 0 < delta a ∧ value a ≤ 66*(a:ℤ)^3 ∧ delta a ≤ (427*(a:ℤ)^3)^2 := by
  obtain ⟨x,rfl⟩ := Nat.exists_eq_add_of_le u
  unfold value delta
  push_cast
  have q : 0 < 18*(x:ℤ)^2-2*x+66 := by nlinarith [sq_nonneg ((x:ℤ)-1)]
  have z : 0 < 16436*(x:ℤ)^2-17112*x+181724 := by nlinarith [sq_nonneg (2*(x:ℤ)-1)]
  refine ⟨?_,?_,?_,?_⟩
  · linarith only [q,show (0:ℤ) ≤ x^3 by positivity]
  · linarith only [z,show (0:ℤ) ≤ x^3 by positivity,show (0:ℤ) ≤ x^4 by positivity,
      show (0:ℤ) ≤ x^5 by positivity,show (0:ℤ) ≤ x^6 by positivity]
  · rw [← sub_nonneg]
    ring_nf
    positivity
  rw [← sub_nonneg]
  ring_nf
  positivity

theorem overlap_square {a g u v h l j k z : ℤ} (g1 : g*u+g*v=h)
    (g2 : h+g*u=l) (c : IsCoprime v u) (f : v*k=g*(2*u^2-v^2)*j)
    (b : j=h^2+h*l+l^2+(4*a+2)*(h+l)+(6*a^2+6*a-13))
    (r : k=value a-h*l*(4*a+2+h+l)) (s : z ∣ u) (t : z ∣ j) :
    z^2 ∣ delta a := by
  have m : z ∣ 3*h^2+2*(4*a+2)*h+(6*a^2+6*a-13) := by
    have q : 3*h^2+2*(4*a+2)*h+(6*a^2+6*a-13) =
        j-g*u*(2*h+l+4*a+2) := by linear_combination -b+(2*h+l+4*a+2)*g2
    rw [q]
    exact dvd_sub t (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right s _) _)
  have n : z^2 ∣ h^3+(4*a+2)*h^2+(6*a^2+6*a-13)*h+value a := by
    have n1 : h^3+(4*a+2)*h^2+(6*a^2+6*a-13)*h+value a=j*h+k := by
      linear_combination -h*b-r
    rw [n1]
    apply ((c.of_isCoprime_of_dvd_right s).pow_right (n:=2)).symm.dvd_of_dvd_mul_left
    rw [show v*(j*h+k)=u*j*(g*(2*u+v)) by linear_combination f-v*j*g1,sq]
    exact dvd_mul_of_dvd_left (mul_dvd_mul s t) _
  have p := repeated (A:=4*a+2+3*h) m n
  rwa [shifted,dvd_neg] at p

end A366724.Atlas
#print axioms A366724.Atlas.overlap_square
#print axioms A366724.Atlas.positive
