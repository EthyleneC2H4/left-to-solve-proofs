import PairSample
namespace A366724.Pair

def every (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && every f n

theorem every_spec {f : ℕ → Bool} {i n : ℕ} (a : every f n = true) (b : i < n) :
    f i = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [every,Bool.and_eq_true] at a
    rcases Nat.lt_succ_iff.mp b |>.eq_or_lt with t|t
    · exact t.symm ▸ a.1
    exact ih a.2 t

theorem repeatPower {p l t : ℕ} (e : p^(t+1)%l=p%l) (i : ℕ) :
    p^(i%t+1)%l=p^(i+1)%l := by
  have add (r n : ℕ) : p^(r+t*n+1) ≡ p^(r+1) [MOD l] := by
    induction n with
    | zero => simp [Nat.ModEq]
    | succ n ih =>
      rw [Nat.mul_succ,← add_assoc,add_assoc _ t 1,pow_add p _ (t+1)]
      have h : p^(t+1) ≡ p [MOD l] := e
      have w := h.mul_left (p^(r+t*n))
      rw [← pow_succ] at w
      exact w.trans ih
  have f := add (i%t) (i/t)
  rw [Nat.mod_add_div] at f
  exact f.symm

theorem splitIndex {b x : ℕ} (b0 : 0 < b) (x0 : 0 < x) (i : ℕ) :
    ∃ t < x, i%b+b*t=i%(b*x) := by
  let e := i%(b*x)
  have h : e < b*x := Nat.mod_lt _ (Nat.mul_pos b0 x0)
  refine ⟨e/b,(Nat.div_lt_iff_lt_mul b0).mpr (by rwa [mul_comm x]),?_⟩
  have t : e%b=i%b := Nat.mod_mod_of_dvd i (dvd_mul_right _ _)
  rw [← t,Nat.mod_add_div]

def residue (p l t r i : ℕ) := p^(i%t+1)*r%l

theorem residue_ok {p l t r i n : ℕ} (e : p^(t+1)%l=p%l) (d : t ∣ n) :
    residue p l t r (i%n)=p^(i+1)*r%l := by
  unfold residue
  rw [Nat.mod_mod_of_dvd i d]
  exact (show p^(i%t+1) ≡ p^(i+1) [MOD l] from repeatPower e i).mul_right r

end A366724.Pair
#print axioms A366724.Pair.residue_ok
#print axioms A366724.Pair.splitIndex
