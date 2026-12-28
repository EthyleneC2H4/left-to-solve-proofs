import ResidueDegree
import ResiduePlane

/-! The balance equation rules out the remaining polynomial section. -/
namespace A366724.Horizon
open Polynomial
noncomputable section
variable {R z l : U}

def remnant (R : U) :=
  19041*X^2*R + 43848*X^2-109734912*X+784*R^2-613872*R

theorem split_K (p : U) : K.eval p=p*remnant p := by
  change evalRingHom p K=_
  simp only [K,D,remnant,map_sub,map_add,map_mul,map_pow,map_ofNat,
    coe_evalRingHom,eval_C,eval_X]
  ring

theorem cancelled (h : z^2-L.eval R*z+K.eval R=0) (r : R ≠ 0)
    (e : L.eval R-z=R*l) : remnant R - (L.eval R-R*l)*l=0 := by
  rw [split_K] at h
  apply mul_left_cancel₀ r
  rw [mul_zero]
  linear_combination h+(z-R*l)*e

theorem to_balance (d r k : ℚ)
    (u : 19041*d^2*r+43848*d^2-109734912*d+784*r^2-613872*r-
      (1568*d^3-30*d*r-43848*d-r*k)*k=0) :
    let y := (239*d+k)/252
    bal d y ((2*r+7*d^2+18*d*y)/27) 1=0 := by
  dsimp only [bal,Planes.quartic]
  linear_combination u/142884

theorem no_section (h : z^2-L.eval R*z+K.eval R=0) (r : R.natDegree=2)
    (u : IsCoprime R z) : False := by
  obtain ⟨f,b,g⟩ := linear_coordinate h r u
  have k := cancelled h (fun x ↦ by rw [x,natDegree_zero] at r;omega) g
  let a := (239+f.coeff 1)/252
  let v := (f.coeff 0)/252
  let x := (2*R.coeff 2+7+18*a)/27
  let y := (2*R.coeff 1+18*v)/27
  let w := 2*R.coeff 0/27
  apply no_test (a:=a) (b:=v) (g:=x) (h:=y) (i:=w)
  intro d
  have d1 : eval d f=f.coeff 0+f.coeff 1*d := by
    rw [eval_eq_sum_range' (show f.natDegree < 2 by omega)]
    simp [Finset.sum_range_succ]
  have d2 : eval d R=R.coeff 0+R.coeff 1*d+R.coeff 2*d^2 := by
    rw [eval_eq_sum_range' (show R.natDegree < 3 by omega)]
    simp [Finset.sum_range_succ]
  have i : lineForm a v d 1=(239*d+eval d f)/252 := by
    rw [d1];unfold lineForm a v;ring
  have j : rootForm x y w d 1=(2*eval d R+7*d^2+18*d*lineForm a v d 1)/27 := by
    rw [d2];unfold rootForm x y w lineForm;ring
  rw [test,j,i]
  apply to_balance
  have e := congrArg (evalRingHom d) k
  have t : eval R L=1568*X^3-30*X*R-43848*X := by
    change evalRingHom R L=_
    simp only [L,D,map_sub,map_mul,map_pow,map_ofNat,coe_evalRingHom,eval_C,eval_X]
  rw [t] at e
  simp only [remnant,map_sub,map_add,map_mul,map_pow,map_ofNat,map_zero,
    coe_evalRingHom,eval_X] at e
  exact e

end
end A366724.Horizon
#print axioms A366724.Horizon.no_section
