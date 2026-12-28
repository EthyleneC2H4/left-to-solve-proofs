import OMAReductions.R_oeis_a366724_R2

/-! Integer residuals for the nearly diagonal regime of the ordinary equation. -/
namespace A366724.Diagonal

def surf (D E C : ℤ) :=
  C^2+(43848*D+30*D*E-1568*D^3)*C+19041*D^2*E^2+
  43848*D^2*E-109734912*D*E+784*E^3-613872*E^2

def M (D E C : ℤ) := 1568*D*C-19041*E^2
def aux (D E m : ℤ) := 30*m*E+1800542*E^3+68753664*E*D^2
def Z (D E m : ℤ) := 1800542*(aux D E m-1568*m*D^2)+362559681*m*E
def K (D E : ℤ) := 2823249856*D^2+362559681*E
def H (D E m : ℤ) :=
  27573643495714173*m*E^2 - 3241951493764*m^2 - 222896043706548151296*m*D^2 +
    693733045507235981904384*E^2*D^2 + 874668424975752267911135232*E*D^3

variable {D E C m G : ℤ}

theorem small_id (z : surf D E C=0) :
    D^2*M D E C =
      C^2+30*C*D*E+43848*C*D+43848*D^2*E-109734912*D*E+784*E^3-613872*E^2 := by
  unfold surf at z
  unfold M
  linear_combination -z

theorem main_id (z : surf D E C=0) :
    K D E * Z D E (M D E C) = H D E (M D E C) := by
  unfold surf at z
  unfold K Z aux H M
  linear_combination 7970739749404020736*D^2*z

theorem quad_div (a : G ∣ D) (b : G ∣ E) (c : G ∣ C) : G^2 ∣ M D E C := by
  obtain ⟨x,rfl⟩ := a
  obtain ⟨y,rfl⟩ := b
  obtain ⟨z,rfl⟩ := c
  exact ⟨1568*x*z-19041*y^2,by unfold M;ring⟩

theorem cubic_div (a : G ∣ D) (b : G ∣ E) (c : G^2 ∣ m) : G^3 ∣ Z D E m := by
  obtain ⟨x,rfl⟩ := a
  obtain ⟨y,rfl⟩ := b
  obtain ⟨z,rfl⟩ := c
  refine ⟨1800542*(aux x y z-1568*G*z*x^2)+362559681*z*y,?_⟩
  unfold Z aux
  ring

structure Scale (D E C : ℤ) : Prop where
  d : 10^6 ≤ D
  e : 1 ≤ E
  c : 1 ≤ C
  small : 100*E ≤ D^2
  cost : D*C ≤ 64*E^2
  eq : surf D E C=0

namespace Scale
variable (q : Scale D E C)
include q

theorem e100 : 100 ≤ E := by
  have d := q.d
  have c := q.c
  have e := q.e
  by_contra! bad
  have low := mul_le_mul_of_nonneg_left c (by omega : 0 ≤ D)
  nlinarith only [low,d,q.cost,e,bad,mul_nonneg (show 0 ≤ 100-E by omega)
    (show 0 ≤ 100+E by omega)]

theorem M_pos : 0 < M D E C := by
  have d := q.d
  have c := q.c
  have e := q.e
  have a := mul_le_mul_of_nonneg_right q.small (by omega : 0 ≤ E)
  have b := mul_le_mul_of_nonneg_right d (by positivity : 0 ≤ D*E)
  have i : 0 < D^2*M D E C := by
    rw [small_id q.eq]
    linarith only [a,b,sq_nonneg C,show 0 ≤ C*D*E by positivity,show 0 ≤ C*D by positivity,
      show 0 < D*E by positivity,show 0 ≤ E^3 by positivity]
  exact pos_of_mul_pos_right i (sq_nonneg D)

theorem M_size :
    D^2*M D E C ≤ 72000*D^2*E + 2800*E^3 := by
  have d := q.d
  have c := q.c
  have e := q.e
  have a := mul_le_mul_of_nonneg_right q.small (by omega : 0 ≤ E)
  have b : 100*C ≤ 64*D*E := by
    apply le_of_mul_le_mul_left _ (by omega : 0 < D)
    linarith only [a,q.cost]
  have f := mul_le_mul_of_nonneg_right b (by omega : 0 ≤ C)
  have g := mul_le_mul_of_nonneg_right q.cost (by omega : 0 ≤ E)
  rw [small_id q.eq]
  linarith only [f,g,q.cost,a,show 0 ≤ D*E by positivity,show 0 ≤ E^3 by positivity,
    show 0 ≤ D^2*E by positivity,sq_nonneg E]

theorem M_simple : M D E C ≤ 750*E^2 := by
  have d := q.d
  have e := q.e
  have a := mul_le_mul_of_nonneg_right q.e100 (by positivity : 0 ≤ D^2*E)
  have b := mul_le_mul_of_nonneg_right q.small (sq_nonneg E)
  apply le_of_mul_le_mul_left _ (by positivity : 0 < D^2)
  linarith only [a,b,q.M_size,show 0 ≤ D^2*E^2 by positivity]

end Scale
end A366724.Diagonal
#print axioms A366724.Diagonal.main_id
#print axioms A366724.Diagonal.cubic_div
#print axioms A366724.Diagonal.Scale.M_simple
