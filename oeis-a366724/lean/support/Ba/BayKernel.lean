import BayQR
namespace A366724.Bay
open Elm
noncomputable section

variable {p : ℕ} [Fact p.Prime] {P Q : Base} {i : ℕ} {r t : ℤ}

def Zero (p : ℕ) (P : Base) : Prop := (P.v:ZMod p)=0
def First (p : ℕ) (r : ℤ) (P : Base) : Prop :=
  Zero p P ∨ (P.u:ZMod p)=r*P.v

theorem norm_at (p : ℕ) (P : Base) :
    F (P.u:ZMod p) P.v=(P.w:ZMod p)^2 := by
  have e := congrArg (Int.castRingHom (ZMod p)) P.eqn
  simp only [F,map_pow,map_mul,map_ofNat,map_sub,Int.coe_castRingHom] at e
  exact e

theorem Double.image (h : Double P Q) (p : ℕ) :
    4*F (Q.u:ZMod p) Q.v*Q.v*((P.u:ZMod p)-2*(P.v:ZMod p))=G (Q.u:ZMod p) Q.v*P.v := by
  unfold Double Base.num F G at h
  have e := congrArg (Int.castRingHom (ZMod p)) h
  simp only [map_pow,map_mul,map_ofNat,map_sub,map_add,Int.coe_castRingHom] at e
  exact e

theorem scaledF (u v x : ZMod p) (e : u=v*x) : F u v=v^3*F x 1 := by
  rw [e,F,F];ring
theorem scaledG (u v x : ZMod p) (e : u=v*x) : G u v=v^4*G x 1 := by
  rw [e,G,G];ring

theorem Spot.pull (s : Spot p r t) (odd : (4:ZMod p) ≠ 0)
    (h : Double P Q) (z : Zero p P) : First p r Q := by
  have k := h.image p
  have b := P.nonvanish z
  unfold Zero at z
  rw [z,mul_zero,mul_zero,sub_zero] at k
  by_cases q : (Q.v:ZMod p)=0
  · exact Or.inl q
  let x := (Q.u:ZMod p)/Q.v
  have u : (Q.u:ZMod p)=Q.v*x := (mul_div_cancel₀ _ q).symm
  rw [scaledF _ _ x u] at k
  have f : F x 1=0 := by
    by_contra a
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero odd (mul_ne_zero (pow_ne_zero 3 q) a)) q) b k
  exact Or.inr (by rw [u,(s.tests x).1 f,mul_comm])

theorem Spot.near (s : Spot p r t) (h : Matches P i) (z : First p r P) :
    Residue (mark p r t i) := by
  by_cases b : (P.v:ZMod p)=0
  · exact h.at_infinity s.chart s.disc b
  have a := z.resolve_left b
  have e := s.chart.evaluate s.disc h.adjoint
  rw [s.chart.hom] at e
  have u : val p r t (adj P.A) =
      (P.v:ZMod p)^2 * (3*(r:ZMod p)^2-2*(r:ZMod p)-619256) := by
    rw [Base.A,adj_alpha]
    unfold val ev
    push_cast
    have w := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr s.chart.tau
    push_cast at w
    rw [a]
    linear_combination -(P.v:ZMod p)^2*w
  rw [u] at e
  apply Residue.cancel (mul_ne_zero (pow_ne_zero 2 b) s.nz) _ e
  exact (Residue.mul (show Residue ((P.v:ZMod p)^2) from ⟨_,rfl⟩)
    (yes_iff.mp s.derivative))

theorem Spot.before (s : Spot p r t) (odd : (4:ZMod p) ≠ 0)
    (h : Matches Q i) (z : First p r P) (v : Double P Q) : Residue (mark p r t i) := by
  by_cases k : (P.v:ZMod p)=0
  · exact s.near h (s.pull odd v k)
  by_cases b : (Q.v:ZMod p)=0
  · exact h.at_infinity s.chart s.disc b
  let x := (Q.u:ZMod p)/Q.v
  have u : (Q.u:ZMod p)=Q.v*x := (mul_div_cancel₀ _ b).symm
  have y := v.image p
  rw [z.resolve_left k,scaledF _ _ x u,scaledG _ _ x u] at y
  have e : G x 1=4*F x 1*((r:ZMod p)-2) := by
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 4 b) k)
    linear_combination -y
  obtain ⟨d,q⟩ := Q.square
  have a : (Q.v:ZMod p)=(d:ZMod p)^2 := by rw [q,Int.cast_pow]
  have dp : (d:ZMod p) ≠ 0 := fun w ↦ b (by rw [a,w];ring)
  have n : Residue (F x 1) := by
    apply Residue.cancel_sq (pow_ne_zero 3 dp)
    refine ⟨Q.w,?_⟩
    rw [← norm_at p Q,scaledF _ _ x u,a]
    ring
  obtain ⟨w,l⟩ := (s.tests x).2 e n
  have g := h.first s.chart s.disc
  have m : (Q.u:ZMod p)-r*Q.v=Q.v*(x-(r:ZMod p)) := by rw [u];ring
  rw [m] at g
  exact Residue.cancel (mul_ne_zero b (sub_ne_zero.mpr w)) ((show Residue (Q.v:ZMod p) from
    ⟨d,a⟩).mul l) g

end
end A366724.Bay
#print axioms A366724.Bay.Spot.before
