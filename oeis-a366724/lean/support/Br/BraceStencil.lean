import BraceCore

namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {B c : ℤ} {d r a : ℕ} {u z : ℝ} {L : Sum}

abbrev Layout := Fin 4 → Fin 3
abbrev Basis := Fin 4 → Fin 3 → Poly

def extend {K : Type} (f : Fin 4 → K) (v : K) (i : Fin 5) : K :=
  if h : i.val < 4 then f ⟨i.val,h⟩ else v

def vector (B : ℤ) (d r : ℕ) (P : Basis) (s : Layout) : Fin 5 → Token :=
  extend (fun i ↦ model B d r (P i (s i))) (lit 2*unit (U B d r))

def Correct (B : ℤ) (d r : ℕ) (P : Basis) :=
  ∀ (i : Fin 4) (k : Fin 3), valid B d r i.val k.val (P i k)

instance {P : Basis} : Decidable (Correct B d r P) := by unfold Correct;infer_instance

def Ready (B : ℤ) (d r : ℕ) (P : Basis) (s : Layout) :=
  ∃ a c L, Proof B d r a (vector B d r P s) c L

def Full (B : ℤ) (d r : ℕ) :=
  ∃ P, Correct B d r P ∧ ∀ s, Ready B d r P s

theorem exclude (p : Zone B d r u z) (g : Full B d r) (s : Layout) (x : Fin 4 → ℤ)
    (h : ∀ i, 0 ≤ x i)
    (t : ∀ i, equation i.val (s i).val u z (2*u*(x i:ℝ))=0) : False := by
  obtain ⟨P,e,y⟩ := g
  obtain ⟨a,c,L,w⟩ := y s
  let f := extend (fun i ↦ value (anchor (P i (s i))) u z) (2*u)
  apply forbid (f:=f) p w _ (extend x 1)
  · intro j
    unfold f extend
    split
    · rename_i v
      let i : Fin 4 := ⟨j.val,v⟩
      have z₀ := p.bound.1
      have x₀ := h i
      exact accuracy p (e i (s i)) (by positivity) (by positivity) (t i)
    have z₀ := p.bound.1
    have z₁ := p.bound.2.1.trans p.bound.2.2.1
    have b : (0:ℝ) ≤ B := by exact_mod_cast (show 0≤B by have := p.prime;omega)
    have i := p.pos
    rw [Int.cast_one,mul_one,sub_self,abs_zero,abs_of_pos (by positivity : 0<2*u)]
    exact ⟨by linarith,by linarith,by positivity⟩
  intro j
  unfold f vector extend
  split
  · exact test_poly _ _
  have b := product (scalar (atPair B d r u z) 2) (vertical (atPair B d r u z))
  rw [Int.cast_ofNat] at b
  exact b

def layout (a b c d : Fin 3) : Layout := fun i ↦
  if i.val=0 then a else if i.val=1 then b else if i.val=2 then c else d

theorem cover {P : Basis} (w : Correct B d r P)
    (h : ∀ a b c t : Fin 3, Ready B d r P (layout a b c t)) : Full B d r := by
  refine ⟨P,w,?_⟩
  intro s
  have v : s=layout (s 0) (s 1) (s 2) (s 3) := by
    funext i
    rcases i with ⟨i,t⟩
    change i < 4 at t
    interval_cases i <;> rfl
  exact v.symm ▸ h (s 0) (s 1) (s 2) (s 3)

end
end A366724.Brace
#print axioms A366724.Brace.exclude
#print axioms A366724.Brace.cover
