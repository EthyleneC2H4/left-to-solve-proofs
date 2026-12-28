import MeasureFall

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def limit : ℕ → ℤ
  | 0 => 17000
  | k+1 => (limit k)^4/4296559804416

theorem growth {a : ℤ} (h : 17000 ≤ a) : a+1 ≤ a^4/4296559804416 := by
  rw [Int.le_ediv_iff_mul_le (by decide : (0:ℤ) < 4296559804416)]
  obtain ⟨w,r,s⟩ := exists_nonneg_add_of_le h
  rw [← s]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem growing (k : ℕ) : 17000+(k:ℤ) ≤ limit k := by
  induction k with
  | zero => norm_num [limit]
  | succ k ih =>
    rw [limit,Nat.cast_succ,← add_assoc]
    exact (add_le_add_left ih 1).trans (growth (by omega))

theorem earlier {u v : ℤ} {k : ℕ} (a : u^4 ≤ 4296559804416*v)
    (b : v ≤ limit (k+1)) : u ≤ limit k := by
  have h : u^4 ≤ limit k^4 := by
    rw [limit,Int.le_ediv_iff_mul_le (by decide)] at b
    linarith only [a,b]
  have t := growing k
  by_contra! z
  exact (pow_lt_pow_left₀ z (by omega) (by decide : (4:ℕ) ≠ 0)).not_ge h

theorem by_level (h : Reviewed) (k : ℕ) (R : W.Point) (P : Base)
    (e : P.X=coord R) (u : P.num ≤ limit k) : Code R k := by
  induction k generalizing R P with
  | zero => exact base_step e u
  | succ k ih =>
    rcases one_step h e with c|⟨S,Q,z,p,T,f,rfl⟩
    · exact c.raise
    exact f.next (ih S Q z.symm (earlier p u))

theorem generates (h : Reviewed) (R : W.Point) :
    ∃ i j : ℤ, R=i • A+j • B := by
  rcases standard R with rfl|⟨P,e⟩
  · exact ⟨0,0,by simp⟩
  have v := growing P.num.natAbs
  obtain ⟨i,j,_,_,k⟩ := by_level h P.num.natAbs R P e (by omega)
  exact ⟨i,j,k⟩

theorem height_range (h : Reviewed) {P : Base} {R : W.Point}
    (e : P.X=coord R) (u : P.num ≤ 10^5091) :
    ∃ i j : ℤ, |i| < 1024 ∧ |j| < 1024 ∧ R=i • A+j • B := by
  have z : (10:ℤ)^5091 ≤ limit 9 := by decide +kernel
  exact by_level h 9 R P e (u.trans z)

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.generates
#print axioms A366724.Bay.MW.height_range
