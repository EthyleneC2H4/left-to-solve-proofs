import QuadRational

/-! A polynomial root of the quadratic balance on an affine plane forces a split section. -/
namespace A366724.Horizon
open Planes

def bal (d y w t : ℚ) :=
  w^2+(6*(y-d)^2-58*t^2)*w+quartic t (y-d)-quartic t y

def rootForm (g h i d t : ℚ) := g*d^2+h*d*t+i*t^2

def lineForm (a b d t : ℚ) := a*d+b*t

def test (a b g h i d t : ℚ) := bal d (lineForm a b d t) (rootForm g h i d t) t

variable {a b g h i : ℚ}

theorem scaling (d t : ℚ) :
    test a b g h i (d*t) t=t^4*test a b g h i d 1 := by
  unfold test bal lineForm rootForm quartic
  ring

theorem infinity (e : ∀ d, test a b g h i d 1=0) (d : ℚ) :
    test a b g h i d 0=0 := by
  have k := e 0
  have u := e d
  have v := e (-d)
  have r := e (2*d)
  have s := e (-2*d)
  unfold test bal lineForm rootForm quartic at *
  linear_combination (r+s-4*u-4*v+6*k)/24

theorem all_times (e : ∀ d, test a b g h i d 1=0) (d t : ℚ) :
    test a b g h i d t=0 := by
  by_cases v : t=0
  · rw [v];exact infinity e _
  have r := scaling (a:=a) (b:=b) (g:=g) (h:=h) (i:=i) (d/t) t
  rwa [div_mul_cancel₀ d v,e,mul_zero] at r

def quad (u v g h k : ℚ) : Form :=
  ⟨(u+v+g)/4,-g,(-u+v+g)/2,-h/2,g,-g,h,(u+v+g)/4,-h/2,k⟩

theorem eval_quad (u v g h k x y z t : ℚ) :
    (quad u v g h k).eval x y z t =
    u*((z-x)/2)^2+v*((x+z)/2)^2+rootForm g h k (y-(x+z)/2) t := by
  unfold quad Form.eval rootForm
  ring

theorem split (e : ∀ d, test a b g h i d 1=0) :
    Section a (2-2*a) a (2*b) := by
  refine ⟨quad 2 0 (-2*g) (-2*h) (-2*i),quad 1 6 g h (i-58),?_⟩
  intro x y z t onplane
  let d := y-(x+z)/2
  have u := all_times e d t
  have r : lineForm a b d t=y := by
    unfold lineForm d
    linarith only [onplane]
  rw [test,r] at u
  rw [eval_quad,eval_quad]
  unfold bal d rootForm quartic at *
  linear_combination 2*u

theorem no_test (e : ∀ d, test a b g h i d 1=0) : False := by
  have u := (rational_iff.mp (split e)).2.1
  linarith only [u]

end A366724.Horizon
#print axioms A366724.Horizon.no_test
