import GrowingBase
import Through600001

namespace A366724.Through600001
open Dec26 Contact Secant

theorem spread {a m d : ℕ} (h : Hit a m d) : 600000 < m+d+m :=
  large_span Deep.up600000 (by decide) (by decide) h

theorem weight {a m d p q r w : ℕ} (e : Hit a m d)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w)
    (h : total a m d ∣ p*q*r*w) : 2359 ≤ w := by
  have t := Fresh.linear e hp hq hr pq pr qr s h
  have l := spread e
  omega

theorem beyond :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ FarOrdinary 600000 C ∧ FarPath 600000) :=
  Dec26.advance Deep.up600000 Beam.up600000 (by decide) (by decide) (by decide) (by decide)

end A366724.Through600001
#check @A366724.Through600001.beyond
#print axioms A366724.Through600001.spread
#print axioms A366724.Through600001.weight
#print axioms A366724.Through600001.beyond


