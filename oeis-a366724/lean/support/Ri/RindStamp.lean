import RindLow

namespace A366724.Rind
open Finset
noncomputable section

open scoped Topology

def Stamp (z : Basis) (c : ℂ) (H : ℝ) := ∃ r : ℝ, c=r ∧ Cost z r H

variable {z : Basis} {p q : ℂ} {H K : ℝ}

theorem Stamp.pos (h : Stamp z p H) : 0 ≤ H := by
  obtain ⟨_,_,t⟩ := h
  exact t.bound

theorem Stamp.mono (h : Stamp z p H) (b : H ≤ K) : Stamp z p K := by
  obtain ⟨x,e,l⟩ := h
  exact ⟨x,e,l.weak b⟩

theorem Stamp.plus (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p+q) (H+K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_add _ _).symm,l.plus k⟩

theorem Stamp.diff (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p-q) (H+K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_sub _ _).symm,l.diff k⟩

theorem Stamp.times (h : Stamp z p H) (g : Stamp z q K) : Stamp z (p*q) (H*K) := by
  obtain ⟨x,rfl,l⟩ := h
  obtain ⟨y,rfl,k⟩ := g
  exact ⟨_,(Complex.ofReal_mul _ _).symm,l.times k⟩

theorem Stamp.power (h : Stamp z p H) (n : ℕ) : Stamp z (p^n) (H^n) := by
  obtain ⟨x,rfl,l⟩ := h
  exact ⟨_,(Complex.ofReal_pow _ _).symm,l.pow n⟩

theorem Stamp.sum {ι : Type} [DecidableEq ι] {s : Finset ι} {f : ι → ℂ} {g : ι → ℝ}
    (h : ∀ i ∈ s, Stamp z (f i) (g i)) : Stamp z (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  induction s using Finset.induction_on with
  | empty =>
    simp only [sum_empty]
    exact ⟨0,Complex.ofReal_zero.symm,free_zero _⟩
  | @insert a s e ih =>
    rw [sum_insert e,sum_insert e]
    exact (h a (mem_insert_self _ _)).plus (ih (fun i r ↦ h i (mem_insert_of_mem r)))

theorem Stamp.times_nat (h : Stamp z p H) (n : ℕ) : Stamp z (n*p) (n*H) := by
  obtain ⟨x,rfl,l⟩ := h
  exact ⟨n*x,by simp,l.times_nat n⟩

theorem Stamp.natural (z : Basis) (n : ℕ) : Stamp z n n :=
  ⟨n,by simp,by simpa using integer z n⟩

theorem Stamp.int (z : Basis) (n : ℤ) : Stamp z n |(n:ℝ)| :=
  ⟨n,by simp,integer z n⟩

theorem Stamp.small (e : z 0=1) (h : Stamp z p H) : ‖p‖ ≤ H := by
  obtain ⟨u,rfl,k⟩ := h
  rw [Complex.norm_real,Real.norm_eq_abs]
  exact k.size e

theorem Stamp.integral (h : Stamp ground p H) : ∃ n : ℤ, p=n := by
  obtain ⟨u,rfl,k⟩ := h
  obtain ⟨n,rfl⟩ := k.whole
  exact ⟨n,by simp⟩

theorem Stamp.lower (e : z 0=1) (s : 1 ≤ H) (h : Stamp z p H)
    (n : p ≠ 0) : 1 ≤ ‖p‖ * (2^25*H^6) := by
  obtain ⟨t,rfl,g⟩ := h
  rw [Complex.norm_real,Real.norm_eq_abs]
  exact g.gap e s (by exact_mod_cast n)

end
end A366724.Rind
#print axioms A366724.Rind.Stamp.times
#print axioms A366724.Rind.Stamp.sum
#print axioms A366724.Rind.Stamp.lower
