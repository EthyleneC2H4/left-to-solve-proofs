import LinkDiag
import Cut600

namespace A366724.After600
open Local OMA.R_oeis_a366724_R2

def Early : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 54 ≤ v → 4901 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 4244921 ≤ x+(v+1)*m → x+(v+1)*m < start (600) →
    100 ≤ u (v+1) → u (v+1) < 600 → u (v+1) ≤ 16*v →
    (u (v+1)-v)^3 ≤ 400*u (v+1)^2 → (u (v+1)-7)^2 < 3*v^2 →
    u 0+3 ≤ u (v+1) → (u (v+1)-1)^2 < 2*m →
    (501 ≤ u (v+1) → 11*(u (v+1)-1)^2 < 20*m) → False


theorem small : Link100.Early ↔ Early := by
  constructor
  · intro h v x m u hv hm c p l r b k
    have z : 600 ≤ (10:ℕ)^18 := by decide +kernel
    exact h v x m u hv hm c p l (r.trans_le (start_mono z)) b (k.trans_le z)
  intro h v x m u hv hm c p l _ b _ early
  have k := Exact600.terminal (by omega) (by omega) p early
  exact h v x m u hv hm c p l
    ((as_pos (p _ le_rfl)).2.2.2.trans_le (start_mono k)) b k early

theorem third : H3 ↔ Early ∧ Link100.QuadPath ∧ Link100.Sparse :=
  Link100.third.trans (and_congr small Iff.rfl)

def Left : Prop :=
  (∀ b, Fiber.fires b=false) ∧ Dec19.OrdinaryRest ∧ Early ∧
    Link100.QuadPath ∧ Link100.Sparse

theorem tree : (H1 ∧ H2 ∧ H3) ↔ Left :=
  and_congr Fiber.equivalent (and_congr Dec19.second third)

theorem scope : ((type_of% @OMA.S_oeis_a366724.main) ∧ Link100.Rest) ↔ Left :=
  Dec19.scope.trans (Dec19.tree.symm.trans tree)

theorem finish (one : ∀ b, Fiber.fires b=false) (two : Dec19.OrdinaryRest)
    (early : Early) (four : Link100.QuadPath) (sparse : Link100.Sparse) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,two,early,four,sparse⟩
  exact OMA.R_oeis_a366724_R2.main a b c
end A366724.After600
#check @A366724.After600.third
#check @A366724.After600.finish
#check @A366724.After600.scope
#print axioms A366724.After600.small
#print axioms A366724.After600.third
#print axioms A366724.After600.scope
#print axioms A366724.After600.finish
