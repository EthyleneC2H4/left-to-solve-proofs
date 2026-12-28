import JointCore
namespace A366724.Joint

def trial (p a : ℕ) : ℕ → Bool
  | 0 => true
  | j+1 => decide (p%(a+j) ≠ 0) && trial p a j

def Range (p a b : ℕ) := ∀ i, a ≤ i → i < b → ¬ i ∣ p
variable {p a n b c : ℕ}

theorem from_trial (h : trial p a n=true) : Range p a (a+n) := by
  intro i y z e
  induction n with
  | zero => omega
  | succ n ih =>
    rw [trial,Bool.and_eq_true,decide_eq_true_eq] at h
    have u : i ≠ a+n := fun k ↦ h.1 (Nat.mod_eq_zero_of_dvd (k ▸ e))
    exact ih h.2 (by omega)

theorem glue (q : Range p a b) (r : Range p b c) : Range p a c := by
  intro i u v
  rcases lt_or_ge i b with w|w
  · exact q i u w
  exact r i w v

theorem certify (h : Range p 2 b) (f : b=p.sqrt+1) (s : 2 ≤ p) : p.Prime :=
  Nat.prime_def_le_sqrt.mpr ⟨s,fun j a e ↦ h j a (by omega)⟩

theorem avoid {p n r : ℕ} [Fact p.Prime] (L : List (ZMod p))
    (q : catalog L) (h : rejects p L r=true) (s : p-1 ∣ n*L.length) : ¬Model n r :=
  kill q s h

theorem also {p n r s : ℕ} [Fact p.Prime] (L : List (ZMod p))
    (q : catalog L) (h : rejects p L r=true) (e : s-1 ∣ n*2)
    (u : (p-1)*2 ∣ (s-1)*L.length) : ¬Model n r := by
  apply avoid L q h
  apply Nat.dvd_of_mul_dvd_mul_right (by decide : 0 < 2)
  exact u.trans ((mul_dvd_mul e (dvd_refl _)).trans (dvd_of_eq (by ring)))

end A366724.Joint
#print axioms A366724.Joint.certify
#print axioms A366724.Joint.also
