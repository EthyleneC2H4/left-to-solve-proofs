import FrontContradiction
import StratumAll

/-! Uniform exclusion for every power on the positive integral surface. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

theorem shrink {x : ℕ → ℚ} (a : ∀ j, 0 ≤ x j)
    (b : ∀ j : ℕ, (↑(j+18000:ℕ):ℚ)*x j ≤ 1) :
    Tendsto x atTop (𝓝 0) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    tendsto_one_div_add_atTop_nhds_zero_nat a
  intro j
  change x j ≤ 1/((j:ℚ)+1)
  rw [le_div_iff₀ (by positivity),mul_comm]
  apply le_trans _ (b j)
  exact mul_le_mul_of_nonneg_right (by push_cast;linarith) (a j)

theorem ceiling (n : ℕ) :
    ∃ M : ℕ, 18000 ≤ M ∧ ∀ b : Item, 1 ≤ b.c →
      (M:ℚ)*b.u ≤ 1 → (M:ℚ)*growth n b ≤ 1 → False := by
  by_contra! w
  have h (j : ℕ) : ∃ b : Item, 1 ≤ b.c ∧ (↑(j+18000:ℕ):ℚ)*b.u ≤ 1 ∧
      (↑(j+18000:ℕ):ℚ)*growth n b ≤ 1 := by simpa only [and_true] using w (j+18000) (by omega)
  choose b hb hv he using h
  let l := Filter.map b atTop
  have : l.NeBot := inferInstanceAs (Filter.map b atTop).NeBot
  have a : ∀ᶠ v in l, 0 < cx v := by
    rw [show l=Filter.map b atTop from rfl,eventually_map]
    exact .of_forall (fun j ↦ by unfold cx;exact_mod_cast (show 0 < (b j).c by have := hb j;omega))
  have g : Small l := by
    rw [Small,show l=Filter.map b atTop from rfl,tendsto_map'_iff]
    exact shrink (fun j ↦ (b j).posu.le) hv
  have f : Tendsto (growth n) l (𝓝 0) := by
    rw [show l=Filter.map b atTop from rfl,tendsto_map'_iff]
    exact shrink (fun j ↦ mul_nonneg (dxp _).le (pow_nonneg (b j).posu.le _)) he
  exact forbidden sequence a g f

theorem all_orders (n : ℕ) :
    ∃ M : ℕ, 18000 ≤ M ∧ ∀ b : Item, 1 ≤ b.c →
      (M:ℤ)*b.e ≤ b.d → (M:ℤ)*b.e^(n+1) ≤ b.d^n → False := by
  obtain ⟨M,t,u⟩ := ceiling (n+1)
  refine ⟨M,t,fun b v w z ↦ u b v ?_ ?_⟩
  · rw [Dawn.Input.u,← mul_div_assoc,div_le_one b.posd]
    exact_mod_cast w
  rw [growth,dx,Dawn.Input.u,div_pow,pow_succ (b.d:ℚ),← mul_div_assoc,
    mul_comm (b.d:ℚ),mul_div_mul_right _ _ b.posd.ne',← mul_div_assoc,
    div_le_one (pow_pos b.posd _)]
  exact_mod_cast z

end
end A366724.Horizon
#check @A366724.Horizon.all_orders
#print axioms A366724.Horizon.ceiling
#print axioms A366724.Horizon.all_orders

