import SeamRaw
import SeamFormula

namespace A366724.Seam
open Lilt
noncomputable section

open Rind
def block (q : ℂ) := (den:ℂ)^2*q^2
def height (K : ℝ) := 16*(den:ℝ)^2*K^2

variable {z : Rind.Basis} {a b c : ℚ} {q y u : ℂ} {K : ℝ}

structure Table (z : Rind.Basis) (q : ℂ) (K : ℝ) (a b c : ℚ) (y u : ℂ) : Prop where
  zero : Raw z (block q) (height K) 1
  n0 : Raw z (block q) (height K) y
  n1 : Raw z (block q) (height K) (Seam.n1 (a:ℂ) b y)
  n2 : Raw z (block q) (height K) (Seam.n2 (b:ℂ) c y)
  d1 : Raw z (block q) (height K) (Seam.d1 (b:ℂ) c y)
  d2 : Raw z (block q) (height K) (Seam.d2 (a:ℂ) b c y)
  shift : Raw z (block q) (height K) u

theorem seedD (z : Rind.Basis) : Raw z den den 1 := by
  rw [Raw,mul_one];exact Stamp.natural z den

theorem seedD2 (z : Rind.Basis) : Raw z ((den:ℂ)^2) ((den:ℝ)^2) 1 := by
  simpa only [one_pow] using (seedD z).pow 2

theorem Table.make (s : Rind.Model a b c) (f : Signed z q K y u) :
    Table z q K a b c y u := by
  have aa : Raw z den den (a:ℂ) := placed s.a0 z
  have bb : Raw z den den (b:ℂ) := placed s.b0 z
  have cc : Raw z den den (c:ℂ) := placed s.c0 z
  have old := seedD z
  have r := seedD2 z
  have A : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (a:ℂ) := by simpa only [sq] using aa.lift old
  have B : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (b:ℂ) := by simpa only [sq] using bb.lift old
  have C : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (c:ℂ) := by simpa only [sq] using cc.lift old
  have ac : Raw z ((den:ℂ)^2) ((den:ℝ)^2) ((a:ℂ)*c) := by simpa only [sq] using aa.mul cc
  have scale : 0 ≤ (den:ℝ)^2*K^2 := by positivity
  have box (v : ℂ) (l : Raw z (q^2) (K^2) v) :
      Raw z (block q) ((den:ℝ)^2*K^2) v := by simpa only [one_mul,block] using r.mul l
  have z₀ := box 1 f.one2
  refine ⟨z₀.widen ?_,(box y f.linear).widen ?_,?_,?_,?_,?_,(box u f.vel).widen ?_⟩
  · unfold height;linarith only [scale]
  · unfold height;linarith only [scale]
  · unfold Seam.n1 block height
    exact ((z₀.add (A.twice.mul f.linear)).add (B.mul (f.num.pow 2))).widen
      (by linarith only [scale])
  · unfold Seam.n2 block height
    exact ((B.mul f.linear).add (C.twice.mul (f.num.pow 2))).widen (by linarith only [scale])
  · rw [Seam.d1,neg_mul]
    unfold block height
    exact (((B.twice.neg).mul f.linear).sub (C.four.mul (f.num.pow 2))).widen
      (by linarith only [scale])
  · rw [Seam.d2,mul_assoc (4:ℂ) (a:ℂ) (c:ℂ)]
    unfold block height
    exact ((((bb.pow 2).sub ac.four).mul (f.num.pow 2)).sub (C.four.mul f.linear)).widen
      (by linarith only [scale])
  unfold height;linarith only [scale]

end
end A366724.Seam
#print axioms A366724.Seam.seedD2
#print axioms A366724.Seam.Table.make
