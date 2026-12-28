import JadePair
import SpruceResult

/- JadeRange -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

def hit (b c w : ℕ) : Prop :=
  2 ≤ b ∧ b < c ∧ R (b:ℤ)=24*w ∧ R (c:ℤ)=48*w

theorem outside {w s : ℕ} (h : hit b c w) (f : w=z^2*s) : ¬s ∣ 6 := by
  obtain ⟨a,v,e,y⟩ := h
  intro q
  have k := Nat.le_of_dvd (by decide) q
  have t : ∀ i : Fin 7, i.val ∣ 6 → i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=6 := by decide
  rw [f] at e y
  push_cast at e y
  rcases t ⟨s,by omega⟩ q with r|r|r|r <;> change s=_ at r <;> subst s <;> norm_num at e y
  · exact Ample.nonsquare (b:=b) (c:=c) (W:=(z:ℤ)^2) (by exact_mod_cast a) (by omega : (2:ℤ) ≤ c)
      e y ⟨z,sq _⟩
  · exact no_double (z:=z) a v (by linarith only [e]) (by linarith only [y])
  · exact Spruce.twice (x:=b) (z:=6*z) (by omega) (by linarith only [e])
  exact Spruce.twice (x:=c) (z:=12*z) (by omega) (by linarith only [y])

theorem no_five {w : ℕ} (h : hit b c w) : ¬5 ∣ w := by
  intro l
  have t := congrArg (Int.cast : ℤ → ZMod 5) h.2.2.1
  unfold R at t
  push_cast at t
  rw [(ZMod.natCast_eq_zero_iff _ _).mpr l,mul_zero] at t
  have hn : ∀ x : ZMod 5, R x ≠ 0 := by decide +kernel
  exact hn _ t

end
end A366724.Jade
#print axioms A366724.Jade.outside
#print axioms A366724.Jade.no_five
end

/- JadeFactor -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

theorem kernel_prime {s : ℕ} (u : Squarefree s) (p : 0 < s) (h : ¬s ∣ 6) :
    ∃ r, Nat.Prime r ∧ r ∣ s ∧ ¬r ∣ 6 := by
  by_contra! k
  apply h
  apply (Nat.factorization_le_iff_dvd p.ne' (by decide : (6:ℕ)≠0)).mp
  intro i
  by_cases c : i.Prime
  · by_cases l : i ∣ s
    · exact (u.natFactorization_le_one i).trans
        ((c.dvd_iff_one_le_factorization (by decide)).mp (k i c l))
    have t := mt (c.dvd_iff_one_le_factorization p.ne').mpr l
    omega
  rw [Nat.factorization_eq_zero_of_not_prime s c]
  omega

theorem prime {w : ℕ} (h : hit b c w) :
    ∃ r : ℕ, r.Prime ∧ 7 ≤ r ∧ r ∣ w ∧ Odd (w.factorization r) := by
  have t : 0 < w := Nat.pos_of_ne_zero (fun e ↦ outside h
    (show w=0^2*1 by rw [e];decide) (by decide))
  obtain ⟨s,j,p,q,u,v⟩ := Nat.sq_mul_squarefree_of_pos t
  obtain ⟨r,f,y,n⟩ := kernel_prime v p (outside h u.symm)
  have l : r ∣ w := u ▸ dvd_mul_of_dvd_right y (j^2)
  have k : 7 ≤ r := by
    have a := f.two_le
    by_contra! z
    interval_cases r <;> first | contradiction | exact no_five h l
  refine ⟨r,f,k,l,?_⟩
  rw [← u,Nat.factorization_mul (pow_ne_zero _ q.ne') p.ne',
    Nat.factorization_pow,Finsupp.add_apply,Finsupp.smul_apply,smul_eq_mul,
    Nat.factorization_eq_one_of_squarefree v f y]
  exact ⟨_,rfl⟩

end
end A366724.Jade
#print axioms A366724.Jade.kernel_prime
#print axioms A366724.Jade.prime
end
