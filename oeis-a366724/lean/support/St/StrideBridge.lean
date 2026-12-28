import StrideFactor

namespace A366724.Step
open RowTest

variable {k j y p m d : ℕ}

def Marked (k j p y m : ℕ) : Prop :=
  ∀ i : ℕ, i ≤ 3 → Sample k (j+i*p : ℕ) (y+i*m : ℕ)

theorem bridge (h : Marked k j p y m) (dj : (k:ℤ)+1-j=d) :
    p.gcd d ∣ 6*m ∧
    ∃ b f U V : ℤ, 0 ≤ b ∧ b ≤ (j:ℤ)+p ∧ 0 ≤ f ∧ f ≤ (j:ℤ)+3*p ∧
    (d:ℤ)*U = p*(2*(p:ℤ)^2+3*V) ∧
    (d:ℤ)*(d-2*(p:ℤ))*U = (p:ℤ)^2*((3*k-4*(d-2*(p:ℤ)))*p+3*(f-b)) := by
  have s := h 0 (by decide)
  have t := h 1 (by decide)
  have u := h 2 (by decide)
  have v := h 3 (by decide)
  simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,zero_mul,
    one_mul,add_zero] at s t u v
  refine ⟨needed s t dj,?_⟩
  obtain ⟨a,_,_,ea⟩ := s
  obtain ⟨b,lb,ub,eb⟩ := t
  obtain ⟨c,_,_,ec⟩ := u
  obtain ⟨f,lf,uf,ef⟩ := v
  have l := second (p:=(p:ℤ)) (a:=a) (b:=b) (c:=c) dj
    (by rw [← dj];linear_combination -ea-ec+2*eb)
  have r : ((d:ℤ)-2*p)*((f+b-2*c)+2*(p:ℤ)^2)=p*(k*(p:ℤ)+f-b) := by
    rw [show (d:ℤ)-2*p=d-p-p by ring]
    apply second (show (k:ℤ)+1-(j+p)=d-p by omega)
    rw [show (j:ℤ)+p+2*p=j+3*p by ring,show (j:ℤ)+p+p=j+2*p by ring,
      show (d:ℤ)-p-2*p=d-3*p by ring,show (d:ℤ)-p-p=d-2*p by ring]
    rw [← dj]
    linear_combination -eb-ef+2*ec
  obtain ⟨ux,ue⟩ := third l r
  exact ⟨b,f,_,_,lb,ub,lf,uf,ux,ue⟩

theorem div_bound {z : ℤ} (hp : 0 < p) (dp : 2*p < d)
    (g : p.gcd d ∣ 6*m) (nz : z ≠ 0)
    (dd : (d:ℤ)*(d-2*(p:ℤ)) ∣ (p:ℤ)^2*z) :
    d*(d-2*p) ≤ (p.gcd (6*m))^2*z.natAbs := by
  have a : d*(d-2*p) ∣ p^2*z.natAbs := by
    have t : ((d*(d-2*p):ℕ):ℤ) ∣ (p:ℤ)^2*z := by
      rw [Nat.cast_mul,Nat.cast_sub dp.le,Nat.cast_mul,Nat.cast_ofNat]
      exact dd
    simpa only [Int.natAbs_natCast,Int.natAbs_mul,Int.natAbs_pow] using
      Int.natAbs_dvd_natAbs.mpr t
  have e : d*(d-2*p) ∣ (d*(d-2*p)).gcd (p^2)*z.natAbs :=
    dvd_gcd_mul_of_dvd_mul a
  rw [Nat.gcd_comm,factor hp dp.le] at e
  have v := Nat.dvd_gcd (Nat.gcd_dvd_left p d) g
  have q : 0 < (p.gcd (6*m))^2*z.natAbs :=
    Nat.mul_pos (pow_pos (Nat.gcd_pos_of_pos_left _ hp) 2) (Int.natAbs_pos.mpr nz)
  exact Nat.le_of_dvd q (e.trans (mul_dvd_mul (pow_dvd_pow_of_dvd v 2) dvd_rfl))

end A366724.Step
#print axioms A366724.Step.bridge
#print axioms A366724.Step.div_bound
