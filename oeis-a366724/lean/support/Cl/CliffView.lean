import SoundProximity
import AltoTarget
import MesaTransfer

/- CliffTwo -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

open Bay.MW

def lowVal (P : W.Point) := (1024/1000:ℝ)*Bay.Alto.V P
theorem lowCoord (P : W.Point) : lowVal P=1024/(coord P:ℝ) := by
  unfold lowVal Bay.Alto.V
  push_cast
  ring

set_option maxHeartbeats 800000 in
theorem lowView : View bay.A bay.B bay.C lowVal := by
  refine ⟨by simp [lowVal,Bay.Alto.null],
          fun P ↦ by simp only [lowVal,Bay.Alto.reflect],?_,?_⟩
  · intro P Q
    have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Bay.Alto.law P Q).1
    unfold Bay.Alto.same at e
    unfold base lowVal Data.A Data.B Data.C bay
    push_cast at e ⊢
    linear_combination (1024/1000)^2/1000^4 * e
  intro P Q
  have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Bay.Alto.law P Q).2
  unfold Bay.Alto.same Bay.Alto.mid at e
  unfold base mix lowVal Data.A Data.B Data.C bay
  push_cast at e ⊢
  linear_combination (1024/1000)/1000^4 * e

end
end A366724.Cliff
#print axioms A366724.Cliff.lowCoord
#print axioms A366724.Cliff.lowView
end

/- CliffFour -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

open Vale.MW

def highVal (P : W.Point) := (8100/8000:ℝ)*Vale.Mesa.V P
theorem highCoord (P : W.Point) : highVal P=8100/(coord P:ℝ) := by
  unfold highVal Vale.Mesa.V
  push_cast
  ring

set_option maxHeartbeats 800000 in
theorem highView : View vale.A vale.B vale.C highVal := by
  refine ⟨by simp [highVal,Vale.Mesa.null],
          fun P ↦ by simp only [highVal,Vale.Mesa.reflect],?_,?_⟩
  · intro P Q
    have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Vale.Mesa.law P Q).1
    unfold Vale.Mesa.same at e
    unfold base highVal Data.A Data.B Data.C vale
    push_cast at e ⊢
    linear_combination (8100/8000)^2/8000^4 * e
  intro P Q
  have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Vale.Mesa.law P Q).2
  unfold Vale.Mesa.same Vale.Mesa.mid at e
  unfold base mix highVal Data.A Data.B Data.C vale
  push_cast at e ⊢
  linear_combination (8100/8000)/8000^4 * e

end
end A366724.Cliff
#print axioms A366724.Cliff.highCoord
#print axioms A366724.Cliff.highView
end

/- CliffBay -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

open Bay.MW


theorem lowA (h : RealCurve bay.A bay.B bay.C x w T) (z : Rind.Basis) :
    Target z x w (lowVal Bay.MW.A) := by
  rw [lowCoord]
  change Target z x w (1024/(((11904:ℚ):ℝ)))
  have e : (1024:ℝ)/(((11904:ℚ):ℝ))=((1024:ℤ):ℝ)/((11904:ℤ):ℝ) := by norm_num
  rw [e]
  apply Crest.rational h z _ _ 41466624 (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,bay]

theorem lowB (h : RealCurve bay.A bay.B bay.C x w T) (z : Rind.Basis) :
    Target z x w (lowVal Bay.MW.B) := by
  rw [lowCoord]
  change Target z x w (1024/(((13668768/(91:ℚ)^2:ℚ):ℝ)))
  have e : (1024:ℝ)/(((13668768/(91:ℚ)^2:ℚ):ℝ))=((8479744:ℤ):ℝ)/((13668768:ℤ):ℝ) := by norm_num
  rw [e]
  apply Crest.rational h z _ _ 109133311822080 (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,bay]

end
end A366724.Cliff
#print axioms A366724.Cliff.lowA
#print axioms A366724.Cliff.lowB
end

/- CliffVale -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

open Vale.MW


theorem highA (h : RealCurve vale.A vale.B vale.C x w T) (z : Rind.Basis) :
    Target z x w (highVal Vale.MW.A) := by
  rw [highCoord]
  change Target z x w (8100/(((8220:ℚ):ℝ)))
  have e : (8100:ℝ)/(((8220:ℚ):ℝ))=((8100:ℤ):ℝ)/((8220:ℤ):ℝ) := by norm_num
  rw [e]
  apply Crest.rational h z _ _ 1249560 (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,vale]

theorem highB (h : RealCurve vale.A vale.B vale.C x w T) (z : Rind.Basis) :
    Target z x w (highVal Vale.MW.B) := by
  rw [highCoord]
  change Target z x w (8100/(((24496684/(47:ℚ)^2:ℚ):ℝ)))
  have e : (8100:ℝ)/(((24496684/(47:ℚ)^2:ℚ):ℝ))=((17892900:ℤ):ℝ)/((24496684:ℤ):ℝ) := by norm_num
  rw [e]
  apply Crest.rational h z _ _ 392426784923400 (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,vale]

theorem highC (h : RealCurve vale.A vale.B vale.C x w T) (z : Rind.Basis) :
    Target z x w (highVal Vale.MW.C) := by
  rw [highCoord]
  change Target z x w (8100/(((95586192/(103:ℚ)^2:ℚ):ℝ)))
  have e : (8100:ℝ)/(((95586192/(103:ℚ)^2:ℚ):ℝ))=((85932900:ℤ):ℝ)/((95586192:ℤ):ℝ) := by norm_num
  rw [e]
  apply Crest.rational h z _ _ 4218375925514880 (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,vale]

end
end A366724.Cliff
#print axioms A366724.Cliff.highA
#print axioms A366724.Cliff.highB
#print axioms A366724.Cliff.highC
end
