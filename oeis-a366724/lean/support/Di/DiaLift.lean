import DiaSigns
import R2Now
namespace A366724.Diagonal
open Quartic

theorem broad_cost {A D E : ℤ} (hd : 1800 ≤ D) (ha : 5*D ≤ A) (he : 1 ≤ E)
    (eq : smallC A D E * den A D = residue D E) (le : E ≤ D^2) :
    D*smallC A D E ≤ 64*E^2 := by
  have hp := residual_pos hd ha he eq
  have num : residue D E < 64000*D^2*E := by
    have d : D^2 ≤ D^2*E := by nlinarith [mul_le_mul_of_nonneg_left he (sq_nonneg D)]
    have e : E^2 ≤ D^2*E := by rw [sq E]; exact mul_le_mul_of_nonneg_right le (by omega)
    unfold residue
    linarith only [d,e,he,hd,show 0 ≤ D^2*E by positivity]
  have q : 1000*D ≤ den A D := by unfold den; omega
  have u := mul_le_mul_of_nonneg_left q (show 0 ≤ smallC A D E by omega)
  have w : smallC A D E < 64*D*E := by
    apply lt_of_mul_lt_mul_right _ (by omega : 0 ≤ 1000*D)
    linarith only [u,eq,num]
  have low : 1000*D^3 < den A D * E := by
    have l1 : D*E ≤ D^3 := by rw [pow_succ' D 2]; exact mul_le_mul_of_nonneg_left le (by omega)
    have l2 := mul_le_mul_of_nonneg_right hd (sq_nonneg D)
    have l3 : D ≤ D^2 := by nlinarith
    unfold smallC at w
    linarith only [w,l1,l2,l3,sq_nonneg D]
  have small := mul_lt_mul_of_pos_right num (show 0 < E by omega)
  rw [← eq] at small
  have big := mul_lt_mul_of_pos_left low (show 0 < smallC A D E by omega)
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 1000*D^2)
  linarith only [small,big]

variable {A D E L l G : ℤ}

theorem scale_of (hd : 10^6 ≤ D) (ha : L < A) (hl : 25*D ≤ L)
    (he : 1 ≤ E) (ef : defect A D L = -2*E)
    (eq : smallC A D E * den A D = residue D E) :
    Scale D E (smallC A D E) ∧ E*L^2 ≤ 6*D^4 := by
  have d : 1800 ≤ D := by omega
  have a : 5*D ≤ A := by omega
  have x := error_upper d a he ef eq
  have t := pow_le_pow_left₀ (show 0 ≤ 25*D by omega) hl 2
  have s : 100*E ≤ D^2 := by
    apply le_of_mul_le_mul_left _ (by positivity : 0 < D^2)
    linarith only [x,mul_le_mul_of_nonneg_left t (show 0 ≤ E by omega),
      show 0 ≤ D^4 by positivity]
  have on : surf D E (smallC A D E)=0 := by
    have k := third_identity eq
    unfold surf
    unfold mismatch thirdR at k
    linarith only [k]
  exact ⟨⟨hd,he,residual_pos d a he eq,s,broad_cost d a he eq (by omega),on⟩,x⟩

theorem divisors (p : L=D+2*l) (ef : defect A D L= -2*E)
    (gd : G ∣ D) (gl : G ∣ 54*l^2) : G ∣ E ∧ G ∣ smallC A D E := by
  have i : E = 54*l^2 + D*(10*D+54*l-9*A) := by
    unfold defect at ef
    rw [p] at ef
    linarith only [ef]
  have ge : G ∣ E := i.symm ▸ dvd_add gl (dvd_mul_of_dvd_left gd _)
  refine ⟨ge,?_⟩
  rw [show smallC A D E = D*(1568*D^2-43848-30*E) - den A D*E by unfold smallC; ring]
  exact dvd_sub (dvd_mul_of_dvd_left gd _) (dvd_mul_of_dvd_right ge _)

def bound (D L G : ℤ) : Prop :=
  G^3*L^4 ≤ 10^20*D^8 ∨ G^3*L^10 ≤ 10^15*D^16

theorem strength (hd : 10^6 ≤ D) (ha : L < A) (hl : 25*D ≤ L)
    (p : L=D+2*l) (eq : balance A D L=0)
    (gp : 0 < G) (gd : G ∣ D) (gl : G ∣ 54*l^2) : bound D L G := by
  obtain ⟨E,he,ef,rel⟩ := integer_error (by omega : 7 ≤ D) (by omega) p eq
  obtain ⟨q,t⟩ := scale_of hd ha hl he ef rel
  obtain ⟨ge,gc⟩ := divisors p ef gd gl
  have lp : 0 ≤ L := by omega
  rcases q.alternative gp gd ge gc with h|h
  · left
    have r := mul_le_mul_of_nonneg_right h (show 0 ≤ L^4 by positivity)
    have s := pow_le_pow_left₀ (show 0 ≤ E*L^2 by positivity) t 2
    linarith only [r,s,show 0 ≤ D^8 by positivity]
  right
  have r := mul_le_mul_of_nonneg_right h (show 0 ≤ L^10 by positivity)
  have s := pow_le_pow_left₀ (show 0 ≤ E*L^2 by positivity) t 5
  apply le_of_mul_le_mul_left _ (by positivity : 0 < D^4)
  linarith only [r,s,show 0 ≤ D^20 by positivity]

end A366724.Diagonal
#print axioms A366724.Diagonal.strength
