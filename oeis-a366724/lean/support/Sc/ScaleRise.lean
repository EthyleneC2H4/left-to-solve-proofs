import ScaleSmall
import MeasureDone
namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

theorem first_level {P : Base} {R : W.Point} (f : P.X=coord R) (h : P.num ≤ 10^12) :
    Code R 0 := by
  by_cases e : P.num ≤ 17000
  · exact base_step f e
  rcases one_step examined f with y|⟨S,Q,r,k,T,g,rfl⟩
  · exact y
  have t : Q.num ≤ 2000000 := by
    by_contra! w
    have u := pow_lt_pow_left₀ w (by decide) (by decide : (4:ℕ) ≠ 0)
    linarith only [h,u,k]
  have z : Q.num < P.num := by
    by_contra! w
    have u := pow_le_pow_left₀ P.npos.le w 4
    have c := (Int.le_ediv_iff_mul_le (by decide : (0:ℤ) < 4296559804416)).mp
      (growth (a:=P.num) (by omega))
    linarith only [u,k,c]
  have b := first_level r.symm (by omega)
  exact Seed.lift g f h (Seed.alone b r.symm t)
termination_by P.num.natAbs
decreasing_by have := Q.npos;omega

def digits : ℕ → ℕ
  | 0 => 12
  | n+1 => 4*digits n-13

theorem digits_min (n : ℕ) : 12 ≤ digits n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [digits];omega

theorem previous {u v : ℤ} {n : ℕ} (a : u^4 ≤ 4296559804416*v)
    (b : v ≤ 10^digits (n+1)) : u ≤ 10^digits n := by
  have s : u^4 ≤ (10^digits n)^4 := by
    apply le_trans a
    apply le_trans (mul_le_mul_of_nonneg_left b (by decide : (0:ℤ) ≤ 4296559804416))
    apply le_trans (mul_le_mul_of_nonneg_right
      (by decide : (4296559804416:ℤ) ≤ 10^13) (by positivity))
    have y := digits_min n
    rw [← pow_add,← pow_mul,show 13+digits (n+1)=digits n*4 by rw [digits];omega]
  by_contra! w
  exact (pow_lt_pow_left₀ w (by positivity) (by decide : (4:ℕ) ≠ 0)).not_ge s

theorem raised (n : ℕ) (R : W.Point) (P : Base) (e : P.X=coord R)
    (u : P.num ≤ 10^digits n) : Code R n := by
  induction n generalizing R P with
  | zero => exact first_level e u
  | succ n ih =>
    rcases one_step examined e with c|⟨S,Q,z,p,T,r,rfl⟩
    · exact c.raise
    exact r.next (ih S Q z.symm (previous p u))

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.raised
