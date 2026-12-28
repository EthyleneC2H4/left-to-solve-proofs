import SecantRatios
namespace A366724.Secant
open A366724.Contact A366724.Quartic OMA.R_oeis_a366724_R2
variable {a m d k : ℕ}

structure Hard (a m d : ℕ) : Prop where
  large : 50000 < m+d
  balance : 183 ≤ d
  first : 0 < total a m d
  single : ∀ p i w : ℕ, p.Prime → 0 < w → total a m d ∣ p^i*w → 1042 ≤ w
  double : ∀ p q w : ℕ, p.Prime → q.Prime → 0 < w → total a m d ∣ p*q*w → 5 ≤ w
  triple : ∀ p q r w : ℕ, p.Prime → q.Prime → r.Prime →
    p ≠ q → p ≠ r → q ≠ r → 0 < w → total a m d ∣ p*q*r*w → 5 ≤ w
  both : ∀ p q i j : ℕ, p.Prime → q.Prime → total a m d ∣ p^i*q^j →
    (p ∣ common m d ∧ ¬q ∣ common m d) ∨ (q ∣ common m d ∧ ¬p ∣ common m d)
  mixed : ∀ p q i : ℕ, p.Prime → q.Prime → total a m d ∣ p^i*q →
    p ≠ q ∧ p ∣ common m d ∧ ¬q ∣ common m d ∧ a+(m+d) < 8*q
  cube : ∀ p q : ℕ, p.Prime → q.Prime → total a m d ∣ p^2*q →
    (d=m ∨ d=2*m) ∧ (m=p ∨ m=2*p) ∧ q > 6250
  divisor : Z a m d ∣ gap a m d ∧ 3*(a+(m+d))*common m d < Z a m d

theorem hard (e : Hit a m d) : Hard a m d := by
  have g := Filters.beyond e
  refine ⟨g,Solution.imbalance e,Solution.date_pos e,
    fun _ _ _ ↦ Solution.remove_one e,fun _ _ _ ↦ Solution.remove_two e,
    fun _ _ _ _ hp hq hr ↦ three hp hq hr e,?_,
    fun _ _ _ ↦ Solution.prime_times e,fun _ _ hp hq ↦ two_scales hp hq e,
    secant_div _ _ _,Solution.large e⟩
  intro p q i j hp hq z
  exact Solution.large_prime e hp hq (i:=i) (j:=j) (w:=1) (by decide)
    (by rwa [mul_one]) (by omega)

def Left : Prop :=
  ∀ d m a : ℕ, 0 < m → 1 ≤ a → a < 4*m*(m+d+m+1) →
    Hard a m d → inc a (m+d) ≠ inc (a+(m+d)) m

theorem iff_left : H2 ↔ Left := by
  constructor
  · intro h d m a hm ha r f
    exact reduce_starts h _ _ _ hm (by have := f.balance;omega) ha r
  intro h
  change FixedImbalance
  intro d m a _ hm _ ha r _ now
  apply lt_of_le_of_ne now
  intro z
  have e : Hit a m d := by
    refine ⟨ha,by omega,hm,?_⟩
    change P a+P (a+(m+d)+m)=2*P (a+(m+d))
    unfold inc at z
    linarith only [z]
  exact h d m a hm ha r (hard e) z.symm

theorem finish (a : H1) (b : Left) (c : H3) : type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main a (iff_left.mpr b) c

end A366724.Secant
#check @A366724.Secant.iff_left
#print axioms A366724.Secant.hard
#print axioms A366724.Secant.iff_left
#print axioms A366724.Secant.finish
