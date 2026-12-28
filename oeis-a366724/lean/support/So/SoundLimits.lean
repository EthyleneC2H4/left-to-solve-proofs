import CrestResult

/- SoundRoot -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}

def low (θ : ℝ) := 8 ≤ θ ∧ θ ≤ 81/10 ∧ θ^3=47*θ+144
def high (θ : ℝ) := 74/5 ≤ θ ∧ θ ≤ 149/10 ∧ θ^3=111*θ+1600

theorem zero_between {a b h k : ℝ} (p : a ≤ b) (l : a^3-h*a-k ≤ 0)
    (u : 0 ≤ b^3-h*b-k) : ∃ z, a ≤ z ∧ z ≤ b ∧ z^3=h*z+k := by
  let f : ℝ → ℝ := fun z ↦ z^3-h*z-k
  have g : Continuous f := by unfold f;fun_prop
  obtain ⟨z,e,v⟩ := intermediate_value_Icc p g.continuousOn (show (0:ℝ) ∈ Set.Icc
    (f a) (f b) from ⟨l,u⟩)
  exact ⟨z,e.1,e.2,by unfold f at v;linarith only [v]⟩

theorem bay_root : ∃ θ, low θ :=
  zero_between (by norm_num) (by norm_num) (by norm_num)

theorem vale_root : ∃ θ, high θ :=
  zero_between (by norm_num) (by norm_num) (by norm_num)

def left (θ : ℝ) := 5*θ+126
def right (θ : ℝ) := 51144*θ-207432
def bayLimit (θ : ℝ) := 1024*left θ/right θ

theorem low.size (h : low θ) : 166 ≤ left θ ∧ left θ ≤ 167 ∧
    201000 ≤ right θ ∧ right θ ≤ 207000 ∧ bayLimit θ ≤ 845/1000 := by
  obtain ⟨a,b,_⟩ := h
  have k : 0 < right θ := by unfold right;linarith
  rw [bayLimit,div_le_iff₀ k]
  unfold left right
  exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

end
end A366724.Sound
#print axioms A366724.Sound.zero_between
#print axioms A366724.Sound.bay_root
#print axioms A366724.Sound.vale_root
#print axioms A366724.Sound.low.size
end

/- SoundBay -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}

theorem bay_real (a : 0 ≤ t) (b : t ≤ 845/1000) :
    0 ≤ rhs (bay.A:ℝ) bay.B bay.C t := by
  apply mul_nonneg a
  have l := pow_le_pow_left₀ a b 2
  have u := pow_le_pow_left₀ a b 3
  norm_num [curve,bay,Data.A,Data.B,Data.C]
  linarith only [a,l,u]

theorem low.cost (h : low θ) (η : ℝ) :
    Cost (six θ η) (left θ) (2^100) ∧ Cost (six θ η) (right θ) (2^100) := by
  let z := six θ η
  have g := cubic (l:=47) (m:=144) (by simpa using h.2.2)
    (by decide) (by decide) (by decide) η
  have p := ((integer z 5).times g).plus (integer z 126)
  have q := ((integer z 51144).times g).diff (integer z 207432)
  norm_num only [Int.cast_ofNat] at p q
  exact ⟨p.weak (by norm_num),q.weak (by norm_num)⟩

theorem low.point (h : low θ) (y : RealCurve bay.A bay.B bay.C x w r) :
    ∃ z : Rind.Basis, z 0=1 ∧ Target z x w (bayLimit θ) := by
  obtain ⟨u,_,v,_,b⟩ := h.size
  have l : 0 ≤ left θ := by linarith only [u]
  have s : 0 < right θ := by linarith only [v]
  have a : (bay.q:ℝ)^2=1024 := by norm_num [bay]
  rw [bayLimit,← a]
  apply get y (Or.inl rfl) s l _ h.cost
  rw [a]
  exact bay_real (by positivity) b

end
end A366724.Sound
#print axioms A366724.Sound.bay_real
#print axioms A366724.Sound.low.cost
#print axioms A366724.Sound.low.point
end

/- SoundVale -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}

def bottom (θ : ℝ) :=
  160650*θ^3+10891*θ^4-(96103125+13590250*θ+2606475*θ^2)

def top (θ : ℝ) :=
  155206348000*θ+27425917200*θ^2+569055520*θ^3+92290352*θ^4-439441090000

def valeLimit (θ : ℝ) := 8100*bottom θ/top θ

theorem high.size (h : high θ) : 0 ≤ bottom θ ∧ 0 < top θ ∧ valeLimit θ ≤ 1/4 := by
  obtain ⟨a,b,_⟩ := h
  have l := pow_le_pow_left₀ (by norm_num) a 2
  have m := pow_le_pow_left₀ (by norm_num) a 3
  have n := pow_le_pow_left₀ (by norm_num) a 4
  have p := pow_le_pow_left₀ ((show (0:ℝ) ≤ 74/5 by norm_num).trans a) b 2
  have q := pow_le_pow_left₀ ((show (0:ℝ) ≤ 74/5 by norm_num).trans a) b 3
  have r := pow_le_pow_left₀ ((show (0:ℝ) ≤ 74/5 by norm_num).trans a) b 4
  have t : 10^13 ≤ top θ := by unfold top;linarith only [l,m,n,a]
  have e : 0 < top θ := by linarith only [t]
  refine ⟨?_,e,?_⟩
  · unfold bottom
    linarith only [b,m,n,p]
  rw [valeLimit,div_le_iff₀ e]
  unfold bottom
  linarith only [a,l,q,r,t]

theorem vale_real (a : 0 ≤ t) (b : t ≤ 1/4) :
    0 ≤ rhs (vale.A:ℝ) vale.B vale.C t := by
  apply mul_nonneg a
  have l := pow_le_pow_left₀ a b 2
  have u := pow_le_pow_left₀ a b 3
  norm_num [curve,vale,Data.A,Data.B,Data.C]
  linarith only [b,l,u]

end
end A366724.Sound
#print axioms A366724.Sound.high.size
#print axioms A366724.Sound.vale_real
end

/- SoundHigh -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}

theorem high.cost (h : high θ) (η : ℝ) :
    Cost (six θ η) (bottom θ) (2^100) ∧ Cost (six θ η) (top θ) (2^100) := by
  let z := six θ η
  have g := cubic (l:=111) (m:=1600) (by simpa using h.2.2)
    (by decide) (by decide) (by decide) η
  have a := ((integer z 160650).times (g.pow 3)).plus ((integer z 10891).times (g.pow 4))
  have b := ((integer z 96103125).plus ((integer z 13590250).times g)).plus
    ((integer z 2606475).times (g.pow 2))
  have c := ((integer z 155206348000).times g).plus ((integer z 27425917200).times (g.pow 2))
  have d := ((c.plus ((integer z 569055520).times (g.pow 3))).plus
    ((integer z 92290352).times (g.pow 4))).diff (integer z 439441090000)
  have k := a.diff b
  norm_num only [Int.cast_ofNat] at k d
  exact ⟨k.weak (by norm_num),d.weak (by norm_num)⟩

theorem high.point (h : high θ) (y : RealCurve vale.A vale.B vale.C x w r) :
    ∃ z : Rind.Basis, z 0=1 ∧ Target z x w (valeLimit θ) := by
  obtain ⟨l,s,b⟩ := h.size
  have a : (vale.q:ℝ)^2=8100 := by norm_num [vale]
  rw [valeLimit,← a]
  apply get y (Or.inr rfl) s l _ h.cost
  rw [a]
  exact vale_real (by positivity) b

end
end A366724.Sound
#print axioms A366724.Sound.high.cost
#print axioms A366724.Sound.high.point
end
