import FreshPick

namespace A366724.Fresh
open Contact Secant

variable {a m d p q r z W : ℕ}

theorem all_factors (e : Hit a m d) (f : Four a m d) :
    ∃ p q r z i j k l : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ z.Prime ∧
      7 < p ∧ 7 < q ∧ 7 < r ∧ 7 < z ∧ Squarefree (p*q*r*z) ∧
      U m d=p*i ∧ V m d+U m d=q*j ∧ V m d+2*U m d=r*k ∧ Z a m d=z*l ∧
      i*p+j*q=k*r ∧ p*q*r*z ∣ total a m d ∧
      common m d*i*j*k*l ∣ 48*(total a m d/(p*q*r*z)) := by
  obtain ⟨p,q,r,z,hp,hq,hr,hz,x,y,b,c,⟨i,u⟩,⟨j,v⟩,⟨k,w⟩,⟨l,f⟩,t,s⟩ := f
  have pp : 0 < p*q*r*z := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hp.pos hq.pos) hr.pos) hz.pos
  have h := product e
  rw [pack,factor,factor,one_mul,v,w,u,f] at h
  refine ⟨p,q,r,z,i,j,k,l,hp,hq,hr,hz,x,y,b,c,s,u,v,w,f,?_,t,?_⟩
  · linarith only [u,v,w]
  apply Nat.dvd_of_mul_dvd_mul_left pp
  rw [mul_left_comm (p*q*r*z) 48, Nat.mul_div_cancel' t]
  rw [show p*q*r*z*(common m d*i*j*k*l)=
      common m d*(p*i*(q*j)*(r*k))*(z*l) by ring]
  exact h

theorem foreign {n : ℕ} (v : ¬p ∣ 48)
    (s : Squarefree W) (h : p*n ∣ 48*W) : ¬ p ∣ n := by
  intro y
  have d := (mul_dvd_mul (dvd_refl p) y).trans h
  have t := s.dvd_of_squarefree_of_mul_dvd_mul_left d
  exact v t

theorem isolated (e : Hit a m d) (s : Squarefree (total a m d))
    (hp : z.Prime) (v : ¬z ∣ 48) (u : z ∣ Z a m d) :
    ¬ z ∣ (m+d)*m*(m+d+m) := by
  have h : ¬ z ∣ common m d*pack m d := foreign v s
    ((mul_dvd_mul u (dvd_refl _)).trans (by rw [mul_comm];exact product e))
  rw [hp.dvd_mul,not_or] at h
  have f : common m d*(V m d+U m d)=m+d := by rw [mul_add,(decomp m d).1,(decomp m d).2.1,add_comm]
  have g : common m d*(V m d+2*U m d)=m+d+m := by
    rw [mul_add,mul_left_comm (common m d) 2,(decomp m d).1,(decomp m d).2.1]
    omega
  have t : (m+d)*m*(m+d+m)=common m d^3*pack m d := by
    rw [pack,factor,factor,one_mul,show common m d^3*(U m d*(V m d+U m d)*(V m d+2*U m d))=
      (common m d*(V m d+U m d))*(common m d*U m d)*(common m d*(V m d+2*U m d)) by ring,
      f,g,(decomp m d).1]
  rw [t,hp.dvd_mul]
  exact not_or.mpr ⟨fun a ↦ h.1 (hp.dvd_of_dvd_pow a),h.2⟩

end A366724.Fresh
#print axioms A366724.Fresh.all_factors
#print axioms A366724.Fresh.isolated

