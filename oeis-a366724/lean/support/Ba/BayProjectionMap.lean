import BayClass

/-! A linear fractional map from the two-to-one plane cubic to its Weierstrass model. -/
namespace A366724.Bay
open Elm

def plane (x m : ℤ) := x^3-47*x*m^2-144*m^3-29*x+192
def den (x m : ℤ) := 5*x+126*m-318
def line (x m : ℤ) := 2176*x-7509*m-20057
def num (x m : ℤ) := 2*(25577*x-103590*m-206658)
def quad (x m : ℤ) := 24*(-243307062*m^2-27809101*m*x+7372566*x^2-9039909*x+18507510)

theorem image_eq (x m : ℤ) :
    quad x m^2-den x m*F (num x m) (den x m)=
    2304*(-106151064936534*m+13300217696359*x-8223297860394)*plane x m := by
  unfold F plane den num quad
  ring

theorem shift_eq (x m : ℤ) : num x m+214*den x m=24*line x m := by
  unfold num den line
  ring

variable {x m : ℤ}
theorem image (h : plane x m=0) (v : den x m ≠ 0) :
    ((quad x m:ℚ)/(den x m:ℚ)^2)^2=cubic ((num x m:ℚ)/(den x m:ℚ)-2) := by
  have q : quad x m^2=den x m*F (num x m) (den x m) := by
    have y := image_eq x m
    rwa [h,mul_zero,sub_eq_zero] at y
  have t := congrArg (Int.castRingHom ℚ) q
  simp only [F,map_pow,map_mul,map_sub,map_ofNat,Int.coe_castRingHom] at t
  have n : (den x m:ℚ) ≠ 0 := by exact_mod_cast v
  unfold cubic
  field_simp
  linear_combination t

theorem transfer (h : plane x m=0) (v : den x m ≠ 0) :
    ∃ P : Base, den x m*(P.u+214*P.v)=24*line x m*P.v := by
  obtain ⟨P,k,_⟩ := model (image h v)
  have e := P.index
  rw [k,sub_add_cancel] at e
  have l : (den x m:ℚ) ≠ 0 := by exact_mod_cast v
  have w : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have z : num x m*P.v=P.u*den x m := by exact_mod_cast (div_eq_div_iff l w).mp e
  refine ⟨P,?_⟩
  rw [← shift_eq]
  linear_combination -z

def edge (l w : ℤ) :=
  8762203*l^2-35866*l*w+7639777300*l-1457*w^2-81256874*w+1682445297172
def branch (w : ℤ) := 6*w^2+824352*w+28314842496

theorem edge_eq (e : plane x m=0) :
    den x m*edge (den x m) (line x m)=line x m*branch (line x m) := by
  unfold den edge line branch
  unfold plane at e
  linear_combination -97169981841*e

end A366724.Bay
#print axioms A366724.Bay.transfer
#print axioms A366724.Bay.edge_eq
