import RindSteps
import LiltModels

namespace A366724.Rind
open Finset
noncomputable section
def den : ℕ := 8916100448256000000

theorem den_bounds : 1 ≤ den ∧ den ≤ 2^64 := by decide +kernel

def cleared (a : ℚ) := ∃ r : ℤ, (den:ℚ)*a=r ∧ |r| ≤ (den:ℤ)

theorem placed {a : ℚ} (p : cleared a) (z : Basis) : Stamp z ((den:ℂ)*a) den := by
  obtain ⟨r,e,h⟩ := p
  have t := congrArg (fun b : ℚ ↦ (b:ℂ)) e
  push_cast at t
  rw [t]
  exact (Stamp.int z r).mono (by exact_mod_cast h)

structure Model (a b c : ℚ) : Prop where
  a0 : cleared a
  b0 : cleared b
  c0 : cleared c

theorem model {f : Lilt.Data} (h : f.chosen) : Model f.A f.B f.C := by
  rcases h with rfl|rfl
  · refine ⟨⟨43535646720000000,?_⟩,⟨-5265500421888000000,?_⟩,
      ⟨-8430953805207000000,?_⟩⟩ <;>
      norm_num [den,Lilt.Data.A,Lilt.Data.B,Lilt.Data.C,Lilt.bay,abs_of_neg,abs_of_pos]
  refine ⟨⟨-3302259425280000,?_⟩,⟨-469380708591206400,?_⟩,
    ⟨-8835301860257562624,?_⟩⟩ <;>
    norm_num [den,Lilt.Data.A,Lilt.Data.B,Lilt.Data.C,Lilt.vale,abs_of_neg,abs_of_pos]

def rate (K : ℕ) (B : ℝ) := (10:ℝ)*den*B*((K:ℝ)+1)^3

theorem rate_pos (K : ℕ) {B : ℝ} (e : 0 ≤ B) : 0 ≤ rate K B := by
  unfold rate
  positivity

end
end A366724.Rind
#print axioms A366724.Rind.placed
#print axioms A366724.Rind.model
