import FrontLayer

/-! The large conjugate does not lose its leading term on the thin branch. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {c : Chords} {m : ℕ} {p : Pair V} {l : Filter Item}

theorem high_layer (h : Simple c m p) :
    Layer (liftAt 1 (p.a+L*p.b)) (m+3) (C (divB c m)) := by
  have a : Layer (liftAt 1 p.a) (m+3) 0 := Layer.of_lt
    ((h.skin.branchA (c.a_zero (by omega))).trans_lt (by omega))
  rw [map_add,map_mul]
  apply (a.add ((small_L.mul h.skin.branchB).reindex (by omega))).rep
  rw [zero_add,divB,map_mul,map_ofNat]
  rfl

theorem shadow_correction (h : Simple c m p) (s : Small l) :
    ∃ t : ℚ, Tendsto (fun v ↦ (shadow p v-divB c m*dx v^(m+3))/dx v^(m+2)) l (𝓝 t) := by
  obtain ⟨t,u⟩ := correction_B s (high_layer h)
  simp only [eval_C] at u
  have a := u.sub (((limit_B s h.skin.branchB).mul s.c_ratio).mul s.invD)
  rw [mul_zero,sub_zero] at a
  refine ⟨t,a.congr' (.of_forall (fun v ↦ ?_))⟩
  have e := dxp v
  simp only [shadow,value,atB,map_add,map_mul]
  rw [pow_add _ m 2]
  field_simp
  ring

theorem shadow_limit (h : Simple c m p) (s : Small l) :
    Tendsto (fun v ↦ shadow p v/dx v^(m+3)) l (𝓝 (divB c m)) := by
  obtain ⟨t,u⟩ := shadow_correction h s
  have a := (u.mul s.invD).add (tendsto_const_nhds (x:=divB c m))
  rw [mul_zero,zero_add] at a
  refine a.congr' (.of_forall (fun v ↦ ?_))
  have e := dxp v
  dsimp only
  rw [pow_succ _ (m+2)]
  field_simp
  ring

theorem norm_error (h : Simple c m p) (s : Small l) :
    Tendsto (fun v ↦ (read p v*shadow p v - divB c m*v.u^(m+2)*dx v^(m+4))/dx v^(m+3)) l
      (𝓝 0) := by
  have a := correction_zero s (Row.norm h.row) (norm_zero h.van)
  refine a.congr' (.of_forall (fun v ↦ ?_))
  have j : atB (p.norm L K) v = read p v*shadow p v := norm_value p (on_surface v)
  dsimp only
  rw [j,eval_mul,eval_mul,eval_C,eval_pow,eval_X,eval_ofNat]
  rfl

end
end A366724.Horizon
#print axioms A366724.Horizon.shadow_limit
#print axioms A366724.Horizon.norm_error
