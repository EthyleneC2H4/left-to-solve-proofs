import MesaTwo
import ValeNear
import ValeModel
namespace A366724.Vale.Mesa
noncomputable section

def U (m : ℤ) := 55*m-63
def Wd (x : ℤ) := 55*x-450
def slope (x m : ℤ) : ℚ := (U m:ℚ)/Wd x
def hX (x y : ℤ) := xp x y-xn x y
def X (t : ℚ) := xp 1 t-xn 1 t
def D (t : ℚ) := dp 1 t-dn 1 t
def A (t : ℚ) := 1-111*t^2-1600*t^3
def B (t : ℚ) := 1350-13986*t-352350*t^2
def C (t : ℚ) := -622584-25344900*t

theorem plane_identity (w t : ℚ) :
    let u := (w+450)/55
    let v := (w*t+63)/55
    55^3*(u^3-111*u*v^2-1600*v^3-261*u+5184)=w*(A t*w^2+B t*w+C t) := by
  dsimp only
  unfold A B C
  ring

def G (t : ℚ) := -1426834601054802156096000000000*t^6 -516567864878286387724800000000*t^5+
   5433369205040149824000000000*t^4-5578715819378781573120000000*t^3-
   1005714578652019619328000000*t^2-73671058541758637076480000*t+589429320030732791808000

theorem quartic (t : ℚ) : B t^2-4*A t*C t=396*D t := by
  unfold A B C D dp dn
  ring

set_option maxHeartbeats 2500000 in
theorem projection (t : ℚ) : G t^2=(64*165^3)^2*396^3*Elm.F (X t) (D t) := by
  unfold G Elm.F X D xp xn dp dn
  ring

variable {x m : ℤ}

theorem square (h : Beam.plane x m=0) (wp : 0 < Wd x) :
    ∃ z : ℚ, z^2=396*D (slope x m) := by
  let w : ℚ := Wd x
  let t := slope x m
  have wz : w ≠ 0 := by unfold w;exact_mod_cast wp.ne'
  have p := plane_identity w t
  dsimp only at p
  have a : (w+450)/55=x := by unfold w Wd;push_cast;ring
  have b : (w*t+63)/55=m := by
    rw [show w*t=U m from mul_div_cancel₀ _ wz]
    unfold U;push_cast;ring
  have s : (x:ℚ)^3-111*x*(m:ℚ)^2-1600*(m:ℚ)^3-261*x+5184=0 := by
    unfold Beam.plane at h
    exact_mod_cast h
  rw [a,b,s,mul_zero] at p
  have f := (mul_eq_zero.mp p.symm).resolve_left wz
  refine ⟨2*A t*w+B t,?_⟩
  change (2*A t*w+B t)^2=396*D t
  rw [← quartic]
  linear_combination 4*A t*f

theorem on_curve {t z : ℚ} (e : z^2=396*D t) (p : 0 < D t) :
    (G t/(64*165^3*z^3))^2=cubic (X t/D t) := by
  have n : z ≠ 0 := by intro r;rw [r] at e;nlinarith
  have f : z^6=396^3*D t^3 := by rw [show 6=2*3 by decide,pow_mul,e,mul_pow]
  have y := projection t
  unfold Elm.F at y
  unfold cubic
  rw [div_pow,mul_pow,← pow_mul,show 3*2=6 by decide,f]
  field_simp
  linarith only [y]

theorem fraction {x y : ℤ} (w : 0 < x) :
    X ((y:ℚ)/x)*x^4=(hX x y:ℚ) := by
  have p : (0:ℚ) < x := by exact_mod_cast w
  unfold X hX xp xn
  push_cast
  field_simp

end
end A366724.Vale.Mesa
#print axioms A366724.Vale.Mesa.square
#print axioms A366724.Vale.Mesa.on_curve
#print axioms A366724.Vale.Mesa.fraction

