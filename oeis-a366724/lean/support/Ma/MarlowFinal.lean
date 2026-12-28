import MarlowCore

/- MarlowGrid -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {q p a m x K n i N : ℕ} {G : ℕ → ℤ}

def index (a q i : ℕ) := a*((i^2-1)/q)
def mark (q a x m : ℕ) : ℤ := (q:ℤ)*(x+1)-a*m
def Y (a q m : ℕ) : ℝ := Real.sqrt (24*(a:ℝ)*m/q)
def remainder (a q x m : ℕ) : ℝ := 24*(mark q a x m:ℝ)/q
def point (a q x m i : ℕ) : ℝ := Real.sqrt (24*((x+index a q i*m+1:ℕ):ℝ))

theorem prod (ip : 0 < i) (d : i ≡ 1 [MOD q]) :
    a+q*index a q i=a*i^2 := by
  have w := d.symm.pow 2
  rw [one_pow] at w
  have l : 1 ≤ i^2 := one_le_pow₀ ip
  have t := Nat.mul_div_cancel' ((Nat.modEq_iff_dvd' l).mp w)
  unfold index
  rw [mul_left_comm,t,add_comm,← Nat.mul_succ,Nat.succ_eq_add_one,Nat.sub_add_cancel l]

theorem step (qp : 0<q) (ip : 0 < i) (h : i ≤ p^2*q) (d : i ≡ 1 [MOD q])
    (bound : a*q*p^4 ≤ N) : index a q i ≤ N := by
  have k := prod (a:=a) ip d
  apply Nat.le_of_mul_le_mul_left _ qp
  linarith only [k,Nat.mul_le_mul_left a (Nat.pow_le_pow_left h 2),
    Nat.mul_le_mul_left q bound,Nat.zero_le a]

theorem range (pp : 13 ≤ p) (qp : 0<q) (ap : 0<a) (b : a*q*p^4 ≤ N) :
    p^4 ≤ N ∧ p^2*q ≤ N ∧ q ≤ N := by
  have l := ((le_mul_of_one_le_left (Nat.zero_le (p^4))
    (show 1 ≤ a*q from Nat.mul_pos ap qp))).trans b
  have s : p^2*q ≤ N := by
    rw [mul_comm]
    apply le_trans _ b
    exact Nat.mul_le_mul (le_mul_of_one_le_left (Nat.zero_le _) ap)
      (Nat.pow_le_pow_right (by omega) (by decide))
  exact ⟨l,s,(le_mul_of_one_le_left (Nat.zero_le _) (one_le_pow₀ (by omega))).trans s⟩

theorem expression (qp : 0<q) (ip : 0 < i) (d : i ≡ 1 [MOD q]) (a x m : ℕ) :
    point a q x m i^2 = Y a q m^2*(i:ℝ)^2+remainder a q x m := by
  have t : (0:ℝ)<q := by exact_mod_cast qp
  have g := prod (a:=a) ip d
  have l : (a:ℝ)+q*index a q i=a*(i:ℝ)^2 := by exact_mod_cast g
  unfold point Y remainder mark
  rw [Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity)]
  push_cast
  field_simp
  linear_combination (m:ℝ)*l

end
end A366724.Marlow
#print axioms A366724.Marlow.prod
#print axioms A366724.Marlow.step
#print axioms A366724.Marlow.range
#print axioms A366724.Marlow.expression
end

/- MarlowReach -/
section
namespace A366724.Marlow
open Finset 
noncomputable section

variable {q p a m x K n i N : ℕ} {G : ℕ → ℤ}

theorem size (qp : 0<q) (a x m : ℕ) :
    |remainder a q x m| ≤ 24*(mark q a x m).natAbs := by
  unfold remainder
  rw [abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) q),abs_mul,
    abs_of_pos (by norm_num : (0:ℝ)<24),← Int.cast_abs,← Int.natCast_natAbs]
  exact div_le_self (by positivity) (by exact_mod_cast Nat.succ_le_of_lt qp)

theorem height (qp : 0<q) (ap : 0<a) (np : 2≤N) (l : q≤N)
    (b : K^4 ≤ 24*(x+N*m+1)) :
    (K:ℝ)^4 ≤ (N:ℝ)^3*(Y a q m^2+|remainder a q x m|) := by
  have g : (0:ℝ)<q := by exact_mod_cast qp
  have c : (2:ℝ) ≤ N := by exact_mod_cast np
  have f : (q:ℝ) ≤ N := by exact_mod_cast l
  have w : 1+(N:ℝ)*q ≤ (N:ℝ)^3 := by
    have s := mul_le_mul_of_nonneg_left f (by positivity : (0:ℝ)≤N)
    linarith only [s,c,pow_le_pow_left₀ (by norm_num) c 2,
      mul_le_mul_of_nonneg_right c (sq_nonneg (N:ℝ))]
  have d : 1 ≤ (N:ℝ)^3 := by exact one_le_pow₀ (by linarith)
  have e : Y a q m^2+remainder a q x m=24*((x:ℝ)+1) := by
    unfold Y remainder mark
    rw [Real.sq_sqrt (by positivity)]
    push_cast
    field_simp
    ring
  have i : (q:ℝ)*Y a q m^2=24*(a:ℝ)*m := by
    rw [Y,Real.sq_sqrt (by positivity),mul_div_cancel₀ _ g.ne']
  have k : (K:ℝ)^4 ≤ 24*((x:ℝ)+N*m+1) := by exact_mod_cast b
  have u : (m:ℝ) ≤ a*(m:ℝ) := le_mul_of_one_le_left (by positivity)
    (by exact_mod_cast ap)
  linarith only [k,e,le_abs_self (remainder a q x m),
    mul_le_mul_of_nonneg_right w (sq_nonneg (Y a q m)),
    mul_le_mul_of_nonneg_right d (abs_nonneg (remainder a q x m)),
    mul_le_mul_of_nonneg_left u (Nat.cast_nonneg (α:=ℝ) N),congrArg (fun y ↦ (N:ℝ)*y) i]

theorem tuples (hp : p.Prime) (pp : 13 ≤ p) (qp : 0<q) (co : p.Coprime q)
    (hn : 1 ≤ n) (c : 2*n<p) (d : Avoid p)
    (ap : 0<a) (mp : 0<m) (b : a*q*p^4 ≤ N) (kp : 2^(N-1) ≤ K)
    (top : K^4 ≤ 24*(x+N*m+1)) (w : Good p G)
    (g : ∀ i ≤ N, 0 ≤ G i ∧ G i^2 ≤ 24*((x:ℤ)+i*m+1) ∧
        24*((x:ℤ)+i*m+1) ≤ G i^2+24*(N:ℤ)^2*K) :
    K^(4*n+1) ≤ (mark q a x m).natAbs^(n+1) := by
  obtain ⟨v₁,v₂,v₃⟩ := range pp qp ap b
  have np : 2≤N := (by decide : 2 ≤ 13^4).trans ((Nat.pow_le_pow_left pp 4).trans v₁)
  have e := height qp ap np v₃ top
  have h : Good p (fun i ↦ G (index a q i)) := fun i ↦ w _
  apply ratio (F:=point a q x m) hp pp qp co hn c d h v₁ kp v₂
    (by unfold Y;positivity) _ e (size qp a x m)
  intro i ip l t
  obtain ⟨y,z,r⟩ := g _ (step qp ip l t b)
  refine ⟨Real.sqrt_nonneg _,expression qp ip t a x m,?_,?_,?_⟩
  · exact_mod_cast y
  · unfold point
    rw [Real.sq_sqrt (by positivity)]
    push_cast
    exact_mod_cast z
  unfold point
  rw [Real.sq_sqrt (by positivity)]
  push_cast
  exact_mod_cast r

end
end A366724.Marlow
#print axioms A366724.Marlow.size
#print axioms A366724.Marlow.height
#print axioms A366724.Marlow.tuples
end
