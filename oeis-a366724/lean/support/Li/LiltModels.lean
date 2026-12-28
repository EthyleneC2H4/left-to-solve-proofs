import LiltReady

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

structure Data where
  q : ℤ
  a : ℤ
  b : ℤ
  c : ℤ

def bay : Data := ⟨32,5,-619248,-1015316928⟩
def vale : Data := ⟨90,-3,-3453984,-526625028864⟩

def Data.A (f : Data) : ℚ := f.a/(f.q:ℚ)^2
def Data.B (f : Data) : ℚ := f.b/(f.q:ℚ)^4
def Data.C (f : Data) : ℚ := f.c/(f.q:ℚ)^6
def Data.chosen (f : Data) := f=bay ∨ f=vale

theorem elliptic {f : Data} (h : f.chosen) : (model f.A f.B f.C).IsElliptic := by
  constructor
  rw [isUnit_iff_ne_zero]
  rcases h with rfl|rfl <;>
    norm_num [model,Data.A,Data.B,Data.C,bay,vale,WeierstrassCurve.Δ,WeierstrassCurve.b₂,
      WeierstrassCurve.b₄,WeierstrassCurve.b₆,WeierstrassCurve.b₈]

theorem parameters {f : Data} (h : f.chosen) :
    |f.A| ≤ 1/100 ∧ -1 ≤ f.B ∧ f.B ≤ -1/20 ∧ -1 ≤ f.C ∧ f.C ≤ -9/10 ∧
    f.B^2-4*f.A*f.C ≥ 0 ∧ f.A+f.B+f.C ≤ -1 := by
  rcases h with rfl|rfl <;> norm_num [Data.A,Data.B,Data.C,bay,vale,abs_of_neg,abs_of_pos]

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
end A366724.Lilt
#check @A366724.Lilt.both
#print axioms A366724.Lilt.elliptic
#print axioms A366724.Lilt.parameters
#print axioms A366724.Lilt.both
