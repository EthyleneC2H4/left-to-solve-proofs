import EndsLens
namespace A366724.LastFour

variable {b n l u r d : ℕ}

theorem bisect_ok {f : ℕ → Bool} (a : l ≤ b) (c : b < u) (k : u ≤ l+2^n)
    (w : ∀ z, l ≤ z → z < u → (f z=true ↔ z ≤ b)) : bisect f n l u=b := by
  induction n generalizing l u with
  | zero => simp [bisect];omega
  | succ n ih =>
    let z := (u+l)/2
    have g : l ≤ z := by unfold z;omega
    have h : z < u := by unfold z;omega
    rw [pow_succ] at k
    rw [bisect]
    change (if f z then bisect f n z u else bisect f n l z)=b
    split
    · next t =>
        exact ih ((w _ g h).mp t) c (by unfold z;omega)
          (fun i p q ↦ w i (g.trans p) q)
    next t =>
      have j : b < z := lt_of_not_ge (fun v ↦ t ((w _ g h).mpr v))
      exact ih a j (by unfold z;omega) (fun i p q ↦ w i p (q.trans h))

def advance (r d z : ℕ) :=
  decide (-(center z)^2 < 2*R r d (center z))

def locate (r d : ℕ) :=
  bisect (advance r d) ((cutoff r).log2+1) (r+d+1) (cutoff r+1)

namespace Lens
variable (f : Lens r d b)
include f

theorem decision (hr : 6 ≤ r) (z : ℕ) (p : r+d+1 ≤ z) :
    advance r d z=true ↔ z ≤ b := by
  have a := f.inside
  have w := f.dp
  have g := f.below
  have m := f.above
  have mid : 2*((r:ℤ)+d)+3 ≤ center b := by unfold center;omega
  have prm : 2*((r:ℤ)+d)+3 ≤ center z := by unfold center;omega
  have r6 : (6:ℤ) ≤ r := by omega
  have d1 : (1:ℤ) ≤ d := by omega
  rw [advance,decide_eq_true_eq]
  constructor
  · intro t
    by_contra! bad
    exact separate r6 d1 mid prm (by unfold center;omega)
      (by rwa [mul_comm _ 2]) (by rwa [mul_comm _ 2])
  intro l
  rcases l.eq_or_lt with e|e
  · exact e.symm ▸ m
  by_contra! bad
  have y : 0 < center z^2 := pow_pos (by unfold center;omega) _
  exact separate r6 d1 prm mid (by unfold center;omega) (by linarith only [y,bad])
    (by rwa [mul_comm _ 2])

theorem identifies (hr : 6 ≤ r) : locate r d=b := by
  have v := Nat.lt_log2_self (n:=cutoff r)
  exact bisect_ok f.inside (Nat.lt_succ_of_le f.height) (by omega)
    (fun z h _ ↦ f.decision hr z h)

theorem unique {k : ℕ} (hr : 6 ≤ r) (v : Lens r d k) : b=k :=
  (f.identifies hr).symm.trans (v.identifies hr)

end Lens
end A366724.LastFour
#check @A366724.LastFour.Lens.identifies
#print axioms A366724.LastFour.Lens.identifies
#print axioms A366724.LastFour.Lens.unique
