import LiltOrigin

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {x y w u : ℂ → ℂ} {a b c z : ℂ}

theorem derivative_step (f g q : ℂ → ℂ) (i : AnalyticAt ℂ f z)
    (j : AnalyticAt ℂ g z) (k : AnalyticAt ℂ q z) (e : f z=0)
    (r : deriv f =ᶠ[𝓝 z] g*q) : analyticOrderAt g z+1 ≤ analyticOrderAt f z := by
  have t := i.analyticOrderAt_deriv_add_one
  simp only [e,sub_zero] at t
  rw [← t,analyticOrderAt_congr r,analyticOrderAt_mul j k]
  exact add_le_add_left le_self_add 1

theorem zero_loop {a b : ℕ∞} (p : a+1 ≤ b) (q : b+1 ≤ a) : a=⊤ ∧ b=⊤ := by
  have h (n : ℕ) : ↑n ≤ a ∧ ↑n ≤ b := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ]
      exact ⟨(add_le_add_left ih.2 1).trans q,(add_le_add_left ih.1 1).trans p⟩
  exact ⟨ENat.eq_top_iff_forall_ge.mpr fun n ↦ (h n).1,
    ENat.eq_top_iff_forall_ge.mpr fun n ↦ (h n).2⟩

theorem unique (f : Flow a b c x w z) (g : Flow a b c y u z) (p : x z=y z) (q : w z=u z) :
    x =ᶠ[𝓝 z] y ∧ w =ᶠ[𝓝 z] u := by
  have ha := f.reg.sub g.reg
  have hb := f.vel.sub g.vel
  have s : analyticOrderAt (w-u) z+1 ≤ analyticOrderAt (x-y) z := by
    apply derivative_step _ _ (fun _ ↦ 2) ha hb analyticAt_const (sub_eq_zero.mpr p)
    filter_upwards [f.near,g.near] with t m n
    rw [(m.fst.sub n.fst).deriv,Pi.mul_apply,Pi.sub_apply]
    ring
  let r := fun t ↦ 2*a+3*b*(x t+y t)+4*c*(x t^2+x t*y t+y t^2)
  have hr : AnalyticAt ℂ r z :=
    (analyticAt_const.add (analyticAt_const.mul (f.reg.add g.reg))).add
      (analyticAt_const.mul (((f.reg.pow 2).add (f.reg.mul g.reg)).add (g.reg.pow 2)))
  have l : analyticOrderAt (x-y) z+1 ≤ analyticOrderAt (w-u) z := by
    apply derivative_step _ _ r hb ha hr (sub_eq_zero.mpr q)
    filter_upwards [f.near,g.near] with t m n
    rw [(m.snd.sub n.snd).deriv,Pi.mul_apply,Pi.sub_apply]
    unfold r slope
    ring
  obtain ⟨m,n⟩ := zero_loop l s
  exact ⟨(analyticOrderAt_eq_top.mp m).mono fun _ h ↦ sub_eq_zero.mp h,
    (analyticOrderAt_eq_top.mp n).mono fun _ h ↦ sub_eq_zero.mp h⟩

end
end A366724.Lilt
#print axioms A366724.Lilt.derivative_step
#print axioms A366724.Lilt.zero_loop
#print axioms A366724.Lilt.unique
