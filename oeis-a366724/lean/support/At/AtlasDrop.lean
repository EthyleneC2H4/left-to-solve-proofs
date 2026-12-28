import AtlasFour
namespace A366724.Atlas
variable {x y p q r t i j k l w n : ℕ}

theorem prize4 (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime)
    (d : x ∣ p^i*q^j*r^k*t^l*w) (wp : 0 < w) (u : 0 < x)
    (z : x.gcd y*w < x) :
    ∃ s n : ℕ, (s=p ∨ s=q ∨ s=r ∨ s=t) ∧ s^n ∣ x ∧ ¬s^n ∣ y := by
  have no : ¬x ∣ x.gcd y*w := fun v ↦ z.not_ge
    (Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_left _ u) wp) v)
  rw [Nat.dvd_iff_prime_pow_dvd_dvd] at no
  push Not at no
  obtain ⟨s,n,z₁,a,b⟩ := no
  have f : ¬s^n ∣ w := fun c ↦ b (dvd_mul_of_dvd_right c _)
  refine ⟨s,n,?_,a,fun h ↦ b (dvd_mul_of_dvd_left (Nat.dvd_gcd a h) _)⟩
  by_contra! v
  have c : s.Coprime (p^i*q^j*r^k*t^l) :=
    ((z₁.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq z₁ hp).mp v.1)).pow_right i).mul_right
      ((z₁.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq z₁ hq).mp v.2.1)).pow_right j)
      |>.mul_right ((z₁.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq z₁ hr).mp v.2.2.1)).pow_right k)
      |>.mul_right ((z₁.coprime_iff_not_dvd.mpr (mt (Nat.prime_dvd_prime_iff_eq z₁ ht).mp v.2.2.2)).pow_right l)
  exact f ((c.pow_left n).dvd_of_dvd_mul_left (a.trans d))

theorem drop_one (hp : p.Prime) (a : p^n ∣ x) (b : ¬p^n ∣ y) (h : y ∣ p^i*w) :
    y ∣ x.gcd y*w := by
  have f : y.gcd (p^i) ∣ x.gcd y := by
    obtain ⟨d,_,e⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right y (p^i))
    have v := Nat.gcd_dvd_left y (p^i)
    rw [e] at v ⊢
    have t : d < n := by
      by_contra! g
      exact b ((pow_dvd_pow _ g).trans v)
    exact Nat.dvd_gcd ((pow_dvd_pow _ t.le).trans a) v
  exact (dvd_gcd_mul_of_dvd_mul h).trans (mul_dvd_mul f (dvd_refl _))

theorem shrink (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime)
    (d : x ∣ p^i*q^j*r^k*t^l*w) (e : y ∣ p^i*q^j*r^k*t^l*w)
    (wp : 0 < w) (xp : 0 < x) (z : x.gcd y*w < x) :
    ∃ p q r i j k : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ y ∣ p^i*q^j*r^k*(x.gcd y*w) := by
  obtain ⟨s,n,v,a,b⟩ := prize4 hp hq hr ht d wp xp z
  rcases v with u|u|u|u <;> subst s
  · refine ⟨q,r,t,j,k,l,hq,hr,ht,?_⟩
    have v := drop_one (i:=i) (w:=q^j*r^k*t^l*w) hp a b
      (e.trans (dvd_of_eq (by ring)))
    exact v.trans (dvd_of_eq (by ring))
  · refine ⟨p,r,t,i,k,l,hp,hr,ht,?_⟩
    have v := drop_one (i:=j) (w:=p^i*r^k*t^l*w) hq a b
      (e.trans (dvd_of_eq (by ring)))
    exact v.trans (dvd_of_eq (by ring))
  · refine ⟨p,q,t,i,j,l,hp,hq,ht,?_⟩
    have v := drop_one (i:=k) (w:=p^i*q^j*t^l*w) hr a b
      (e.trans (dvd_of_eq (by ring)))
    exact v.trans (dvd_of_eq (by ring))
  · refine ⟨p,q,r,i,j,k,hp,hq,hr,?_⟩
    have v := drop_one (i:=l) (w:=p^i*q^j*r^k*w) ht a b
      (e.trans (dvd_of_eq (by ring)))
    exact v.trans (dvd_of_eq (by ring))

end A366724.Atlas
#print axioms A366724.Atlas.shrink
