import FreshForce
namespace A366724.Fresh
open Contact Secant

variable {a m d w p q f : ℕ}

theorem small (hp : p.Prime) (s : p ≤ 7) : p ∣ 210 := by
  have h : ∀ i : Fin 8, Nat.Prime i.val → i.val ∣ 210 := by decide
  exact h ⟨p,by omega⟩ hp

theorem avoid (hp : p.Prime) (s : 7 < p) : p.Coprime 48 := by
  have h : ∀ i : Fin 49, Nat.Prime i.val → 7 < i.val → ¬i.val ∣ 48 := by decide +kernel
  apply hp.coprime_iff_not_dvd.mpr
  intro v
  exact h ⟨p,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) v)⟩ hp s v

theorem unique (z : Squarefree w) (hp : p.Prime) : ¬p*p ∣ w :=
  fun f ↦ hp.ne_one (Nat.isUnit_iff.mp (z p f))

theorem rest (z : Squarefree w) :
    ∃ t, Squarefree t ∧ w ∣ 210*t ∧ ∀ p : ℕ, p.Prime → p ∣ t → 7 < p := by
  let k := w.gcd 210
  let t := w/k
  have e : k*t=w := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have y : Squarefree (k*t) := by rwa [e]
  have h : k ∣ 210 := Nat.gcd_dvd_right _ _
  refine ⟨t,y.of_mul_right,(dvd_of_eq e.symm).trans (mul_dvd_mul h (dvd_refl _)),?_⟩
  intro p hp u
  by_contra! b
  have d : p ∣ w := u.trans ((dvd_mul_left _ _).trans (dvd_of_eq e))
  have g : p ∣ k := Nat.dvd_gcd d (small hp b)
  exact unique y hp (mul_dvd_mul g u)

theorem pick (c : Covers 1 10081) (e : Hit a m d)
    (s : Squarefree (total a m d)) (h : Shape m d f ∨ f=Z a m d) :
    ∃ p : ℕ, p.Prime ∧ 7 < p ∧ p ∣ f := by
  obtain ⟨t,u,b,k⟩ := rest s
  have q := new_factor c e h u b
  obtain ⟨p,hp,d⟩ := Nat.exists_prime_and_dvd (show f.gcd t ≠ 1 from
    fun l ↦ q (Nat.coprime_iff_gcd_eq_one.mpr l))
  exact ⟨p,hp,k p hp (d.trans (Nat.gcd_dvd_right _ _)),d.trans (Nat.gcd_dvd_left _ _)⟩

def Four (a m d : ℕ) : Prop := ∃ p q r z : ℕ,
  p.Prime ∧ q.Prime ∧ r.Prime ∧ z.Prime ∧ 7 < p ∧ 7 < q ∧ 7 < r ∧ 7 < z ∧
  p ∣ U m d ∧ q ∣ V m d+U m d ∧ r ∣ V m d+2*U m d ∧ z ∣ Z a m d ∧
  p*q*r*z ∣ total a m d ∧ Squarefree (p*q*r*z)

theorem four (c : Covers 1 10081) (e : Hit a m d) (s : Squarefree (total a m d)) :
    Four a m d := by
  obtain ⟨p,hp,t,d1⟩ := pick c e s (f:=U m d) (.inl (.inl rfl))
  obtain ⟨q,hq,u,d2⟩ := pick c e s (f:=V m d+U m d) (.inl (.inr (.inl rfl)))
  obtain ⟨r,hr,v,d3⟩ := pick c e s (f:=V m d+2*U m d) (.inl (.inr (.inr rfl)))
  obtain ⟨z,hz,w,d4⟩ := pick c e s (f:=Z a m d) (.inr rfl)
  have b : p*q*r ∣ pack m d := by
    rw [pack,factor,factor,one_mul]
    exact mul_dvd_mul (mul_dvd_mul d1 d2) d3
  have n : (p*q*r*z).Coprime 48 := by
    simp only [Nat.coprime_mul_iff_left]
    exact ⟨⟨⟨avoid hp t,avoid hq u⟩,avoid hr v⟩,avoid hz w⟩
  have y := n.dvd_of_dvd_mul_left ((mul_dvd_mul
    (b.trans (dvd_mul_left _ _)) d4).trans (product e))
  exact ⟨p,q,r,z,hp,hq,hr,hz,t,u,v,w,d1,d2,d3,d4,y,s.squarefree_of_dvd y⟩

end A366724.Fresh
#print axioms A366724.Fresh.four
