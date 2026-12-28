import ResidueBarrier

/-! Evaluation on a rational point of the residual surface. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

def atDE (d e : ℚ) : V →+* ℚ := eval₂RingHom (evalRingHom d) e

@[simp] theorem read_C (d e : ℚ) (p : U) : atDE d e (C p)=eval d p := by
  change eval₂ _ _ (C p)=_
  rw [eval₂_C]
  rfl
@[simp] theorem read_scalar (d e a : ℚ) : atDE d e (scalar a)=a := by simp [scalar]
@[simp] theorem read_D (d e : ℚ) : atDE d e D=d := by simp [D]
@[simp] theorem read_E (d e : ℚ) : atDE d e X=e := by
  change eval₂ _ _ X=_
  rw [eval₂_X]

def value (p : Pair V) (d e z : ℚ) := atDE d e p.a+atDE d e p.b*z
def PointOn (d e z : ℚ) := z^2-atDE d e L*z+atDE d e K=0

variable {d e z : ℚ} {p q : Pair V}

theorem norm_value (p : Pair V) (h : PointOn d e z) :
    atDE d e (p.norm L K)=value p d e z*value p d e (atDE d e L-z) := by
  rw [Pair.lift_norm]
  exact Pair.norm_factor (p.lift _) h

theorem cross_zero (a : value p d e z=0) (b : value q d e z=0) :
    atDE d e (p.cross q)=0 := by
  rw [Pair.cross,map_sub,map_mul,map_mul]
  unfold value at a b
  linear_combination atDE d e q.b*a - atDE d e p.b*b

def takeOff (p : Pair V) (t : ℚ) := p.shift (scalar (-t))

theorem value_off {t : ℚ} (v : value p d e z=t) : value (takeOff p t) d e z=0 := by
  simp only [takeOff,Pair.shift,value,map_add,read_scalar]
  unfold value at v
  linear_combination v

theorem no_factor {t x : ℚ} {R : U} {J : V} (v : p.a.coeff 0=0) (u : t ≠ 0)
    (h : (takeOff p t).norm L K=(X-C R)*J) (w : J.eval R ≠ 0)
    (a : Layer R 2 x) (nx : x ≠ 0) : False := by
  obtain ⟨z,f,b⟩ := simple_point h w
  exact no_section f (a.full nx) (coprime_coordinate (b:=p.b.eval R) u v
    (by simpa only [takeOff,Pair.shift,scalar,eval_add,eval_C,eval_neg,map_neg,sub_eq_add_neg] using b))

end
end A366724.Horizon
#print axioms A366724.Horizon.no_factor

