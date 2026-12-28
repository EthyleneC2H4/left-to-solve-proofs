import StoneMinor
namespace A366724.Stone

def quad (b : ℤ) := 6*b^2+6*b-13

def err (b g u v : ℤ) :=
  ((u+v)^2+u^2)*quad b-(4*b+2)*g*((u+v)^3-u^3)+g^2*((u+v)^4+u^4)

theorem step (b g u v : ℤ) :
    P (b-g*(u+v))+P (b+g*u)-2*P b=g*(g*err b g u v-2*v*der b) := by
  unfold P err der quad
  ring

theorem combine (b : ℤ) :
    (224443:ℤ)=(-348*b^2-2076*b+731)*quad b+(1044*b+5706)*der b := by
  unfold der quad
  ring

variable {b g u v k l w G : ℤ}

theorem extra (co : IsCoprime u v) (q : l*v=g*w)
    (hg : G ∣ g) (hd : G ∣ der b) (c : G ∣ l*err b g u v) : G ∣ l*224443 := by
  have h : G ∣ l*v := by rw [q];exact dvd_mul_of_dvd_left hg _
  have e : G ∣ 2*(l*quad b)*u^2 := by
    have t : l*err b g u v - (l*v)*((2*u+v)*quad b) -
        g*(l*(-(4*b+2)*((u+v)^3-u^3)+g*((u+v)^4+u^4))) = 2*(l*quad b)*u^2 := by
      unfold err
      ring
    rw [← t]
    exact dvd_sub (dvd_sub c (dvd_mul_of_dvd_left h _)) (dvd_mul_of_dvd_left hg _)
  have d : G ∣ l*quad b*u^2 := (parity b).of_isCoprime_of_dvd_left hd |>.dvd_of_dvd_mul_left
    (by rwa [← mul_assoc])
  obtain ⟨i,j,p⟩ := co.pow_left (m:=2)
  have z : G ∣ l*quad b := by
    have y := dvd_add (dvd_mul_of_dvd_right d i)
      (dvd_mul_of_dvd_right (dvd_mul_of_dvd_right h (quad b)) j)
    rwa [show i*(l*quad b*u^2)+j*(quad b*(l*v))=l*quad b by
      linear_combination l*quad b*p] at y
  rw [combine b,mul_add,mul_left_comm,mul_left_comm l]
  exact dvd_add (dvd_mul_of_dvd_right z _) (dvd_mul_of_dvd_right (dvd_mul_of_dvd_right hd _) _)

theorem restrict (nz : g ≠ 0) (kz : k ≠ 0) (cr : IsCoprime l w) (co : IsCoprime u v)
    (e : g=k*l) (p : v=k*w)
    (eq : P (b-g*(u+v))+P (b+g*u)=2*P b) :
    l ∣ 2*der b ∧ ∀ G : ℤ, G ∣ g → G ∣ der b → G ∣ l*224443 := by
  have r := step b g u v
  rw [eq,sub_self] at r
  have t := sub_eq_zero.mp ((mul_eq_zero.mp r.symm).resolve_left nz)
  have y : l*err b g u v=w*(2*der b) := by
    apply mul_left_cancel₀ kz
    rw [← mul_assoc,← e,← mul_assoc,← p]
    linear_combination t
  have a : l ∣ w*(2*der b) := by rw [← y];exact dvd_mul_right _ _
  refine ⟨cr.dvd_of_dvd_mul_left a,?_⟩
  intro i s f
  apply extra co (show l*v=g*w by rw [e,p];ring) s f
  rw [y]
  exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right f _) _

end A366724.Stone
#print axioms A366724.Stone.restrict
