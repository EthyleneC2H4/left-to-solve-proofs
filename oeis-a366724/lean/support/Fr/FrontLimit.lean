import FrontShadow

/-! Simple poles have a uniform absolute error tending to zero. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {c : Chords} {m n : ℕ} {p : Pair V} {l : Filter Item}

def growth (k : ℕ) (v : Item) := dx v*v.u^k

theorem Simple.error (h : Simple c m p) (s : Small l) :
    Tendsto (fun v ↦ read p v-growth (m+2) v) l (𝓝 0) := by
  obtain ⟨t,u⟩ := shadow_correction h s
  have k := (norm_error h s).sub ((s.u_pow (n:=m+2) (by omega)).mul u)
  rw [zero_mul,sub_zero] at k
  let r (v : Item) := shadow p v/dx v^(m+3)
  have a : Tendsto (fun v ↦ (read p v-growth (m+2) v)*r v) l (𝓝 0) := by
    refine k.congr' (.of_forall (fun v ↦ ?_))
    have b := dxp v
    dsimp only [growth,r]
    rw [pow_succ _ (m+3),pow_succ _ (m+2)]
    field_simp
    ring
  have g : Tendsto r l (𝓝 (divB c m)) := shadow_limit h s
  have z := a.div g (divB_ne _ _)
  rw [zero_div] at z
  apply z.congr'
  filter_upwards [g.eventually_ne (divB_ne _ _)] with v hv
  exact mul_div_cancel_right₀ _ hv

theorem Simple.ratio (h : Simple c m p) (s : Small l) :
    Tendsto (fun v ↦ read p v/ex v) l (𝓝 0) := by
  have k : Tendsto (fun v ↦ (read p v-growth (m+2) v)/ex v) l (𝓝 0) := by
    rw [tendsto_zero_iff_abs_tendsto_zero]
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      ((tendsto_zero_iff_abs_tendsto_zero _).mp (h.error s))
    · exact fun v ↦ abs_nonneg _
    intro v
    simp only [Function.comp_apply,abs_div,abs_of_pos (exp v)]
    exact div_le_self (abs_nonneg _) v.e1
  have r := k.add (s.u_pow (n:=m+1) (by omega))
  rw [add_zero] at r
  refine r.congr' (.of_forall (fun v ↦ ?_))
  have e := exp v
  dsimp only [growth]
  field_simp
  rw [← left v]
  ring

theorem growth_mono {v : Item} (h : m ≤ n) : growth n v ≤ growth m v :=
  mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one v.posu.le v.topu h) (dxp v).le

theorem Simple.zero (h : Simple c m p) (s : Small l)
    (t : Tendsto (growth n) l (𝓝 0)) (a : n ≤ m+2) : Tendsto (read p) l (𝓝 0) := by
  have v : Tendsto (growth (m+2)) l (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t
      (fun v ↦ mul_nonneg (dxp v).le (pow_nonneg v.posu.le _)) (fun _ ↦ growth_mono a)
  simpa only [sub_add_cancel,add_zero] using (h.error s).add v

end
end A366724.Horizon
#print axioms A366724.Horizon.Simple.error
#print axioms A366724.Horizon.Simple.ratio
#print axioms A366724.Horizon.Simple.zero
