import FiberPair
import Basis10k
namespace A366724.Fiber
open OMA.R_oeis_a366724_R2
variable {b c : ℕ}

def poly (n : ℕ) : ℤ :=
  ((n : ℤ)-1)*((n : ℤ)^3+3*(n:ℤ)^2-10*n+72)

def Y (b : ℕ) := Nat.sqrt (Nat.sqrt (2*(2*b+1)^4))

theorem between (x : ℕ) :
    let y := Nat.sqrt (Nat.sqrt (2*x^4))
    y^4 ≤ 2*x^4 ∧ 2*x^4 < (y+1)^4 := by
  intro y
  constructor
  · rw [show y^4=(y^2)^2 by rw [← pow_mul],← Nat.le_sqrt',← Nat.le_sqrt']
  rw [show (y+1)^4=((y+1)^2)^2 by rw [← pow_mul],← Nat.sqrt_lt',← Nat.sqrt_lt']
  exact Nat.lt_succ_self _

theorem brackets (b : ℕ) :
    1189207115001*(2*b+1) ≤ 10^12*(Y b+1) ∧
    10^12*Y b ≤ 1189207115003*(2*b+1) := by
  have q : Y b^4 ≤ 2*(2*b+1)^4 ∧ 2*(2*b+1)^4 < (Y b+1)^4 := between _
  have r := Nat.mul_le_mul_right ((2*b+1)^4)
    (by decide +kernel : (1189207115001:ℕ)^4 ≤ (10^12)^4*2)
  have s := Nat.mul_le_mul_right ((2*b+1)^4)
    (by decide +kernel : (10^12:ℕ)^4*2 ≤ 1189207115003^4)
  constructor
  · by_contra! h
    have z := Nat.pow_lt_pow_left h (by decide : 4 ≠ 0)
    rw [mul_pow,mul_pow] at z
    exact z.not_ge (r.trans (by rw [mul_assoc]; exact Nat.mul_le_mul_left _ q.2.le))
  by_contra! h
  have z := Nat.pow_lt_pow_left h (by decide : 4 ≠ 0)
  rw [mul_pow,mul_pow] at z
  exact z.not_ge (le_trans (Nat.mul_le_mul_left _ q.1) (by rwa [mul_assoc] at s))

theorem cone_of_root (big : 10^9990 < b) (y : Y b=2*c+1) : Cone b c := by
  obtain ⟨lo,hi⟩ := brackets b
  have size : 10^40 < b := lt_of_le_of_lt (by decide +kernel : (10:ℕ)^40 ≤ 10^9990) big
  rw [y] at lo hi
  constructor
  · unfold M;exact_mod_cast size.le
  · unfold lft denom;norm_num at lo hi size ⊢;omega
  · unfold rgt denom;norm_num at lo hi size ⊢;omega

theorem candidate (hb : 10 ≤ b) (odd : Y b%2=1)
    (eq : 24+poly (Y b/2) = 2*poly b) : Candidate b (Y b/2) := by
  have bound : 10^10000 < 2*b+1 := by
    by_contra! low
    exact QuarticBand.exclude b hb low odd eq
  have big : 10^9990 < b := by
    by_contra! bad
    have t := Nat.add_le_add_right (Nat.mul_le_mul_left 2 bad) 1
    exact bound.not_ge (t.trans (by decide +kernel))
  refine ⟨big,cone_of_root big (by omega),?_⟩
  unfold Equation rhs
  unfold poly at eq
  linear_combination eq

theorem root_condition (hb : 10 ≤ b) (odd : Y b%2=1)
    (eq : 24+poly (Y b/2)=2*poly b) :
    let g := b.gcd (Y b/2+1)
    let h := b.gcd (Y b/2+6)
    b^5 < g^22 ∧ g^22 < b^6 ∧ b^5 < h^22 ∧ h^22 < b^6 ∧ g.gcd h ∣ 5 :=
  pair (candidate hb odd eq)
end A366724.Fiber
#check @A366724.Fiber.root_condition
#print axioms A366724.Fiber.root_condition
