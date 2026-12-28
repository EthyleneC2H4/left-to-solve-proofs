import ContactIndex
namespace A366724.Contact
open A366724.Moving Finset
variable {a m d n M w : ℕ}

namespace Hit
variable (h : Hit a m d)
include h

theorem prime_bound (l : Interval n M) (wp : 0 < w)
    (P e : Fin (n+2) → ℕ) (pr : ∀ j, (P j).Prime)
    (div : mass n m d ∣ (∏ j, P j^e j)*w) :
    m ≤ 10^41*a^52*(M*w)^7 := by
  let f (i : Fin (n+2+1)) := piece m d i.val
  have pair (i j : Fin (n+2+1)) (ne : i≠j) : (f i).gcd (f j) ∣ overlap a*M := by
    rcases ne.lt_or_gt with p|p
    · exact h.separate l p j.isLt
    rw [Nat.gcd_comm]
    exact h.separate l p i.isLt
  obtain ⟨i,r⟩ := pigeon P e pr f pair (fun j ↦ sub j.isLt) div
  obtain ⟨p,q⟩ := overlap_bound h.ha
  have k : f i ≤ 1968*a^5*M*w := (Nat.le_of_dvd (mul_pos (mul_pos p l.1) wp) r).trans
    (Nat.mul_le_mul_right w (Nat.mul_le_mul_right M q))
  have g := (h.bound i.val).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left k 7))
  linarith only [g,Nat.zero_le (a^52*(M*w)^7)]

theorem no_piece (l : Interval n M) (wp : 0 < w)
    (low : 10^41*a^52*(M*w)^7 < m) (i : ℕ) :
    ¬piece m d i ∣ overlap a*M*w := by
  intro q
  obtain ⟨p,t⟩ := overlap_bound h.ha
  have k := (Nat.le_of_dvd (mul_pos (mul_pos p l.1) wp) q).trans
    (Nat.mul_le_mul_right w (Nat.mul_le_mul_right M t))
  have g := (h.bound i).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left k 7))
  exact low.not_ge (by linarith only [g,Nat.zero_le (a^52*(M*w)^7)])

theorem distinct (l : Interval n M) (wp : 0 < w)
    (low : 10^41*a^52*(M*w)^7 < m) :
    ∃ p e : Fin (n+3) → ℕ, Function.Injective p ∧
      ∀ i, (p i).Prime ∧ 0 < e i ∧ p i^e i ∣ piece m d i.val ∧ ¬p i^e i ∣ overlap a*M*w := by
  have t (i : Fin (n+3)) : ∃ p e : ℕ,
      p.Prime ∧ p^e ∣ piece m d i.val ∧ ¬p^e ∣ overlap a*M*w := by
    have k := h.no_piece l wp low i.val
    rw [Nat.dvd_iff_prime_pow_dvd_dvd] at k
    push Not at k
    exact k
  choose p e y using t
  refine ⟨p,e,?_,?_⟩
  · intro i j eq
    by_contra ne
    obtain ⟨_,a1,b1⟩ := y i
    obtain ⟨_,a2,b2⟩ := y j
    have r : (piece m d i.val).gcd (piece m d j.val) ∣ overlap a*M := by
      rcases (show i ≠ j from ne).lt_or_gt with k|k
      · exact h.separate l k j.isLt
      rw [Nat.gcd_comm]
      exact h.separate l k i.isLt
    have z := r.trans (dvd_mul_right _ w)
    rw [eq] at a1 b1
    rcases le_total (e i) (e j) with a|a
    · exact b1 ((Nat.dvd_gcd a1 ((pow_dvd_pow _ a).trans a2)).trans z)
    exact b2 ((Nat.dvd_gcd ((pow_dvd_pow _ a).trans a1) a2).trans z)
  intro i
  obtain ⟨r,u,g⟩ := y i
  refine ⟨r,Nat.pos_of_ne_zero ?_,u,g⟩
  intro e0
  rw [e0,pow_zero] at g
  exact g (one_dvd _)

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.prime_bound
#print axioms A366724.Contact.Hit.distinct
