import KiteCap
import WispReady

namespace A366724.Kite
open Finset
noncomputable section
open Wisp Orchid Rind Lilt
variable {Z M q d e : ℕ} {x w : ℂ → ℂ} {a b c : ℚ} {i j : ℤ}

theorem Supply.construct (h : Supply Z M q d e) (m : Rind.Model a b c)
    (v : Seed a b c x w) (l : |(i:ℝ)| ≤ 4*M) (r : |(j:ℝ)| ≤ 4*M) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ Myrtle.integral p ∧ dx p ≤ d ∧ dy p ≤ e ∧
      Myrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  have b₁ := (Rind.system m v r ground (32*q)).1
  have b₂ := (Rind.system m v (i:=-i)
    (by simpa only [Int.cast_neg,abs_neg] using l : |((-i:ℤ):ℝ)| ≤ 4*M) ground (32*q)).1
  have a₁ : track x j 0=0 := by simp [track,v.x0]
  have a₂ : track x (-i) 0=0 := by simp [track,v.x0]
  obtain ⟨p,n,t,k,y,z,f,g⟩ := Kite.select b₁ b₂ a₁ a₂ (one_le_pow₀ h.base) h.quota_ok h.holds
  exact ⟨p,n,t,k,y,z,fun l r ↦ (f l r).trans h.cap_out,g⟩

theorem Supply.at_origin (h : Supply Z M q d e) (m : Rind.Model a b c)
    {T : ℝ} (v : RealCurve a b c x w T) (l : |(i:ℝ)| ≤ 4*M) (r : |(j:ℝ)| ≤ 4*M) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ Myrtle.integral p ∧ dx p ≤ d ∧ dy p ≤ e ∧
      Myrtle.box p ((Z:ℝ)^(2*q)) ∧
      ((32*q:ℕ):ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0 := by
  have u := v.flow.root
  push_cast at u
  exact h.construct m u l r

end
end A366724.Kite
#print axioms A366724.Kite.Supply.construct
#print axioms A366724.Kite.Supply.at_origin
