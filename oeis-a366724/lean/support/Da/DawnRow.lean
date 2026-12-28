import DawnData

namespace A366724.Dawn
open Polynomial
noncomputable section

variable {f g : Fn} {A B : Row} {n : ℕ}

theorem bounded.plus (p : bounded f) (q : bounded g) : bounded (fun b ↦ f b+g b) := by
  obtain ⟨m,h,e⟩ := p
  obtain ⟨n,l,t⟩ := q
  exact ⟨m+n,add_nonneg h l,fun b ↦ (abs_add_le _ _).trans (add_le_add (e b) (t b))⟩

theorem bounded.difference (p : bounded f) (q : bounded g) :
    bounded (fun b ↦ f b-g b) := by
  obtain ⟨m,h,e⟩ := p
  obtain ⟨n,l,t⟩ := q
  refine ⟨m+n,add_nonneg h l,fun b ↦ ?_⟩
  change |f b-g b| ≤ m+n
  rw [sub_eq_add_neg]
  exact (abs_add_le _ _).trans (by rw [abs_neg];exact add_le_add (e b) (t b))

theorem bounded.product (p : bounded f) (q : bounded g) : bounded (fun b ↦ f b*g b) := by
  obtain ⟨m,h,e⟩ := p
  obtain ⟨n,l,t⟩ := q
  refine ⟨m*n,mul_nonneg h l,fun b ↦ ?_⟩
  rw [abs_mul]
  exact mul_le_mul (e b) (t b) (abs_nonneg _) h

theorem bounded.u : bounded Input.u := by
  exact ⟨1,by decide,fun b ↦ by rw [abs_of_pos b.posu];exact b.topu⟩

theorem bounded.h : bounded Input.h := by
  exact ⟨1,by decide,fun b ↦ by rw [abs_of_pos b.posh];exact b.toph⟩

theorem bounded.poly (p : P) : bounded (atU p) := by
  induction p using Polynomial.induction_on' with
  | add a b p q =>
    simp only [show atU (a+b)=(fun t ↦ atU a t + atU b t) by
      funext t;rw [atU,eval₂_add];rfl]
    exact p.plus q
  | monomial n a =>
    refine ⟨|(a:ℚ)|,abs_nonneg _,fun b ↦ ?_⟩
    rw [atU,eval₂_monomial,abs_mul,abs_pow,abs_of_pos b.posu]
    exact mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ b.posu.le b.topu)

def tail (A : Row) : Row := fun j ↦ A (j+1)
def shift (f : Fn) (A : Row) : Fn := fun b ↦ (f b-atU (A 0) b)/b.h
def Cut : ℕ → Fn → Row → Prop
  | 0,f,_ => bounded f
  | n+1,f,A => bounded f ∧ Cut n (shift f A) (tail A)

theorem Cut.bound (p : Cut n f A) : bounded f := by
  cases n with
  | zero => exact p
  | succ n => exact p.1

theorem Cut.drop (p : Cut (n+1) f A) : Cut n f A := by
  induction n generalizing f A with
  | zero => exact p.bound
  | succ n ih => exact ⟨p.1,ih p.2⟩

theorem Cut.plus (p : Cut n f A) (q : Cut n g B) :
    Cut n (fun b ↦ f b+g b) (fun j ↦ A j+B j) := by
  induction n generalizing f g A B with
  | zero => exact p.bound.plus q.bound
  | succ n ih =>
    refine ⟨p.bound.plus q.bound,?_⟩
    rw [show shift (fun b ↦ f b+g b) (fun j ↦ A j+B j)=
        (fun b ↦ shift f A b+shift g B b) by
      funext b;simp only [shift,atU,eval₂_add];ring]
    exact ih p.2 q.2

theorem Cut.subtract (p : Cut n f A) (q : Cut n g B) :
    Cut n (fun b ↦ f b-g b) (fun j ↦ A j-B j) := by
  induction n generalizing f g A B with
  | zero => exact p.bound.difference q.bound
  | succ n ih =>
    refine ⟨p.bound.difference q.bound,?_⟩
    rw [show shift (fun b ↦ f b-g b) (fun j ↦ A j-B j)=
        (fun b ↦ shift f A b-shift g B b) by
      funext b;simp only [shift,atU,eval₂_sub];ring]
    exact ih p.2 q.2

end
end A366724.Dawn
#print axioms A366724.Dawn.Cut.plus
#print axioms A366724.Dawn.Cut.subtract
