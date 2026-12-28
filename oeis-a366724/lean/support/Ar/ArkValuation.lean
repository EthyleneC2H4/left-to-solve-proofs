import ArkScalar

namespace A366724.Ark
variable {p n : ℕ} [Fact p.Prime] {t z w : ℤ}

theorem strip_factor {a b c : ℤ} (v : a ≠ 0) (h : a*b ∣ a*c) : b ∣ c := by
  obtain ⟨w,e⟩ := h
  exact ⟨w,mul_left_cancel₀ v (by rw [e,mul_assoc])⟩

theorem unit_dvd (h : (t:ZMod p) ≠ 0) (u : (p:ℤ) ∣ t*z) : (p:ℤ) ∣ z := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd,Int.cast_mul] at u
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp ((mul_eq_zero.mp u).resolve_left h)

theorem twice_dvd (h : (t:ZMod p) ≠ 0) (u : (p:ℤ)^2 ∣ t*z) : (p:ℤ)^2 ∣ z := by
  obtain ⟨j,rfl⟩ := unit_dvd h ((dvd_pow_self _ (by decide : 2 ≠ 0)).trans u)
  rw [pow_two,mul_left_comm t] at u
  have b : (p:ℤ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  rw [pow_two]
  exact mul_dvd_mul_left _ (unit_dvd h (strip_factor b u))

theorem one_step (h : (t:ZMod p) ≠ 0) (u : (p:ℤ)^2 ∣ t*z-w^2)
    (b : (p:ℤ) ∣ z) : (p:ℤ) ∣ w ∧ (p:ℤ)^2 ∣ z := by
  have d : (p:ℤ) ∣ w^2 :=
    (dvd_sub_right (dvd_mul_of_dvd_right b t)).mp ((dvd_pow_self _ (by decide : 2 ≠ 0)).trans u)
  have y := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr d
  rw [Int.cast_pow] at y
  have r := (ZMod.intCast_zmod_eq_zero_iff_dvd w p).mp (eq_zero_of_pow_eq_zero y)
  exact ⟨r,twice_dvd h ((dvd_sub_left (pow_dvd_pow_of_dvd r 2)).mp u)⟩

def no_one (p : ℕ) (z : ℤ) := decide (z%p ≠ 0 ∨ z%(p:ℤ)^2=0)

theorem level (h : (t:ZMod p) ≠ 0) (u : ∃ v : ℤ, (p:ℤ)^2 ∣ t*z-v^2) :
    no_one p z=true := by
  obtain ⟨v,l⟩ := u
  rw [no_one,decide_eq_true_eq]
  by_cases a : z%p=0
  · right
    exact Int.emod_eq_zero_of_dvd (one_step h l (Int.dvd_of_emod_eq_zero a)).2
  exact .inl a

def acceptedUnit (p : ℕ) (z : ℤ) := decide (z%p ≠ 1 ∧ (p=3 ∨ z%p ≠ 4))
def descent (p : ℕ) : ℕ → ℤ → Bool
  | 0,x => acceptedUnit p x
  | j+1,x => if x%p=0 then decide (x%(p:ℤ)^2=0) && descent p j (x/(p:ℤ)^2)
    else acceptedUnit p x

theorem scalar_descent (h : (t:ZMod p) ≠ 0)
    (fz : ∀ v y : ℤ, (p:ℤ) ∣ t*v-y^2 → acceptedUnit p v=true)
    (u : (p:ℤ)^(2*n+1) ∣ t*z-w^2) : descent p n z=true := by
  induction n generalizing z w with
  | zero =>
    rw [descent]
    exact fz _ w ((dvd_pow_self _ (by decide : 2*0+1 ≠ 0)).trans u)
  | succ n ih =>
    rw [descent]
    split
    · next d =>
      have j := one_step h ((pow_dvd_pow _ (by omega : 2 ≤ 2*(n+1)+1)).trans u) (Int.dvd_of_emod_eq_zero d)
      obtain ⟨⟨y,rfl⟩,k,l⟩ := j
      have b : (p:ℤ)^2 ≠ 0 := pow_ne_zero _ (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
      rw [l,Int.emod_eq_zero_of_dvd (dvd_mul_right _ _),decide_eq_true rfl,Bool.true_and,
        Int.mul_ediv_cancel_left _ b]
      apply ih (w:=y)
      rw [l,show 2*(n+1)+1=2+(2*n+1) by omega,pow_add,
        show t*((p:ℤ)^2*k)-(p*y)^2=(p:ℤ)^2*(t*k-y^2) by ring] at u
      exact strip_factor b u
    exact fz _ w ((dvd_pow_self _ (by omega : 2*(n+1)+1 ≠ 0)).trans u)

end A366724.Ark
#print axioms A366724.Ark.scalar_descent
