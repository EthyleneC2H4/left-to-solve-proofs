import WispPacket

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

def Rooted (p : Poly) := ∀ q, Prime q → q ∣ p → aevalAeval (0:ℂ) 0 q=0
def Test (p f g : Poly) := ∀ q, Prime q → q ∣ p → 0 < dx q → 0 < dy q →
    ¬q ∣ cross q f g

theorem weight_add (j : ℕ) {p q : Poly} (u : p ≠ 0) (v : q ≠ 0) :
    weight p j+weight q j ≤ weight (p*q) j := by
  unfold weight
  rw [dx_mul u v,show dy (p*q)=dy p+dy q from natDegree_mul u v]
  linarith only [Nat.zero_le (dx p*dy q),Nat.zero_le (dx q*dy p)]

variable {ι : Type} [Fintype ι] {x y u v : ι → ℂ → ℂ} {f g l r : Poly}

theorem count (s : Family f g l r x y u v) (p : Poly) (hp : p ≠ 0) (h : Test p f g) :
    total p x y ≤ (weight p (Fintype.card ι):ℕ∞) := by
  induction p using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ => exact (hp rfl).elim
  | h₂ q k =>
    have e (i : ι) : analyticOrderAt (line q (x i) (y i)) 0=0 :=
      analyticOrderAt_eq_zero.mpr (Or.inr (k.map (aevalAeval (x i 0) (y i 0))).ne_zero)
    simp [total,e]
  | h₃ q t n k ih =>
    have e := prime_budget s k (h t k (dvd_mul_right _ _))
    have b : Test q f g := fun d j w ↦ h d j (dvd_mul_of_dvd_right w _)
    have m (i : ι) := analyticOrderAt_mul (regular t (s.short i).xx.reg (s.short i).yy.reg)
      (regular q (s.short i).xx.reg (s.short i).yy.reg)
    have z : total (t*q) x y=total t x y+total q x y := by
      simp only [total,line_mul,m,Finset.sum_add_distrib]
    rw [z]
    apply (add_le_add e (ih n b)).trans
    rw [← ENat.natCast_add,ENat.natCast_le_natCast]
    exact weight_add _ k.ne_zero n

theorem spread {p : Poly} {d e j : ℕ} (w : dx p ≤ d) (z : dy p ≤ e)
    (a : j+2 ≤ d) (b : j+2 ≤ e) : weight p j ≤ 12*d*e := by
  unfold weight
  have m := Nat.mul_le_mul w z
  have l := Nat.mul_le_mul a z
  have r := Nat.mul_le_mul w b
  linarith only [l,m,r]

theorem spare (s : Family f g l r x y u v) {p : Poly} (hp : p ≠ 0) (h : Test p f g)
    {d e n : ℕ} (w : dx p ≤ d) (z : dy p ≤ e)
    (a : Fintype.card ι+2 ≤ d) (b : Fintype.card ι+2 ≤ e)
    (many : 12*d*e < Fintype.card ι*n) :
    ∃ i : ι, ∃ j < n, iteratedDeriv j (line p (x i) (y i)) 0 ≠ 0 := by
  by_contra! l
  have low : ((Fintype.card ι*n:ℕ):ℕ∞) ≤ total p x y := by
    have m (i : ι) : (n:ℕ∞) ≤ analyticOrderAt (line p (x i) (y i)) 0 :=
      (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero
        (regular p (s.short i).xx.reg (s.short i).yy.reg)).mpr (l i)
    have v := Finset.sum_le_sum (s:=Finset.univ) (fun i _ ↦ m i)
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Nat.cast_mul,total] using v
  have j := ENat.natCast_le_natCast.mp (low.trans (count s p hp h))
  exact many.not_ge (j.trans (spread w z a b))

end
end A366724.Wisp
#print axioms A366724.Wisp.weight_add
#print axioms A366724.Wisp.count
#print axioms A366724.Wisp.spread
#print axioms A366724.Wisp.spare
