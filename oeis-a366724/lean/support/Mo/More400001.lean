import GrowingBase
import Through400001

namespace A366724.Through400001
open Dec26 Contact Secant

theorem spread {a m d : ℕ} (h : Hit a m d) : 400000 < m+d+m :=
  large_span Deep.up400000 (by decide) (by decide) h

theorem weight {a m d p q r w : ℕ} (e : Hit a m d)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w)
    (h : total a m d ∣ p*q*r*w) : 1573 ≤ w := by
  have t := Fresh.linear e hp hq hr pq pr qr s h
  have l := spread e
  omega

theorem beyond :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ FarOrdinary 400000 C ∧ FarPath 400000) :=
  Dec26.advance Deep.up400000 Beam.up400000 (by decide) (by decide) (by decide) (by decide)

end A366724.Through400001
#check @A366724.Through400001.beyond
#print axioms A366724.Through400001.spread
#print axioms A366724.Through400001.weight
#print axioms A366724.Through400001.beyond


