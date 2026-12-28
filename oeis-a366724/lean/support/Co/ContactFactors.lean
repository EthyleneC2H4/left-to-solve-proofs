import ContactHeight
namespace A366724.Contact
open A366724.Moving
variable {a m d : ℕ}

def U (m d : ℕ) := m / common m d
def V (m d : ℕ) := d / common m d
def T (m d : ℕ) := d / cap m d
def N (m d : ℕ) := m^2 / cap m d
def factor (m d k : ℕ) := V m d + k*U m d

theorem decomp (m d : ℕ) :
    common m d*U m d=m ∧ common m d*V m d=d ∧ cap m d*T m d=d ∧ cap m d*N m d=m^2 :=
  ⟨Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _),Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _),
    Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _),Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)⟩

theorem raw (m d k : ℕ) : common m d*factor m d k=d+k*m := by
  obtain ⟨e,r,_⟩ := decomp m d
  rw [factor,mul_add,r,mul_left_comm (common m d) k,e]

namespace Hit
variable (h : Hit a m d)
include h

theorem cp : 0 < common m d := Nat.gcd_pos_of_pos_right _ h.hl
theorem gp : 0 < cap m d := Nat.gcd_pos_of_pos_left _ h.positive

theorem up : 0 < U m d := by
  have u := h.hl
  have e := (decomp m d).1
  exact Nat.pos_of_ne_zero (by intro v;rw [v,mul_zero] at e;omega)

theorem tp : 0 < T m d := by
  have u := h.positive
  have e := (decomp m d).2.2.1
  exact Nat.pos_of_ne_zero (by intro v;rw [v,mul_zero] at e;omega)

theorem primitive : Nat.Coprime (V m d) (U m d) :=
  Nat.coprime_div_gcd_div_gcd h.cp

theorem cancel : Nat.Coprime (T m d) (N m d) :=
  Nat.coprime_div_gcd_div_gcd h.gp

theorem tv : T m d ∣ V m d := by
  apply (Nat.mul_dvd_mul_iff_left h.cp).mp
  rw [(decomp m d).2.1]
  exact (mul_dvd_mul (common_dvd m d) (dvd_refl _)).trans (dvd_of_eq (decomp m d).2.2.1)

theorem normalized :
    (T m d:ℤ)*R a d=2*(N m d:ℤ)*bend a m d := by
  apply mul_left_cancel₀ (Int.natCast_ne_zero.mpr h.gp.ne')
  have u := h.eqn
  unfold kernel at u
  obtain ⟨_,_,l,t⟩ := decomp m d
  have f : (cap m d:ℤ)*T m d=d := by exact_mod_cast l
  have g : (cap m d:ℤ)*N m d=(m:ℤ)^2 := by exact_mod_cast t
  linear_combination u+R a d*f-2*bend a m d*g

theorem split :
    T m d ∣ (2*bend a m d).natAbs ∧ N m d ∣ (R a d).natAbs := by
  have e := congrArg Int.natAbs h.normalized
  simp only [Int.natAbs_mul,Int.natAbs_natCast] at e
  constructor
  · apply h.cancel.dvd_of_dvd_mul_left
    rw [Int.natAbs_mul,← mul_assoc,mul_comm (N m d),← e]
    exact dvd_mul_right _ _
  apply h.cancel.symm.dvd_of_dvd_mul_left
  rw [e,mul_comm _ (N m d),mul_assoc]
  exact dvd_mul_right _ _

theorem tangent_part : common m d ∣ V m d*(C a).natAbs := by
  have f : common m d ∣ m+d :=
    dvd_add (Nat.gcd_dvd_right d m) (Nat.gcd_dvd_left d m)
  have u := tangent (d:=d) (translate (a:=a) (h:=m+d) (l:=m)
    (by linarith only [h.eq])) (by omega) f (dvd_add f (Nat.gcd_dvd_right d m))
  apply (Nat.mul_dvd_mul_iff_left h.cp).mp
  rw [← sq,← mul_assoc,(decomp m d).2.1]
  exact u

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.split
#print axioms A366724.Contact.Hit.tangent_part
