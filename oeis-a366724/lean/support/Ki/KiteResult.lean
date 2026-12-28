import KiteWitness

namespace A366724.Kite
open Finset
noncomputable section
open Wisp Lilt Rind Orchid
variable {ι : Type} {w₀ u v : ι → ℤ} {i j M A B : ℤ} {Z T : ℕ}
variable {x w : ℂ → ℂ} {r σ ρ : ℝ} {a b c : ℚ}

def ray (x : ℂ → ℂ) (p : Poly) (i j : ℤ) (s z : ℝ) :=
  line p (drift x j s) (drift x (-i) z)

structure Sample (x : ℂ → ℂ) (p : Poly) (i j : ℤ) (s z : ℝ)
    (Z A B m l : ℕ) : Prop where
  pn : p ≠ 0
  through : Rooted p
  whole : Myrtle.integral p
  px : dx p ≤ side Z B
  py : dy p ≤ side Z A
  box : Myrtle.box p ((Z:ℝ)^(2*chip Z A B))
  center : ((32*chip Z A B:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0
  positive : 0 < m
  height : m ≤ Z^3
  index : l < jets Z A B
  above : iteratedDeriv l (ray x p i j (m*s) (m*z)) 0 ≠ 0
  prior : ∀ n < l, iteratedDeriv n (ray x p i j (m*s) (m*z)) 0=0

theorem Ready.get (g : Ready w₀ u v i j M A B Z T) (s : Rind.Model a b c)
    (h : RealCurve a b c x w r) (nz : i*σ+j*ρ ≠ 0)
    (small : 64*((Z^3:ℕ):ℝ)^2*|i*σ+j*ρ| ≤ 1) :
    ∃ p m l, Sample x p i j σ ρ Z A.toNat B.toNat m l := by
  classical
  obtain ⟨p,n,z,t,l,k,y,q⟩ := g.basis s h
  obtain ⟨r,j₀,m,b⟩ := g.sample h nz small n z l k
  let m₀ := r.val+1
  let F := ray x p i j (m₀*σ) (m₀*ρ)
  have u (t : ℝ) : (m₀:ℝ)*t=points (Z^3) t r := by simp [m₀,points]
  have ex : ∃ j, iteratedDeriv j F 0 ≠ 0 :=
    ⟨j₀,by unfold F ray;rw [u,u];exact b⟩
  refine ⟨p,m₀,Nat.find ex,n,z,t,l,k,y,q,Nat.succ_pos _,r.isLt,?_,Nat.find_spec ex,?_⟩
  · apply lt_of_le_of_lt _ m
    apply Nat.find_min'
    unfold F ray;rw [u,u];exact b
  intro t v
  exact not_not.mp (Nat.find_min ex v)

end
end A366724.Kite
#check @A366724.Kite.Ready.get
#print axioms A366724.Kite.Ready.get

