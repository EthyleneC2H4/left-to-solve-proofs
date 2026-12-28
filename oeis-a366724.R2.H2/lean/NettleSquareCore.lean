import NettleChoiceCore

/- NettleCritical -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem product {a : ℤ} (f : Fork.AP a u d 1) :
    d ∣ u^2*(chord d u a-29) := by
  unfold Fork.AP Stone.P at f
  rw [one_mul,one_mul] at f
  refine ⟨12*a^3+18*a^2*d+18*a^2+12*a*d^2+18*a*d-34*a*u^2-78*a+3*d^3+
    6*d^2-24*d*u^2-39*d-28*u^3-17*u^2+246,?_⟩
  unfold chord
  linear_combination 3*f

def discr : ℤ := 2693316
def tailPoly (d : ℤ) := 4*d^5-580*d^3+6912*d^2+21025*d+33408

theorem at_zero (d : ℤ) : C d^2+348*B d=discr+d*tailPoly d := by
  unfold C B discr tailPoly;ring

theorem residue_sum {g x : ℤ} (h : d=g*v)
    (p : d ∣ u^2*(k-29)) (q : 2*s=g*x^2-v*C d)
    (l : r^2*(k-29)=s^2+v^2*B d*(2*g*x+87)) :
    g*v ∣ u^2*(g^2*x^4+discr*v^2) := by
  obtain ⟨m,t⟩ := p
  refine ⟨4*r^2*m+u^2*(2*x^2*C d-8*x*v*B d-v^2*tailPoly d),?_⟩
  have w := at_zero d
  rw [h] at q l t w ⊢
  linear_combination 4*r^2*t-4*u^2*l-u^2*(2*s+g*x^2-v*C (g*v))*q-u^2*v^2*w

end
end A366724.Nettle
#print axioms A366724.Nettle.product
#print axioms A366724.Nettle.at_zero
#print axioms A366724.Nettle.residue_sum
end

/- NettleKernel -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem root87 {g x w : ℤ}
    (i : w ∣ g) (j : w ∣ v) (c : IsCoprime v x)
    (h : r^2=x^2*(g*x+87)+v*C d*x-v^2*B d) : ∃ a : ℤ, w ∣ a^2-87 := by
  have z := c.of_isCoprime_of_dvd_left j
  obtain ⟨q,t,e⟩ := z
  obtain ⟨l,b⟩ := i
  obtain ⟨m,a⟩ := j
  refine ⟨r*t,t^2*(l*x^3+m*C d*x-w*m^2*B d)-87*q*(t*x+1),?_⟩
  rw [b,a] at h
  linear_combination t^2*h+87*(t*x+1)*e

theorem strip {x : ℤ} (p : IsCoprime r s) (q : IsCoprime s x)
    (h : r*s ∣ u^2*(r^2*x^4+discr*s^2)) : r*s ∣ discr*u^2 := by
  have a : r ∣ (discr*u^2)*s^2 := by
    have i := (dvd_mul_right r s).trans h
    rw [mul_add] at i
    rw [mul_comm discr,mul_assoc]
    exact (dvd_add_right (dvd_mul_of_dvd_right (dvd_mul_of_dvd_left
      (dvd_pow_self r (by decide : 2≠0)) _) _)).mp i
  have b : s ∣ u^2*(r^2*x^4) := by
    have i := (dvd_mul_left s r).trans h
    rw [mul_add] at i
    exact (dvd_add_left (dvd_mul_of_dvd_right (dvd_mul_of_dvd_right
      (dvd_pow_self s (by decide : 2≠0)) _) _)).mp i
  exact p.mul_dvd (p.pow_right.dvd_of_dvd_mul_right a)
    (dvd_mul_of_dvd_right ((p.symm.pow_right.mul_right q.pow_right).dvd_of_dvd_mul_right b) _)

def factorable (d m : ℤ) := ∃ w b : ℤ, 0 < w ∧ 0 < b ∧ d=w^2*b ∧ b ∣ discr*m^2 ∧ ∃ a : ℤ, w ∣ a^2-87

theorem kernel {x g : ℤ} (p : 0<g) (t : 0<d) (h : d=g*v) (c : IsCoprime v x)
    (j₀ : r^2=x^2*(g*x+87)+v*C d*x-v^2*B d)
    (z : g*v ∣ u^2*(g^2*x^4+discr*v^2)) : factorable d u := by
  obtain ⟨r,s,k,i,j⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left v p.ne')
  let w : ℤ := Int.gcd g v
  have wp : 0<w := by unfold w;exact_mod_cast Int.gcd_pos_of_ne_zero_left v p.ne'
  change g=r*w at i
  change v=s*w at j
  have l : IsCoprime s x := c.of_isCoprime_of_dvd_left ⟨w,j⟩
  have f : d=w^2*(r*s) := by rw [h,i,j];ring
  have a : 0<r*s := pos_of_mul_pos_right (f ▸ t : 0<w^2*(r*s)) (sq_nonneg _)
  refine ⟨w,r*s,wp,a,f,strip (Int.isCoprime_iff_gcd_eq_one.mpr k) l ?_,
    root87 (show w∣g from ⟨r,i.trans (mul_comm _ _)⟩) ⟨s,j.trans (mul_comm _ _)⟩ c j₀⟩
  obtain ⟨m,e⟩ := z
  refine ⟨m,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 wp.ne')
  rw [i,j] at e
  linear_combination e

theorem restrict {a : ℤ} (p : 480<d) (f : Fork.AP a u d 1)
    (q : Preimage d (chord d u a)) : factorable d u := by
  obtain ⟨i,j,t,h⟩ := q
  obtain ⟨v,x,c,e,s⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left (i-29) (by omega : d≠0))
  let g : ℤ := Int.gcd d (i-29)
  have gp : 0<g := by unfold g;exact_mod_cast Int.gcd_pos_of_ne_zero_left (i-29) (by omega : d≠0)
  have b : i=g*x+29 := by rw [mul_comm];exact sub_eq_iff_eq_add.mp s
  have a : d=g*v := e.trans (mul_comm _ _)
  rw [b] at t h
  obtain ⟨r,l,t₀,n,y⟩ := split gp a t h
  exact kernel gp (by omega) a (Int.isCoprime_iff_gcd_eq_one.mpr c)
    t₀ (residue_sum a (product f) n y)

end
end A366724.Nettle
#print axioms A366724.Nettle.root87
#print axioms A366724.Nettle.strip
#print axioms A366724.Nettle.kernel
#print axioms A366724.Nettle.restrict
end

/- NettleReduced -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem remove {g : ℤ} (h : factorable (g*v) (g*u)) (c : IsCoprime u v) :
    factorable (g*v) g := by
  obtain ⟨w,b,i,j,d,e,y⟩ := h
  refine ⟨w,b,i,j,d,?_,y⟩
  have q : b ∣ g*v := ⟨w^2,d.trans (mul_comm _ _)⟩
  have z : b ∣ discr*g^2*v := by
    rw [show discr*g^2*v=discr*g*(g*v) by ring]
    exact dvd_mul_of_dvd_right q _
  rw [mul_pow,← mul_assoc] at e
  obtain ⟨x,y,p⟩ := c.pow_left (m:=2)
  rw [← mul_one (discr*g^2),← p,mul_add,mul_left_comm (discr*g^2) x,mul_left_comm (discr*g^2) y]
  exact dvd_add (dvd_mul_of_dvd_right e _) (dvd_mul_of_dvd_right z _)

def condition (a u v g : ℤ) := Yarrow.Twin (g*v) ∨
  (Yarrow.Heavy (g*v) ∧ allowed (g*v) a (g*u) ∧ Preimage (g*v) (chord (g*v) (g*u) a) ∧
    factorable (g*v) g)

theorem combined {a u v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (c : IsCoprime u v) (p : Fork.AP a u v g) :
    480 < g*v ∧ condition a u v g := by
  obtain ⟨v₀,t⟩ := general f i j k l p
  refine ⟨v₀,?_⟩
  rcases t with w|⟨w,y,z⟩
  · exact .inl w
  exact .inr ⟨w,y,z,remove (restrict v₀ (Sable.rescale p) z) c⟩

end
end A366724.Nettle
#print axioms A366724.Nettle.remove
#print axioms A366724.Nettle.combined
end

/- NettleSquare -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem forced_prime {g q : ℤ} (p : Prime q) (c : ¬q∣discr*g) (v : q∣d)
    (h : factorable d g) :
    q^2 ∣ d ∧ (∃ x : ℤ, q ∣ x^2-87) ∧ ∃ w b : ℤ, d=w^2*b ∧ ¬q ∣ b := by
  obtain ⟨w,b,_,_,e,f,x,y⟩ := h
  have i : ¬q ∣ b := by
    intro t
    rcases p.dvd_mul.mp (t.trans f) with j|j
    · exact c (dvd_mul_of_dvd_left j _)
    exact c (dvd_mul_of_dvd_right (p.dvd_of_dvd_pow j) _)
  have l : q∣w := p.dvd_of_dvd_pow ((p.dvd_mul.mp (e ▸ v : q∣w^2*b)).resolve_right i)
  exact ⟨by rw [e];exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd l 2) _,⟨x,l.trans y⟩,w,b,e,i⟩

theorem prime_test {a u v g q : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (c : IsCoprime u v) (p : Fork.AP a u v g)
    (r : Prime q) (b : ¬q ∣ 2693316*g) (h : q ∣ v) :
    Yarrow.Twin (g*v) ∨ (q^2 ∣ v ∧ ∃ x : ℤ, q ∣ x^2-87) := by
  rcases (combined f i j k l c p).2 with t|⟨_,_,_,y⟩
  · exact .inl t
  have t : ¬q ∣ g := fun u ↦ b (dvd_mul_of_dvd_right u _)
  obtain ⟨z,v,_⟩ := forced_prime r b (dvd_mul_of_dvd_right h _) y
  have a : IsCoprime q g := (Int.isCoprime_iff_gcd_eq_one).mpr (by
    rw [Int.gcd_eq_natAbs]
    exact (Int.prime_iff_natAbs_prime.mp r).coprime_iff_not_dvd.mpr
      fun f ↦ t (Int.natAbs_dvd_natAbs.mp f))
  exact .inr ⟨a.pow_left.dvd_of_dvd_mul_left z,v⟩

end
end A366724.Nettle
#print axioms A366724.Nettle.forced_prime
#print axioms A366724.Nettle.prime_test
end
