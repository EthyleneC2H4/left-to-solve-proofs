import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.FinCases

/-! Arithmetic of the diagonal surface in coordinates u=E/D and h=1/(1568 D). -/
namespace A366724.Dawn
open Polynomial

def surface (d e c : ℤ) :=
  c^2 + (43848*d+30*d*e-1568*d^3)*c+
    19041*d^2*e^2+43848*d^2*e-109734912*d*e+784*e^3-613872*e^2

structure Input where
  d : ℤ
  e : ℤ
  c : ℤ
  dp : 1 ≤ d
  ep : 1 ≤ e
  cp : 0 ≤ c
  small : e ≤ d
  bound : d*c ≤ 64*e^2
  eq : surface d e c=0

noncomputable section
abbrev Fn := Input → ℚ
abbrev P := Polynomial ℤ
abbrev Row := ℕ → P

namespace Input
variable (b : Input)

def u := (b.e:ℚ)/b.d
def h := 1/(1568*(b.d:ℚ))
def w := 1568*(b.c:ℚ)/b.e

theorem d1 : 1 ≤ (b.d:ℚ) := by exact_mod_cast b.dp
theorem e1 : 1 ≤ (b.e:ℚ) := by exact_mod_cast b.ep
theorem posd : (0:ℚ) < b.d := by linarith only [b.d1]
theorem pose : (0:ℚ) < b.e := by linarith only [b.e1]

theorem posu : 0 < b.u := div_pos b.pose b.posd
theorem posh : 0 < b.h := div_pos one_pos (mul_pos (by decide) b.posd)
theorem topu : b.u ≤ 1 :=
  (div_le_one b.posd).mpr (by exact_mod_cast b.small)

theorem toph : b.h ≤ 1 :=
  (div_le_one (mul_pos (by decide) b.posd)).mpr (by linarith only [b.d1])

theorem below : b.h ≤ b.u := by
  have k := b.posd
  unfold h u
  field_simp
  linarith only [b.e1]

theorem smallw : |b.w| ≤ 100352 := by
  have v : (b.d:ℚ)*b.c ≤ 64*(b.e:ℚ)^2 := by exact_mod_cast b.bound
  have d := b.posd
  have e := b.pose
  have c : (0:ℚ) ≤ b.c := by exact_mod_cast b.cp
  have s : b.w ≤ 100352*b.u := by
    unfold w u
    field_simp
    linarith only [v]
  rw [abs_of_nonneg (by unfold w;positivity : 0 ≤ b.w)]
  linarith only [s,b.topu]

theorem equation :
    b.w = 19041*b.u +
      b.h*(30*b.u*b.w+1568*(43848+784*b.u^2)) +
      b.h^2*(b.u*b.w^2+1568*43848*b.w-1568^2*(109734912+613872*b.u)) := by
  have d := b.posd
  have e := b.pose
  have t := congrArg (fun a : ℤ ↦ (a:ℚ)) b.eq
  unfold surface at t
  push_cast at t
  unfold w u h
  field_simp
  linarith only [t]

end Input

def atU (p : P) (b : Input) := eval₂ (Int.castRingHom ℚ) b.u p
def bounded (f : Fn) := ∃ k : ℚ, 0 ≤ k ∧ ∀ b, |f b| ≤ k

theorem bdd_point {f : Fn} {c : ℚ} (hp : 0 ≤ c) (hc : ∀ b, |f b| ≤ c) : bounded f :=
  ⟨c,hp,hc⟩

end
end A366724.Dawn
#print axioms A366724.Dawn.Input.equation
