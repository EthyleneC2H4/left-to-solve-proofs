import VistaSet20000
import AtlasEntry
namespace A366724.Vista
open Contact Secant
variable {a m d : ℕ}

theorem first (e : Hit a m d) : 1666667 ≤ 2*(a+(m+d))+1 := by
  have h := Through1000001.spread e
  have x := e.ha
  have p := e.hl
  have q : 0 ≤ Moving.P a := by
    rcases x.eq_or_lt with v|v
    · rw [← v];decide
    exact (show 0 ≤ (a:ℤ)^4 by positivity).trans (Moving.Short.quartic v).1.le
  have w := (Moving.Short.quartic (show 2 ≤ a+(m+d) by omega)).2
  have b := (Moving.Short.quartic (show 2 ≤ a+(m+d)+m by omega)).1
  have l : ((a+(m+d)+m:ℕ):ℤ)^4 < 2*(((a+(m+d):ℕ):ℤ)+1)^4 :=
    by linarith only [q,w,b,e.eq]
  by_contra! s
  have c : 1000000^4 ≤ ((a+(m+d)+m:ℕ):ℤ)^4 :=
    pow_le_pow_left₀ (by decide) (by omega) _
  have t : (((a+(m+d):ℕ):ℤ)+1)^4 ≤ 833334^4 :=
    pow_le_pow_left₀ (by positivity) (by omega) _
  linarith only [l,c,t]

theorem quadratic (e : Hit a m d) (ha : a ≤ 20000) : (2*a+1)^2 ≤ 2*(a+(m+d))+1 := by
  by_contra! bad
  have f := first e
  have t := bad.trans_le (Nat.pow_le_pow_left (show 2*a+1 ≤ 2*20000+1 by omega) 2)
  have g := e.ha
  have x := e.hl
  have m' := e.positive
  have eq := e.eq
  unfold Moving.P at eq
  exact upto20000 a (a+(m+d):ℕ) (a+(m+d)+m:ℕ) (by omega) (by omega)
    (by omega) (by norm_num;omega) (by omega) (by omega) (by omega) eq

theorem large (e : Hit a m d) (ha : a ≤ 20000) : 10^2318 < m :=
  e.huge (quadratic e ha)

theorem five_primes (e : Hit a m d) (ha : a ≤ 20000) : 5 ≤ (total a m d).primeFactors.card :=
  Atlas.remote e (ha.trans (by decide +kernel)) (quadratic e ha)

theorem three_remain {p q r i j k w : ℕ} (e : Hit a m d) (ha : a ≤ 20000)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (wp : 0 < w) (z : total a m d ∣ p^i*q^j*r^k*w) : 10^1133 < w := by
  by_contra! h
  have b := Atlas.three e hp hq hr wp z
  have f := Nat.mul_le_mul (Nat.mul_le_mul_left (10^12) (Nat.pow_le_pow_left ha 9))
    (Nat.pow_le_pow_left h 2)
  exact (large e ha).not_ge ((show m ≤ m+d+m by omega).trans (b.trans (f.trans (by decide +kernel))))

theorem four_remain {p q r t i j k l w : ℕ} (e : Hit a m d) (ha : a ≤ 20000)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime)
    (wp : 0 < w) (z : total a m d ∣ p^i*q^j*r^k*t^l*w) : 10^296 < w := by
  by_contra! h
  have b := Atlas.four_power e hp hq hr ht wp z
  have f := Nat.mul_le_mul (Nat.mul_le_mul_left (10^82) (Nat.pow_le_pow_left ha 38))
    (Nat.pow_le_pow_left h 7)
  exact (large e ha).not_ge ((show m ≤ m+d+m by omega).trans (b.trans (f.trans (by decide +kernel))))

end A366724.Vista
#print axioms A366724.Vista.quadratic
#print axioms A366724.Vista.large
#print axioms A366724.Vista.five_primes
#print axioms A366724.Vista.three_remain
#print axioms A366724.Vista.four_remain
