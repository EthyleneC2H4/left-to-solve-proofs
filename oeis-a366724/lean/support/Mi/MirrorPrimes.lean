import MirrorMeet
namespace A366724.Mirror
open A366724.Fiber
open Finset
variable {n k b a w : ℕ}

theorem gcd_product (a : ℕ) (P : Fin k → ℕ) (s : Finset (Fin k)) :
    a.gcd (∏ i ∈ s, P i) ∣ ∏ i ∈ s, a.gcd (P i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s h ih =>
    rw [prod_insert h,prod_insert h]
    exact (gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul (dvd_refl _) ih)

theorem small_gcd (pa : 0 < a) (P : Fin k → ℕ) (d : ℕ)
    (r : ∀ i, a.gcd (P i) ≤ d) :
    a.gcd (∏ i, P i) ≤ d^k := by
  have u : 0 < ∏ i, a.gcd (P i) := Finset.prod_pos fun i _ ↦ Nat.gcd_pos_of_pos_left _ pa
  have v := Nat.le_of_dvd u (gcd_product a P univ)
  have w : (∏ i, a.gcd (P i)) ≤ ∏ _i : Fin k, d := Finset.prod_le_prod'
    fun i _ ↦ r i
  simpa using v.trans w

theorem avoid (p e : Fin k → ℕ) (pr : ∀ j, (p j).Prime) (f : Fin (k+1) → ℕ)
    (fp : ∀ i, 0 < f i) (d : ℕ)
    (pair : ∀ i j, i ≠ j → (f i).gcd (f j) ≤ d) :
    ∃ i, (f i).gcd (∏ j, p j^e j) ≤ d^k := by
  suffices ∃ i, ∀ j, (f i).gcd (p j^e j) ≤ d by
    obtain ⟨i,hi⟩ := this
    exact ⟨i,small_gcd (fp i) (fun j ↦ p j^e j) d hi⟩
  by_contra! no
  choose g hg using no
  obtain ⟨i,j,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt g (by simp)
  have x := hg i
  rw [eq] at x
  exact (share (i:=e (g j)) (pr (g j)) (fp i) (pair i j ne)).elim x.not_ge (hg j).not_ge

theorem many_powers (p e : Fin k → ℕ) (pr : ∀ j, (p j).Prime)
    (f : Fin (k+1) → ℕ) (d : ℕ) (pair : ∀ i j, i ≠ j → (f i).gcd (f j) ≤ d)
    (big : ∀ i, b^5 < (f i)^22) (sub : ∀ i, f i ∣ n)
    (bp : 0 < b) (dp : 0 < d) (cap : (d^k)^198 ≤ b)
    (wp : 0 < w) (part : n ∣ (∏ j, p j^e j)*w) : b^2 < w^9 := by
  have fp (i) : 0 < f i := by
    have h := big i
    by_contra! z
    rw [show f i=0 by omega,zero_pow (by decide : 22 ≠ 0)] at h
    omega
  obtain ⟨i,hi⟩ := avoid p e pr f fp d pair
  exact cofactor_line (p:=∏ j, p j^e j) (i:=1) bp (pow_pos dp _) wp cap (big i)
    (by rw [pow_one];exact (sub i).trans part) (by rwa [pow_one])

end A366724.Mirror
#print axioms A366724.Mirror.many_powers
