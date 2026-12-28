import MirrorFive
namespace A366724.Mirror
open A366724.Fiber
variable {b m t w : ℕ}

theorem all_large (h : Candidate b (b+m)) (e : t=m+2*b+1) :
    ∀ i, b^5 < (five m t i)^22 := by
  have hp : 10^40 ≤ b := (by decide +kernel : (10:ℕ)^40 ≤ 10^9990).trans h.large.le
  have bp : 0 < b := lt_of_lt_of_le (by positivity) hp
  have r := h.cone.cl
  unfold lft denom at r
  norm_num at r hp
  have mp : 6 ≤ m := by omega
  have a : b ≤ m^2 := by nlinarith only [mp,show b ≤ 6*m by omega]
  have k : b^5 < m^22 := by
    have s := Nat.pow_le_pow_left a 5
    rw [← pow_mul] at s
    exact s.trans_lt (Nat.pow_lt_pow_right (by omega) (by decide))
  obtain ⟨l,u,v,q⟩ := sizes h e
  have lift (x : ℕ) (z : b^8 < x^11) : b^5 < x^22 := by
    have xp : 0 < x := by
      by_contra! a
      rw [show x=0 by omega,zero_pow (by decide : 11≠0)] at z
      omega
    exact ((Nat.pow_le_pow_right bp (by decide)).trans_lt z).trans_le
      (Nat.pow_le_pow_right xp (by decide))
  intro i
  fin_cases i
  · exact k
  · exact l
  · exact lift _ u
  · exact v
  exact lift _ q

def mass (m : ℕ) := m*endpoint m*(endpoint m+5)
def sturdy (m : ℕ) := ∀ p e : Fin 4 → ℕ, (∀ j, (p j).Prime) → ∀ w, 0 < w →
    mass m ∣ (∏ j, p j^e j)*w → (start m)^2 < w^9

theorem must_carry (l : 10^9989 < m) (z : fast m=false) : sturdy m := by
  obtain ⟨h,k⟩ := unpack l z
  intro p e pr u pu q
  have g := h.large
  exact many_powers p e pr (five m (endpoint m)) 6912 (apart h rfl k)
    (all_large h rfl) (all_div _ _) (lt_trans (by positivity) g) (by decide)
    ((by decide +kernel : ((6912:ℕ)^4)^198 ≤ 10^9990).trans g.le) pu q

theorem four_primes (l : 10^9989 < m) (p e : Fin 4 → ℕ) (h : ∀ j, (p j).Prime)
    (z : mass m ∣ ∏ j, p j^e j) : fast m=true := by
  by_contra! u
  have r : fast m=false := by simpa using u
  have t := must_carry l r p e h 1 (by decide) (by rwa [mul_one])
  rw [one_pow] at t
  have k : 0 < (start m)^2 := pow_pos (lt_trans (by positivity) (unpack l r).1.large) _
  omega

end A366724.Mirror
#check @A366724.Mirror.four_primes
#print axioms A366724.Mirror.must_carry
#print axioms A366724.Mirror.four_primes
