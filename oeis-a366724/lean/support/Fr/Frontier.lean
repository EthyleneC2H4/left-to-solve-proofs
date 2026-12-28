import ResidueOut
import DawnData
import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Analysis.SpecificLimits.Basic

/-! Limits in the ratio E/D, over the rationals with their usual topology. -/
namespace A366724.Horizon
open Filter Topology Polynomial Dawn
noncomputable section

def dx (v : Input) := (v.d:ℚ)
def ex (v : Input) := (v.e:ℚ)
def cx (v : Input) := (v.c:ℚ)
def atB (p : V) (v : Input) := atDE (dx v) (ex v) p
def atU (p : V) (v : Input) := atDE v.u (dx v) p
def read (p : Pair V) (v : Input) := value p (dx v) (ex v) (cx v)
def shadow (p : Pair V) (v : Input) :=
  value p (dx v) (ex v) (atB L v-cx v)

variable {l : Filter Input} {m n : ℕ}

theorem dxp (v : Input) : 0 < dx v := v.posd
theorem exp (v : Input) : 0 < ex v := v.pose
theorem cp (v : Input) : 0 ≤ cx v := by unfold cx;exact_mod_cast v.cp
theorem left (v : Input) : v.u*dx v=ex v := div_mul_cancel₀ _ v.posd.ne'
theorem on_surface (v : Input) : PointOn (dx v) (ex v) (cx v) := by
  have k := congrArg (fun s : ℤ ↦ (s:ℚ)) v.eq
  unfold surface at k
  push_cast at k
  simp only [PointOn,L,K,map_sub,map_mul,map_add,map_pow,map_ofNat,read_D,read_E,cx,dx,ex]
  linear_combination k

theorem map_e (d e : ℚ) (p : U) : atDE d e (p.map C)=eval e p := by
  induction p using Polynomial.induction_on' with
  | add p q h k => rw [Polynomial.map_add,map_add,h,k,eval_add]
  | monomial n s =>
    rw [← C_mul_X_pow_eq_monomial]
    simp [Polynomial.map_mul,Polynomial.map_pow]

theorem lift_B (p : V) (v : Input) : atU (liftAt 1 p) v=atB p v := by
  unfold atU atB
  induction p using Polynomial.induction_on' with
  | add p q h k => rw [map_add,map_add,h,k,map_add]
  | monomial n r =>
    rw [← C_mul_X_pow_eq_monomial]
    simp only [map_mul,map_pow,lift_C,lift_X,map_e,read_C,read_E,eval_X,pow_one,left]

abbrev Small (l : Filter Input) := Tendsto Input.u l (𝓝 0)

theorem Small.invD (h : Small l) :
    Tendsto (fun v ↦ (dx v)⁻¹) l (𝓝 0) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
  · exact fun v ↦ (inv_pos.mpr (dxp v)).le
  intro v
  change (dx v)⁻¹ ≤ v.u
  rw [← one_div,Input.u]
  exact div_le_div_of_nonneg_right v.e1 v.posd.le

theorem Small.u_pow (h : Small l) (e : 0 < n) :
    Tendsto (fun v ↦ v.u^n) l (𝓝 0) := by
  simpa only [zero_pow e.ne'] using h.pow n

theorem Small.c_ratio (h : Small l) :
    Tendsto (fun v ↦ cx v/dx v) l (𝓝 0) := by
  have k := (tendsto_const_nhds (x:=(64:ℚ))).mul (h.u_pow (n:=2) (by decide))
  rw [mul_zero] at k
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds k
  · exact fun v ↦ div_nonneg (cp v) (dxp v).le
  intro v
  change cx v/dx v ≤ 64*v.u^2
  have t : dx v*cx v ≤ 64*ex v^2 := by unfold dx cx ex;exact_mod_cast v.bound
  rw [← left] at t
  apply (div_le_iff₀ (dxp v)).mpr
  apply le_of_mul_le_mul_left _ (dxp v)
  linear_combination t

end
end A366724.Horizon
#print axioms A366724.Horizon.Small.c_ratio
#print axioms A366724.Horizon.lift_B
