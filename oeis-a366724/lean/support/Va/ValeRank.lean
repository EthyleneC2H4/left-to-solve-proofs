import ValeFall

namespace A366724.Vale.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def limit : ℕ → ℤ
  | 0 => 4300000
  | k+1 => (limit k)^4/79092821217201094656

theorem growth {a : ℤ} (h : 4300000 ≤ a) : a+1 ≤ a^4/79092821217201094656 := by
  rw [Int.le_ediv_iff_mul_le (by decide : (0:ℤ) < 79092821217201094656)]
  obtain ⟨w,r,s⟩ := exists_nonneg_add_of_le h
  rw [← s]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem growing (k : ℕ) : 4300000+(k:ℤ) ≤ limit k := by
  induction k with
  | zero => norm_num [limit]
  | succ k ih =>
    rw [limit,Nat.cast_succ,← add_assoc]
    exact (add_le_add_left ih 1).trans (growth (by omega))

theorem earlier {u v : ℤ} {k : ℕ} (a : u^4 ≤ 79092821217201094656*v)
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
    ∃ i j l : ℤ, R=i • A+j • B+l • C := by
  rcases standard R with rfl|⟨P,e⟩
  · exact ⟨0,0,0,by simp⟩
  have v := growing P.num.natAbs
  obtain ⟨i,j,l,_,_,_,k⟩ := by_level h P.num.natAbs R P e (by omega)
  exact ⟨i,j,l,k⟩

def digits : ℕ → ℕ
  | 0 => 9
  | n+1 => 4*digits n-20

theorem digits_min (n : ℕ) : 9 ≤ digits n := by
  induction n with
  | zero => decide
  | succ n ih => rw [digits];omega

theorem raised (h : Reviewed) (n : ℕ) (R : W.Point) (P : Base) (e : P.X=coord R)
    (u : P.num ≤ 10^digits n) : Code R (6+n) := by
  induction n generalizing R P with
  | zero =>
    exact by_level h 6 R P e (u.trans (by decide +kernel))
  | succ n ih =>
    rcases one_step h e with c|⟨S,Q,z,p,T,f,rfl⟩
    · exact c.raise
    apply f.next
    apply ih S Q z.symm
    have s : Q.num^4 ≤ (10^digits n)^4 := by
      apply le_trans p
      apply le_trans (mul_le_mul_of_nonneg_left u (by decide))
      apply le_trans (mul_le_mul_of_nonneg_right
        (by decide : (79092821217201094656:ℤ) ≤ 10^20) (by positivity))
      have y := digits_min n
      rw [← pow_add,← pow_mul,show 20+digits (n+1)=digits n*4 by rw [digits];omega]
    by_contra! w
    exact (pow_lt_pow_left₀ w (by positivity) (by decide : (4:ℕ) ≠ 0)).not_ge s

end
end A366724.Vale.MW
#print axioms A366724.Vale.MW.generates
#print axioms A366724.Vale.MW.raised
