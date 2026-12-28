import GateResidue
namespace A366724.Bay.Check

structure Split where
  x : ℤ
  m : ℤ
  i : ℕ
  r : ℕ
  p : ℕ
  q : ℕ
  k : ℕ
  s : ℕ
  rule : Admitted x m i
  parity : (x+m)%2=1
  scale : r=1 ∨ r=2
  hp : p.Prime
  hq : q.Prime
  ne : p ≠ 2
  kp : 0 < k
  sp : 0 < s
  eqM : m=↑(p^k*r:ℕ)
  eqJ : J x m=↑(q^s*(if r=1 then 8 else 2):ℕ)
  high : 50000 < q^s
  odd : r=2 → q%4=3

namespace Split
variable (w : Split)

theorem first (v : w.r=1) : w.m=(w.p:ℤ)^w.k := by
  rw [w.eqM,v,mul_one,Nat.cast_pow]
theorem second (v : w.r=2) : w.m=(w.p:ℤ)^w.k*2 := by
  rw [w.eqM,v,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]

theorem quotient (v : w.r=1) : J w.x w.m=8*(w.q:ℤ)^w.s := by
  rw [w.eqJ,if_pos v,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm]

theorem label (e : w.r=2) : w.i=1 ∨ w.i=2 := by
  have k := w.second e
  have h := w.rule.parity
  have u := w.rule.small
  have v := w.parity
  omega

theorem qside (l : ℕ) (lp : l.Prime) (ll : 2 < l) (d : l ≠ w.q) :
    ¬(l:ℤ) ∣ J w.x w.m := by
  rw [w.eqJ,Int.ofNat_dvd]
  intro z
  rcases lp.dvd_mul.mp z with h|h
  · exact d ((Nat.prime_dvd_prime_iff_eq lp w.hq).mp (lp.dvd_of_dvd_pow h))
  have k : l ∣ 2^3 := h.trans (by split <;> decide)
  exact ll.not_ge (Nat.le_of_dvd (by decide) (lp.dvd_of_dvd_pow k))

theorem impossible2 (v : w.r=1) (b : w.i=0) (c : w.q=2) : False := by
  have y := w.quotient v
  have u := w.rule.three.mpr (.inl b)
  have t := w.rule.parity.mpr (.inl b)
  rw [c,Nat.cast_ofNat] at y
  have d := prime2 w.rule.eq u y
  have p : w.p=3 := by
    rw [w.first v,← Nat.cast_pow] at d
    have z : 3 ∣ w.p^w.k := by exact_mod_cast d
    exact ((Nat.prime_dvd_prime_iff_eq Nat.prime_three w.hp).mp (Nat.prime_three.dvd_of_dvd_pow z)).symm
  have h : 3 ≤ w.s := by
    by_contra! a
    have j := Nat.pow_le_pow_right (by decide : 0 < 2) a.le
    have r := w.high
    rw [c] at r
    omega
  have div : (64:ℤ) ∣ J w.x w.m := by
    rw [y,show (64:ℤ)=8*2^3 by decide]
    exact mul_dvd_mul_left _ (pow_dvd_pow _ h)
  have q := (four_residue w.rule.eq t).2 div
  have a : w.m%80=1 ∨ w.m%80=3 ∨ w.m%80=9 ∨ w.m%80=27 := by
    rw [w.first v,p,Nat.cast_ofNat]
    generalize w.k=k
    induction k with
    | zero => decide
    | succ k ih =>
      simp only [pow_succ]
      omega
  exact w.qside 5 (by decide) (by decide) (by omega) (both5 w.rule.eq (by omega))

end Split
end A366724.Bay.Check
#print axioms A366724.Bay.Check.Split.impossible2
