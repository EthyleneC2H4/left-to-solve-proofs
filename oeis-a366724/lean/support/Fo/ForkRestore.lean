import ForkCF

namespace A366724.Fork
variable {a u v g p q r : ℤ}

def base (u v p q : ℤ) :=
  v*p^3+3*(v^2-2*u^2)*q*p^2+
    (4*v^3-24*u^2*(u+v))*q^2*p+
    2*(v^4-12*u^2*v^2-24*u^3*v-14*u^4)*q^3

theorem identity (a u v g : ℤ) :
    plane u v (Z a u v g) g =
    v^2*(base u v (2*a+1) g-29*Z a u v g+192*v) := by
  unfold plane head M Z base
  ring

theorem homogeneous (u v p q r : ℤ) :
    base u v (r*p) (r*q)=r^3*base u v p q := by unfold base;ring

theorem residue (nz : 0 < g) (vp : 0 < v) (e : AP a u v g)
    (x : 2*a+1=r*p) (y : g=r*q) :
    r ∣ 3*v ∧ r^3*base u v p q=29*r*(v*p+(v^2-2*u^2)*q)-192*v := by
  have h := on e nz
  rw [identity] at h
  have b := (mul_eq_zero.mp h).resolve_left (by positivity)
  unfold Z at b
  rw [x,y,homogeneous] at b
  have t : r^3*base u v p q=29*r*(v*p+(v^2-2*u^2)*q)-192*v := by
    linear_combination b
  refine ⟨?_,t⟩
  have s : IsCoprime r (2:ℤ) := ⟨p,-a,by linarith only [x]⟩
  apply (s.pow_right (n:=6)).dvd_of_dvd_mul_left
  exact ⟨29*(v*p+(v^2-2*u^2)*q)-r^2*base u v p q,by linear_combination t⟩

theorem reconstruct {p q : ℤ} {a g : ℤ} (gp : 0 < g)
    (co : IsCoprime p q) (qp : 0 < q)
    (e : fraction a g=(p:ℚ)/q) :
    ∃ r : ℤ, 0 < r ∧ 2*a+1=r*p ∧ g=r*q := by
  unfold fraction at e
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  have k : (2*a+1)*q=p*g := by exact_mod_cast e
  have h : q ∣ p*g := by rw [← k];exact dvd_mul_left _ _
  obtain ⟨r,y⟩ := co.symm.dvd_of_dvd_mul_left h
  have t : 0 < r := pos_of_mul_pos_right (by rwa [← y]) qp.le
  refine ⟨r,t,mul_right_cancel₀ qp.ne' ?_,by rwa [mul_comm]⟩
  rw [k,y]
  ring

theorem numerator {q : ℚ} (b : 0 < g) (e : fraction a g=q) :
    ∃ r : ℤ, 0 < r ∧ 2*a+1=r*q.num ∧ g=r*q.den := by
  apply reconstruct b (q:=q.den) _ (by exact_mod_cast q.den_pos)
  · rw [e]
    simpa using q.num_div_den.symm
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact q.reduced

end A366724.Fork
#print axioms A366724.Fork.residue
#print axioms A366724.Fork.numerator
