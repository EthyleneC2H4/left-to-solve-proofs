import AxisRoots
namespace A366724.PellPoint
open A366724.Fiber
variable {p b c : ℕ}

theorem base_cases (hp : p.Prime) (d : p ∣ base) :
    p=5 ∨ p=7 ∨ p=71 ∨ p=227 ∨ p=29567 := by
  rw [show base=5*(7*(71*(227*29567))) by decide] at d
  simp only [hp.dvd_mul, Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 5),
    Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 7),
    Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 71),
    Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 227),
    Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 29567)] at d
  exact d

theorem prime_support (h : Candidate b c) (hp : p.Prime) (d : p ∣ axis b c) :
    p=5 ∨ p=227 ∨ support p := by
  by_cases e : p ∣ base
  · rcases base_cases hp e with (rfl|rfl|rfl|rfl|rfl)
    · exact .inl rfl
    · exact .inr (.inr ⟨3,2,by decide +kernel,by decide +kernel⟩)
    · exact .inr (.inr ⟨12,25,by decide +kernel,by decide +kernel⟩)
    · exact .inr (.inl rfl)
    · exact .inr (.inr ⟨6420,3140,by decide +kernel,by decide +kernel⟩)
  exact .inr (.inr (splits h d (hp.coprime_iff_not_dvd.mpr e).symm))

def inert (p : ℕ) := ∀ z : ZMod p, z^2≠2

set_option maxHeartbeats 1500000 in
theorem exceptions (q : p=5 ∨ p=227) : inert p := by
  rcases q with (rfl|rfl)
  · have t : ∀ a : Fin 5, (a.val:ZMod 5)^2≠2 := by decide +kernel
    intro z
    simpa using t ⟨z.val,z.val_lt⟩
  · have t : ∀ a : Fin 227, (a.val:ZMod 227)^2≠2 := by decide +kernel
    intro z
    simpa using t ⟨z.val,z.val_lt⟩

end A366724.PellPoint
#print axioms A366724.PellPoint.prime_support
#print axioms A366724.PellPoint.exceptions
