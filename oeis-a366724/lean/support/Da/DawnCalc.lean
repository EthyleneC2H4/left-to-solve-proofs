import DawnRow
namespace A366724.Dawn
open Finset Polynomial
noncomputable section

def defer (A : Row) : Row
  | 0 => 0
  | i+1 => A i

def constant (p : P) : Row
  | 0 => p
  | _+1 => 0

def conv (A B : Row) : Row := fun n ↦ ∑ i ∈ range (n+1), A i*B (n-i)

variable {f g : Fn} {A B : Row} {n : ℕ}

theorem start (r : P) (n : ℕ) : Cut n (atU r) (constant r) := by
  induction n generalizing r with
  | zero => exact bounded.poly r
  | succ n ih =>
    refine ⟨bounded.poly r,?_⟩
    have l := ih 0
    have v : shift (atU r) (constant r)=atU 0 := by
      funext b
      simp [shift,constant,atU]
    have e : tail (constant r)=constant 0 := by
      funext j
      cases j <;> rfl
    rwa [v,e]

theorem Cut.delayed (p : Cut n f A) : Cut (n+1) (fun b ↦ b.h*f b) (defer A) := by
  refine ⟨bounded.h.product p.bound,?_⟩
  rw [show shift (fun b ↦ b.h*f b) (defer A)=f by
    funext b
    simp only [shift,defer,atU,eval₂_zero,sub_zero]
    exact mul_div_cancel_left₀ _ b.posh.ne']
  exact p

theorem Cut.scale (p : Cut n f A) (r : P) :
    Cut n (fun b ↦ atU r b * f b) (fun j ↦ r*A j) := by
  induction n generalizing f A with
  | zero => exact (bounded.poly r).product p.bound
  | succ n ih =>
    refine ⟨(bounded.poly r).product p.bound,?_⟩
    rw [show shift (fun b ↦ atU r b * f b) (fun j ↦ r*A j) =
      (fun b ↦ atU r b * shift f A b) by
        funext b;simp only [shift,atU,eval₂_mul];ring]
    exact ih p.2

theorem product_rule (A B : Row) :
    tail (conv A B) = (fun j ↦ A 0*tail B j+conv (tail A) B j) := by
  funext j
  simp only [tail,conv]
  rw [sum_range_succ']
  simp [add_comm]

theorem Cut.times (p : Cut n f A) (q : Cut n g B) :
    Cut n (fun b ↦ f b*g b) (conv A B) := by
  induction n generalizing f g A B with
  | zero => exact p.bound.product q.bound
  | succ n ih =>
    refine ⟨p.bound.product q.bound,?_⟩
    have t := (q.2.scale (A 0)).plus (ih p.2 q.drop)
    have k : conv A B 0=A 0*B 0 := by simp [conv]
    rw [product_rule,show shift (fun b ↦ f b*g b) (conv A B) =
      (fun b ↦ atU (A 0) b * shift g B b + shift f A b * g b) by
        funext b;simp only [shift,k,atU,eval₂_mul];ring]
    exact t

end
end A366724.Dawn
#print axioms A366724.Dawn.Cut.times
#print axioms A366724.Dawn.Cut.delayed
