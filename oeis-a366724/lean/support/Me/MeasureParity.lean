import MeasureRank
namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine Elm
noncomputable section

def missed (p : ℕ) (a b : ℤ) : Prop :=
  ∀ u v : ZMod p, (v=0 → u ≠ 0) → 4*F u v*v*a ≠ G u v*b

local instance prime13 : Fact (Nat.Prime 13) := ⟨by norm_num⟩
local instance prime23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩

theorem missingA : missed 13 11904 1 := by unfold missed;decide +kernel
theorem missingB : missed 23 13668768 8281 := by unfold missed;decide +kernel
theorem missingC : missed 13 38850548 10609 := by unfold missed;decide +kernel

theorem clear_target {P : Base} {a b : ℤ} (v : b ≠ 0)
    (d : dup ((a:ℚ)/b) P.X) : 4*F P.u P.v*P.v*a=G P.u P.v*b := by
  have u := dup_val d
  have j : G (P.X+2) 1*(P.v:ℚ)^4=(G P.u P.v:ℤ) := by
    have n : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
    rw [P.index]
    unfold G
    push_cast
    field_simp
  have t : 4*(F P.u P.v:ℤ)*(P.v:ℚ)*((a:ℚ)/b)=(G P.u P.v:ℤ) := by
    rw [← j,← u,P.eqn,Int.cast_pow,← P.eq_X]
    ring
  rw [← mul_div_assoc,div_eq_iff (by exact_mod_cast v)] at t
  exact_mod_cast t

theorem odd {a b : ℤ} {p : ℕ} [Fact p.Prime] (m : missed p a b)
    {R : W.Point} (e : coord R=(a:ℚ)/b) (s : 0 < a) (v : 0 < b)
    (T : W.Point) : T+T ≠ R := by
  intro h
  rcases standard T with rfl|⟨P,u⟩
  · rw [← h,zero_add] at e
    exact (div_pos (by exact_mod_cast s) (by exact_mod_cast v) : 0 < (a:ℚ)/b).ne e
  obtain ⟨y,f,rfl⟩ := affine u
  have k := twice f
  rw [h,e] at k
  have t := clear_target v.ne' k
  unfold F G at t
  have w := congrArg (Int.castRingHom (ZMod p)) t
  simp only [map_sub,map_mul,map_add,map_ofNat,map_pow,Int.coe_castRingHom] at w
  exact m _ _ (fun z ↦ P.nonvanish z) w

theorem oddA (T : W.Point) : T+T ≠ A :=
  odd missingA (by change (11904:ℚ)=_;norm_num) (by decide) (by decide) T

theorem oddB (T : W.Point) : T+T ≠ B :=
  odd missingB (by change (13668768:ℚ)/8281=_;norm_num) (by decide) (by decide) T

theorem oddC (T : W.Point) : T+T ≠ C :=
  odd missingC (by change (38850548:ℚ)/10609=_;norm_num) (by decide) (by decide) T

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.oddA
#print axioms A366724.Bay.MW.oddB
#print axioms A366724.Bay.MW.oddC
