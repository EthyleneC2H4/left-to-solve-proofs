import FiberNorm39
namespace A366724.Fiber
open OMA.R_oeis_a366724_R2
variable {a b c i p q j m x : ℕ} {r : ℤ}

def primeResidual (b x : ℕ) :=
  ∀ p i m : ℕ, Nat.Prime p → 0 < m → x ∣ p^i*m → b^2 < m^9

def twoResidual (b : ℕ) :=
  ∀ p q i j m : ℕ, Nat.Prime p → Nat.Prime q → 0 < m → b ∣ p^i*q^j*m → b^2 < m^9

theorem Candidate.shifted (h : Candidate b c) (ha : a=1 ∨ a=6)
    (lo : -1 ≤ r) (hi : r ≤ 10^47) (eq : (x:ℤ)=c+a+r*b) : primeResidual b x := by
  have cap : (164+r*partC a).natAbs ≤ 10^50 := by
    rcases ha with rfl|rfl <;> norm_num [partC,other] <;> omega
  have bound := (Nat.pow_le_pow_left cap 198).trans
    ((by decide +kernel : ((10:ℕ)^50)^198 ≤ 10^9990).trans h.large.le)
  exact fun _ _ _ hp mp d ↦ line_residue h ha eq lo bound hp mp d

theorem four_values (h : Candidate b c) :
    primeResidual b (c+1) ∧ primeResidual b (c+6) ∧
    primeResidual b (c-b+1) ∧ primeResidual b (c-b+6) := by
  have := h.growth
  exact ⟨h.shifted (Or.inl rfl) (show (-1:ℤ) ≤ 0 by decide) (by decide) (by omega),
    h.shifted (Or.inr rfl) (show (-1:ℤ) ≤ 0 by decide) (by decide) (by omega),
    h.shifted (Or.inl rfl) (r:= -1) le_rfl (by decide) (by omega),
    h.shifted (Or.inr rfl) (r:= -1) le_rfl (by decide) (by omega)⟩

theorem two_power_case (hb : 10 ≤ b) (odd : Y b%2=1)
    (hp : Nat.Prime p) (hq : Nat.Prime q) (h : b ∣ p^i*q^j) :
    24+poly (Y b/2) ≠ 2*poly b := by
  apply large_primary_excluded hb odd hp hq (i:=i) (j:=j) (m:=1) (by decide)
  · rwa [mul_one]
  · rw [one_pow];exact one_le_pow₀ (by omega)

structure Screen (b c : ℕ) : Prop where
  large : 10^10000 < 2*b+1
  lower : 1189207115*b ≤ 10^9*c
  upper : 10^9*c ≤ 1189207116*b
  split : Split b (b.gcd (c+1)) (b.gcd (c+6)) (b.gcd (quad c))
  primary : ∀ p i m : ℕ, Nat.Prime p → 0 < m → b ∣ p^i*m → b^4 < m^9
  two : twoResidual b
  norm : ∃ t, t ∣ b ∧ b^10 < t^22 ∧ t ∣ (2*c-5)^2+39
  avoid : ∀ u m : ℕ, Avoid u → 0 < m → b ∣ u*m → b^5 < m^11
  lines : ∀ a : ℕ, a=1 ∨ a=6 → ∀ x : ℕ, ∀ r : ℤ, -1 ≤ r → r ≤ 10^47 →
    (x:ℤ)=c+a+r*b → primeResidual b x

theorem screen_of (hb : 10 ≤ b) (odd : Y b%2=1)
    (eq : 24+poly (Y b/2)=2*poly b) : Screen b (Y b/2) := by
  have h := candidate hb odd eq
  have c := h.cone
  obtain ⟨_,lo,hi⟩ := c
  unfold lft denom at lo
  unfold rgt denom at hi
  have ex := factorization h
  exact ⟨lt_of_not_ge fun bad ↦ QuarticBand.exclude b hb bad odd eq,
    by exact_mod_cast lo,by exact_mod_cast hi,ex,
    fun _ _ _ hp mp d ↦ ex.one h.large hp mp d,
    fun _ _ _ _ _ hp hq mp d ↦ ex.powers h.large hp hq mp d,h.normFactor,
    fun _ _ av mp d ↦ h.outside av mp d,
    fun _ ha _ _ rl ru e ↦ h.shifted ha rl ru e⟩

def Left : Prop := ∀ b : ℕ, 10 ≤ b → Y b%2=1 →
    Screen b (Y b/2) → 24+poly (Y b/2) ≠ 2*poly b

theorem exact_H1 : H1 ↔ Left := by
  change (∀ b : ℕ, 10 ≤ b → Y b%2=1 → 24+poly (Y b/2) ≠ 2*poly b) ↔ Left
  constructor
  · exact fun h b hb y _ ↦ h b hb y
  exact fun h b hb y e ↦ h b hb y (screen_of hb y e) e

theorem finish (g : Left) (h : H2) (p : H3) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main (exact_H1.mpr g) h p
end A366724.Fiber
#check @A366724.Fiber.two_power_case
#check @A366724.Fiber.screen_of
#check @A366724.Fiber.exact_H1
#check @A366724.Fiber.finish
#print axioms A366724.Fiber.exact_H1
#print axioms A366724.Fiber.four_values
#print axioms A366724.Fiber.two_power_case
#print axioms A366724.Fiber.finish
