import RindStamp
import Mathlib.Analysis.Analytic.Order

namespace A366724.Rind
open Finset
noncomputable section

open scoped Topology
def quota (H L : ℝ) (n : ℕ) := H*L^n*(n.factorial:ℝ)
def term (D : ℕ) (f : ℂ → ℂ) (n : ℕ) := (D:ℂ)^n * iteratedDeriv n f 0
structure Jet (z : Basis) (D K : ℕ) (L H : ℝ) (f : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ f 0
  scale : 0 ≤ L
  cap : 0 ≤ H
  coef : ∀ n ≤ K, Stamp z (term D f n) (quota H L n)

variable {z : Basis} {D K : ℕ} {L H M : ℝ} {f g : ℂ → ℂ}

theorem Jet.weaken (a : Jet z D K L H f) (u : H ≤ M) : Jet z D K L M f := by
  refine ⟨a.reg,a.scale,a.cap.trans u,?_⟩
  intro n d
  apply (a.coef n d).mono
  have l := a.scale
  unfold quota
  gcongr

theorem Jet.pre (a : Jet z D K L H f) {j : ℕ} (u : j ≤ K) : Jet z D j L H f :=
  ⟨a.reg,a.scale,a.cap,fun n d ↦ a.coef n (d.trans u)⟩

theorem Jet.const (D K : ℕ) (l : 0 ≤ L) {x : ℂ} (h : Stamp z x H) :
    Jet z D K L H (fun _ ↦ x) := by
  refine ⟨analyticAt_const,l,h.pos,?_⟩
  intro n _
  rw [term,iteratedDeriv_const]
  split
  · subst n;simpa [quota] using h
  rw [mul_zero]
  have m : 0 ≤ quota H L n := by unfold quota;have := h.pos;positivity
  exact ⟨0,by simp,(free_zero _).weak m⟩

theorem Jet.add (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (H+M) (f+g) := by
  refine ⟨a.reg.add b.reg,a.scale,add_nonneg a.cap b.cap,?_⟩
  intro n l
  rw [term,iteratedDeriv_add a.reg.contDiffAt b.reg.contDiffAt,mul_add,quota,add_mul,add_mul]
  exact (a.coef n l).plus (b.coef n l)

theorem term_mul (a : AnalyticAt ℂ f 0) (b : AnalyticAt ℂ g 0) (D n : ℕ) :
    term D (f*g) n=∑ i ∈ range (n+1),
      (n.choose i:ℂ)*(term D f i*term D g (n-i)) := by
  rw [term,iteratedDeriv_mul a.contDiffAt b.contDiffAt,mul_sum]
  apply sum_congr rfl
  intro i h
  have k : i ≤ n := Nat.le_of_lt_succ (mem_range.mp h)
  unfold term
  conv_lhs => lhs;rw [← Nat.add_sub_of_le k,pow_add]
  ring

theorem quota_mul {n i : ℕ} (u : i ≤ n) (H M L : ℝ) :
    (n.choose i:ℝ)*(quota H L i*quota M L (n-i))=quota (H*M) L n := by
  have k : (n.choose i:ℝ)*i.factorial*(n-i).factorial=n.factorial := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial u
  unfold quota
  conv_rhs =>
    rhs;rw [← k]
  conv_rhs =>
    lhs;rhs;rw [← Nat.add_sub_of_le u,pow_add]
  ring

theorem Jet.mul (a : Jet z D K L H f) (b : Jet z D K L M g) :
    Jet z D K L (((K:ℝ)+1)*(H*M)) (f*g) := by
  have e := a.cap
  have l := b.cap
  have f₀ := a.scale
  refine ⟨a.reg.mul b.reg,f₀,by positivity,?_⟩
  intro n q
  rw [term_mul a.reg b.reg]
  have u (i : ℕ) (p : i ∈ range (n+1)) :
      Stamp z ((n.choose i:ℂ)*(term D f i*term D g (n-i))) (quota (H*M) L n) := by
    have r := Nat.le_of_lt_succ (mem_range.mp p)
    rw [← quota_mul r]
    exact ((a.coef i (r.trans q)).times (b.coef _ ((Nat.sub_le _ _).trans q))).times_nat _
  apply (Stamp.sum u).mono
  rw [sum_const,card_range,nsmul_eq_mul,Nat.cast_add,Nat.cast_one]
  rw [quota,quota,show ((K:ℝ)+1)*(H*M)*L^n*n.factorial=
      ((K:ℝ)+1)*(H*M*L^n*n.factorial) by ring]
  gcongr

end
end A366724.Rind
#print axioms A366724.Rind.Jet.add
#print axioms A366724.Rind.Jet.mul
