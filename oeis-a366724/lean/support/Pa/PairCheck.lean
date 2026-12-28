import PairPeriod
namespace A366724.Pair

/-- Zero in a prime slot leaves that coordinate unrestricted. -/
structure Task where
  u : ℕ
  v : ℕ
  p : ℕ
  q : ℕ
  r : ℕ
  z : ℕ
  ban : ℕ

structure Task.Fit (w : Task) (a g y i j : ℕ) : Prop where
  node : Node w.u w.v a g y
  left : w.p ≠ 0 → g=w.p^(i+1)*w.r
  right : w.q ≠ 0 → y=w.q^(j+1)*w.z
  ban : 0 < w.ban → y%w.ban ≠ 0

def allow (w : Task) (l s t i j : ℕ) : Bool :=
  let g := residue w.p l s w.r i
  let y := residue w.q l t w.z j
  if w.p=0 then if w.q=0 then true else (allJ w.u w.v l).testBit y
  else if w.q=0 then decide ((if w.ban=l then 1 else 0) < col w.u w.v l g)
  else (col w.u w.v l g).testBit y

variable {a g y i j l s t b c x z : ℕ} {w : Task}

theorem Task.Fit.allows (f : w.Fit a g y i j) (hl : 0 < l)
    (p : w.p^(s+1)%l=w.p%l) (q : w.q^(t+1)%l=w.q%l)
    (db : s ∣ b) (dc : t ∣ c) :
    allow w l s t (i%b) (j%c) = true := by
  have gy := col_hit f.node hl
  simp only [allow,residue_ok p db,residue_ok q dc]
  split
  · split
    · rfl
    next m =>
      rw [← f.right m]
      exact all_hit f.node hl
  next hp =>
    rw [← f.left hp]
    split
    · rw [decide_eq_true_eq]
      apply lt_of_lt_of_le _ (show 2^(y%l) ≤ col w.u w.v l (g%l) by
        by_contra! a
        rw [Nat.testBit_eq_false_of_lt a] at gy
        contradiction)
      split
      · next h =>
          exact Nat.one_lt_two_pow (by rw [← h];exact f.ban (h.symm ▸ hl))
      exact pow_pos (by decide) _
    next hq =>
      rw [← f.right hq]
      exact gy

end A366724.Pair
#print axioms A366724.Pair.Task.Fit.allows
