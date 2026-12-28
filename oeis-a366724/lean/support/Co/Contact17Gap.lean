import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
namespace A366724.Jet

def numU (a b : ℤ) :=
  1536*(332722209184111906151947*a+116375523921268199090151*b)
def numV (a b : ℤ) :=
  100663296*(7558395828008529883*a-7440369168951378264*b)
def denU : ℤ := 64184490614494328997235037
def denV : ℤ := 6007415377711291876588501

noncomputable def U (a b : ℤ) := (numU a b:ℝ)/denU
noncomputable def V (a b : ℤ) := (numV a b:ℝ)/denV

def gap (a b : ℤ) :=
  numU a b^3*denV - numV a b*denU^3

set_option maxRecDepth 6000 in
set_option maxHeartbeats 10000000 in
theorem small :
    ∀ i j : Fin 19,
      let a := (i.val:ℤ)-9
      let b := (j.val:ℤ)-9
      (a ≠ 0 ∨ b ≠ 0) → denU^3*denV ≤ |gap a b| := by
  decide +kernel

variable {a b : ℤ}

theorem check_gap (ha : |a| ≤ 9) (hb : |b| ≤ 9) (ne : a ≠ 0 ∨ b ≠ 0) :
    1 ≤ |U a b^3 - V a b| := by
  rw [abs_le] at ha hb
  have e := small ⟨(a+9).toNat,by omega⟩ ⟨(b+9).toNat,by omega⟩
  dsimp only at e
  rw [show ((a+9).toNat:ℤ)-9=a by omega,show ((b+9).toNat:ℤ)-9=b by omega] at e
  have g : (denU:ℝ)^3*denV ≤ |(gap a b:ℝ)| := by exact_mod_cast e ne
  have u : (0:ℝ) < denU := by norm_num [denU]
  have v : (0:ℝ) < denV := by norm_num [denV]
  have w : U a b^3 - V a b=(gap a b:ℝ)/((denU:ℝ)^3*denV) := by
    unfold U V gap
    push_cast
    field_simp
  rw [w,abs_div,abs_of_pos (show 0 < (denU:ℝ)^3*denV by positivity)]
  exact (one_le_div (by positivity)).mpr g

theorem bounded (ha : |a| ≤ 9) (hb : |b| ≤ 9) : |U a b| ≤ 100 := by
  have pa : |(a:ℝ)| ≤ 9 := by exact_mod_cast ha
  have pb : |(b:ℝ)| ≤ 9 := by exact_mod_cast hb
  rw [abs_le] at pa pb
  unfold U numU denU
  push_cast
  rw [abs_le]
  constructor <;> linarith only [pa,pb]

end A366724.Jet
#print axioms A366724.Jet.check_gap
#print axioms A366724.Jet.bounded

