import RindJet

namespace A366724.Rind
open Finset
noncomputable section

open Filter
open scoped Topology
variable {z : Basis} {D K : ℕ} {L H M : ℝ} {f g : ℂ → ℂ}

theorem stamp_zero (z : Basis) : Stamp z 0 0 := ⟨0,Complex.ofReal_zero.symm,free_zero _⟩
theorem stamp_one (z : Basis) : Stamp z 1 1 := ⟨1,Complex.ofReal_one.symm,free_one _⟩

theorem Jet.sub (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (H+M) (f-g) := by
  refine ⟨a.reg.sub b.reg,a.scale,add_nonneg a.cap b.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_sub a.reg.contDiffAt b.reg.contDiffAt,mul_sub,quota,add_mul,add_mul]
  exact (a.coef n l).diff (b.coef n l)

theorem Jet.smul {p : ℂ} (a : Jet z D K L H f) (b : Stamp z p M) :
    Jet z D K L (M*H) (fun t ↦ p*f t) := by
  refine ⟨analyticAt_const.mul a.reg,a.scale,mul_nonneg b.pos a.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_const_mul_field,mul_left_comm]
  have r := b.times (a.coef n l)
  rwa [quota,← mul_assoc,← mul_assoc,← quota] at r

theorem Jet.power (a : Jet z D K L H f) (k : ℕ) :
    Jet z D K L ((((K:ℝ)+1)*H)^k) (f^k) := by
  induction k with
  | zero =>
    rw [pow_zero,pow_zero]
    exact Jet.const _ _ a.scale (stamp_one _)
  | succ k ih =>
    rw [pow_succ,pow_succ]
    apply (ih.mul a).weaken
    exact le_of_eq (by ring)

theorem Jet.congr (a : Jet z D K L H f) (e : f =ᶠ[𝓝 0] g) : Jet z D K L H g := by
  refine ⟨a.reg.congr e,a.scale,a.cap,?_⟩
  intro n b
  rw [term,← e.iteratedDeriv_eq n]
  exact a.coef n b

theorem from_next (a : AnalyticAt ℂ f 0) (u : f 0=0)
    (j : Jet z D K L H g) (e : (fun t ↦ (D:ℂ)*deriv f t) =ᶠ[𝓝 0] g)
    (b : H ≤ L) : Jet z D (K+1) L 1 f := by
  have l := j.scale
  refine ⟨a,l,zero_le_one,?_⟩
  intro n v
  cases n with
  | zero => simpa [term,quota,u] using (stamp_zero z).mono zero_le_one
  | succ n =>
    have y := j.coef n (by omega)
    have m : term D g n = term D f (n+1) := by
      unfold term
      rw [← e.iteratedDeriv_eq n,iteratedDeriv_const_mul_field,iteratedDeriv_succ',pow_succ]
      ring
    rw [m] at y
    apply y.mono
    unfold quota
    rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,one_mul,pow_succ']
    exact mul_le_mul (mul_le_mul_of_nonneg_right b (by positivity))
      (le_mul_of_one_le_left (by positivity) (by simp)) (by positivity) (by positivity)

end
end A366724.Rind
#print axioms A366724.Rind.Jet.smul
#print axioms A366724.Rind.Jet.power
#print axioms A366724.Rind.Jet.congr
#print axioms A366724.Rind.from_next

