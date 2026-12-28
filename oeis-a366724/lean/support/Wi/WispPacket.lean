import WispSwap

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

variable {ι : Type} [Fintype ι]

structure Family (f g l r : Poly) (x y u v : ι → ℂ → ℂ) : Prop where
  size : Sizes f g
  short : ∀ i, Stream f g l r (x i) (y i) (u i) (v i)
  sep : Function.Injective (fun i ↦ x i 0) ∨ Function.Injective (fun i ↦ y i 0)

def total (p : Poly) (x y : ι → ℂ → ℂ) : ℕ∞ :=
  ∑ i, analyticOrderAt (line p (x i) (y i)) 0

def weight (p : Poly) (n : ℕ) := 8*dx p*dy p+(4+2*n)*(dx p+dy p)

variable {x y u v : ι → ℂ → ℂ} {f g l r p : Poly}

theorem bill_fixed {k : ℕ}
    (h : ∀ i, analyticOrderAt (line p (x i) (y i)) 0 ≤ (k:ℕ∞)) :
    total p x y ≤ ((Fintype.card ι*k:ℕ):ℕ∞) := by
  unfold total
  apply le_trans (Finset.sum_le_sum (fun i _ ↦ h i))
  simp [nsmul_eq_mul]

theorem bill_sep {t : Polynomial ℚ} {z : ι → ℂ} (i : Function.Injective z)
    (h : ∀ j, analyticOrderAt (line p (x j) (y j)) 0 ≤ ((2*rootsAt t (z j)+1:ℕ):ℕ∞)) :
    total p x y ≤ ((2*t.natDegree+Fintype.card ι:ℕ):ℕ∞) := by
  unfold total
  apply le_trans (Finset.sum_le_sum (fun j _ ↦ h j))
  rw [← Nat.cast_sum,ENat.natCast_le_natCast,Finset.sum_add_distrib,← Finset.mul_sum]
  simpa using Nat.add_le_add_right (Nat.mul_le_mul_left 2 (mass z t i)) (Fintype.card ι)

theorem prime_budget (s : Family f g l r x y u v) (k : Prime p)
    (n : 0 < dx p → 0 < dy p → ¬p ∣ cross p f g) :
    total p x y ≤ (weight p (Fintype.card ι):ℕ∞) := by
  rcases Nat.eq_zero_or_pos (dx p) with e|e
  · apply le_trans (bill_fixed (p:=p) (x:=x) (y:=y) (k:=2*dy p)
      fun i ↦ horizontal _ (s.short i).yy k.ne_zero e)
    rw [ENat.natCast_le_natCast,weight,e]
    nlinarith
  rcases Nat.eq_zero_or_pos (dy p) with a|a
  · apply le_trans (bill_fixed (p:=p) (x:=x) (y:=y) (k:=2*dx p)
      fun i ↦ vertical _ (s.short i).xx k.ne_zero a)
    rw [ENat.natCast_le_natCast,weight,a]
    nlinarith
  have bound (t : Polynomial ℚ)
      (d : t.natDegree ≤ 4*dx p*dy p+2*dx p+2*dy p) :
      ((2*t.natDegree+Fintype.card ι:ℕ):ℕ∞) ≤ (weight p (Fintype.card ι):ℕ∞) := by
    rw [ENat.natCast_le_natCast,weight]
    linarith only [d,Nat.le_mul_of_pos_right (Fintype.card ι) e,
      Nat.zero_le (Fintype.card ι*dy p)]
  rcases s.sep with i|i
  · obtain ⟨t,z,d,_,_,q⟩ := cross_elim s.size e a k.irreducible (n e a)
    exact (bill_sep (x:=x) (y:=y) i (fun j ↦ one (s.short j) q z)).trans (bound t d)
  obtain ⟨t,z,d,_,_,q⟩ := remove_right s.size e a k.irreducible (n e a)
  exact (bill_sep (x:=x) (y:=y) i (fun j ↦ other (s.short j) q z)).trans (bound t d)

end
end A366724.Wisp
#print axioms A366724.Wisp.bill_fixed
#print axioms A366724.Wisp.bill_sep
#print axioms A366724.Wisp.prime_budget
