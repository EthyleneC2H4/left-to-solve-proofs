import Placed

/-! A refinement of the four-row obstruction by the common divisor of the
    row stride and the actual step of the progression. -/
namespace A366724.Step
open RowTest
variable {p d m k j y : ℕ}

theorem factor (hp : 0 < p) (h : 2*p ≤ d) :
    (p^2).gcd (d*(d-2*p)) = (p.gcd d)^2 := by
  have g0 := Nat.gcd_pos_of_pos_left d hp
  let g := p.gcd d
  let r := p/g
  let t := d/g
  have eq : g*r=p := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have et : g*t=d := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have c : r.Coprime t := Nat.coprime_div_gcd_div_gcd g0
  have sub : g*(t-2*r)=d-2*p := by
    rw [Nat.mul_sub,et,show g*(2*r)=2*p by rw [mul_left_comm,eq]]
  have ct : r.Coprime (t-2*r) := by
    have w : 2*r ≤ t := by
      apply Nat.le_of_mul_le_mul_left _ g0
      change g*(2*r) ≤ g*t
      rw [mul_left_comm,eq,et]
      exact h
    rw [Nat.coprime_iff_gcd_eq_one]
    have s := Nat.gcd_add_mul_left_right r (t-2*r) 2
    rw [mul_comm r 2,Nat.sub_add_cancel w] at s
    exact s.symm.trans c.gcd_eq_one
  have a : p^2=g^2*r^2 := by rw [← mul_pow,eq]
  have b : d*(d-2*p)=g^2*(t*(t-2*r)) := by
    rw [sq,mul_mul_mul_comm,et,sub]
  rw [a,b,Nat.gcd_mul_left,((c.mul_right ct).pow_left 2).gcd_eq_one,mul_one]

theorem shared (j k p d : ℤ) (dj : k+1-j=d) :
    T k (j+p)-T k j = p*(6*d*j+3*d*p-3*d-3*p*j+3*j-2*p^2+3*p-1) := by
  subst d
  unfold T
  ring

theorem needed (a : Sample k j y) (b : Sample k ((j:ℤ)+p) ((y:ℤ)+m))
    (dj : (k:ℤ)+1-j=d) : p.gcd d ∣ 6*m := by
  obtain ⟨v,_,_,va⟩ := a
  obtain ⟨w,_,_,wb⟩ := b
  have pg : ((p.gcd d:ℕ):ℤ) ∣ p := by exact_mod_cast Nat.gcd_dvd_left p d
  have dg : ((p.gcd d:ℕ):ℤ) ∣ d := by exact_mod_cast Nat.gcd_dvd_right p d
  have t := shared j k p d dj
  rw [show (k:ℤ)+1-(j+p)=d-p by omega] at wb
  rw [dj] at va
  have z : ((p.gcd d:ℕ):ℤ) ∣ 6*(m:ℤ) := by
    have v1 := dvd_mul_of_dvd_left pg
      (6*(d:ℤ)*j+3*(d:ℤ)*p-3*d-3*(p:ℤ)*j+3*j-2*(p:ℤ)^2+3*p-1-6*w)
    have v2 := dvd_mul_of_dvd_left dg (6*w-6*v)
    rw [show 6*(m:ℤ) =
      (p:ℤ)*(6*(d:ℤ)*j+3*(d:ℤ)*p-3*d-3*(p:ℤ)*j+3*j-2*(p:ℤ)^2+3*p-1-6*w) +
        (d:ℤ)*(6*w-6*v) by linear_combination wb - va + t]
    exact dvd_add v1 v2
  exact_mod_cast z

end A366724.Step
#print axioms A366724.Step.factor
#print axioms A366724.Step.needed
