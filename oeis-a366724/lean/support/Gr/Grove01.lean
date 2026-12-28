import LiltReady

/- LiltModels -/
section
namespace A366724.Copse
open A366724.Lilt
open Filter
open scoped Topology
noncomputable section

structure Data where
  q : ℤ
  a : ℤ
  b : ℤ
  c : ℤ

def rowan : Data := ⟨85,-1,-52075000,-101963027924⟩
def briar : Data := ⟨110,-1,-126217560,-1043829712404⟩

def Data.A (f : Data) : ℚ := f.a/(f.q:ℚ)^2
def Data.B (f : Data) : ℚ := f.b/(f.q:ℚ)^4
def Data.C (f : Data) : ℚ := f.c/(f.q:ℚ)^6
def Data.chosen (f : Data) := f=rowan ∨ f=briar

theorem elliptic {f : Data} (h : f.chosen) : (model f.A f.B f.C).IsElliptic := by
  constructor
  rw [isUnit_iff_ne_zero]
  rcases h with rfl|rfl <;>
    norm_num [model,Data.A,Data.B,Data.C,rowan,briar,WeierstrassCurve.Δ,WeierstrassCurve.b₂,
      WeierstrassCurve.b₄,WeierstrassCurve.b₆,WeierstrassCurve.b₈]

theorem parameters {f : Data} (h : f.chosen) :
    |f.A| ≤ 1/100 ∧ -1 ≤ f.B ∧ f.B ≤ -1/20 ∧ -1 ≤ f.C ∧ f.C ≤ -1/4 ∧
    f.B^2-4*f.A*f.C ≥ 0 ∧ f.A+f.B+f.C ≤ -1 := by
  rcases h with rfl|rfl <;> norm_num [Data.A,Data.B,Data.C,rowan,briar,abs_of_neg,abs_of_pos]

open Orchid

theorem both {f : Data} (h : f.chosen) :
    ∃ x w : ℂ → ℂ, Seed f.A f.B f.C x w ∧
      ∀ m n d e : ℕ, m.Coprime n → 0 < m → 0 < n → 0 < d → 0 < e →
        (d < m^2 ∨ e < n^2) → ∀ p : Poly, p ≠ 0 → dx p ≤ d → dy p ≤ e →
        ∃ i ≤ 17*d*e, iteratedDeriv i (line p (samples x n) (samples x m)) 0 ≠ 0 := by
  let := elliptic h
  obtain ⟨x,w,v⟩ := origin f.A f.B f.C
  refine ⟨x,w,v,?_⟩
  intro m n d e co mp np dp ep k q nz b c
  exact finite_order v co mp np dp ep k nz b c

end
end A366724.Copse
#check @A366724.Copse.both
#print axioms A366724.Copse.elliptic
#print axioms A366724.Copse.parameters
#print axioms A366724.Copse.both
end
