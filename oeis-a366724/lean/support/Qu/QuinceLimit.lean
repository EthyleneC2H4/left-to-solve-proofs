import QuinceFinal

/- QuinceCarry -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {n k : ℕ} {d j L C M N a u v g r w t : ℤ}
open Sable (index base)

def order (n : ℕ) (M : ℤ) : Prop :=
  ∀ d j z : ℤ, 0<d → 0<j → eval curve d j= -729*z^2 →
    d^2 ≤ 13000000000*j^3 → d^n ≤ M*j^(n+1)

theorem start : order 2 13000000000 := fun _ _ _ _ _ _ h ↦ h

theorem next_order (p : order n M) (f : forced (n+1) L C) (m : 0≤M)
    (i : M*L≤N) (w : C≤N) : order (n+1) N := by
  intro d j z h g v l
  by_cases s : L*j<d
  · exact (f d j z g v s).trans (mul_le_mul_of_nonneg_right w (by positivity))
  have b := mul_le_mul (p _ _ _ h g v l) (le_of_not_gt s) h.le (by positivity)
  rw [pow_succ d n,pow_succ j (n+1)]
  linarith only [b,mul_le_mul_of_nonneg_right i
    (show 0≤j^(n+1)*j by positivity)]

theorem init (p : 0<d) (b : 0<j) (a : j ≤ d^2) (f : base d r w=0) (i : j=index d w) :
    d^2 ≤ 13000000000*j^3 := by
  by_cases l : 2000≤d
  · exact Sable.strong l b a f i
  have e : d^2 ≤ 2000^2 := pow_le_pow_left₀ p.le (by omega) 2
  have y : 1≤j^3 := one_le_pow₀ (by omega)
  omega

theorem power (p : order n M) (u : 0<d) (y : 0<j) (g : 0<M) (a : j ≤ d^2)
    (f : base d r w=0) (l : j=index d w) (t₀ : t^2*j ≤ 9*d^4) :
    t^(2*(n+1)) ≤ 9^(n+1)*M*d^(3*(n+1)+1) := by
  obtain ⟨z,h⟩ := Sable.div_d f
  have e := p d j z u y (curve_sign u f l h) (init u y a f l)
  apply le_of_mul_le_mul_left _ (show 0<d^n by positivity)
  have k := pow_le_pow_left₀ (show 0≤t^2*j by positivity) t₀ (n+1)
  rw [mul_pow,mul_pow,← pow_mul,← pow_mul] at k
  have m : d^n*(9^(n+1)*M*d^(3*(n+1)+1))=M*(9^(n+1)*d^(4*(n+1))) := by
    rw [show 4*(n+1)=n+(3*(n+1)+1) by omega,pow_add]
    ring
  rw [m]
  have b : 0 ≤ t^(2*(n+1)) := by rw [pow_mul];positivity
  linarith only [mul_le_mul_of_nonneg_right e b,mul_le_mul_of_nonneg_left k g.le]

def result (n : ℕ) (W : ℤ) (t d : ℤ) : Prop :=
    t^(2*(n+1)) ≤ W*d^(3*(n+1)+1)

theorem valid (p : order n M) (u : 0<d) (g : 0<M) (c : 401^(n+1)≤N) (i : 9^(n+1)*M≤N)
    (e : t^2=4*r+d^2) (l : -6*r≤w) (f : base d r w=0) : result n N t d := by
  unfold result
  by_cases h : 100*d^2≤r
  · have b := Sable.rise u h l f
    have y := Sable.pos_index u h b f
    have a := (Sable.small_index u h b f).1
    have z : t^2*index d w ≤ 9*d^4 := by
      rw [e];linarith only [Sable.size u h b f,mul_le_mul_of_nonneg_left a (sq_nonneg d)]
    exact (power p u y g a f rfl z).trans (mul_le_mul_of_nonneg_right i (by positivity))
  have y := pow_le_pow_left₀ (sq_nonneg t) (show t^2≤401*d^2 by omega) (n+1)
  rw [mul_pow,← pow_mul,← pow_mul] at y
  exact y.trans (mul_le_mul c (pow_le_pow_right₀ (by omega : 1≤d)
    (by omega)) (by positivity) ((by positivity : (0:ℤ) ≤ 401^(n+1)).trans c))

end
end A366724.Quince
#print axioms A366724.Quince.start
#print axioms A366724.Quince.next_order
#print axioms A366724.Quince.init
#print axioms A366724.Quince.power
#print axioms A366724.Quince.valid
end

/- QuinceScope -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {n k : ℕ} {d j L C M N a u v g r w t : ℤ}
open Sable (index base)

def ceiling (n : ℕ) (W : ℤ) : Prop := ∃ M : ℤ, order n M ∧
  0<M ∧ 401^(n+1)≤W ∧ 9^(n+1)*M ≤ W

theorem use_ceiling (p : ceiling n N) (a₀ : 0<a) (u₀ : 0<u) (d₀ : 0<d)
    (f : Fork.AP a u d 1) : result n N (2*u+d) d := by
  obtain ⟨_,l,b,c,y⟩ := p
  exact valid l d₀ b c y (by unfold Fork.M;ring) (Sable.small a₀ u₀ d₀) (Sable.equation f)

theorem every (p : ceiling n N) (a₀ : 0<a) (u₀ : 0<u) (v₀ : 0<v) (g₀ : 0<g)
    (f : Fork.AP a u v g) : result n N (g*(2*u+v)) (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring]
  exact use_ceiling p a₀ (by positivity) (by positivity) (Sable.rescale f)

end
end A366724.Quince
#print axioms A366724.Quince.use_ceiling
#print axioms A366724.Quince.every
end
