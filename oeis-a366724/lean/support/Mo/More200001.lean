import GrowingBase
import Through200001

namespace A366724.Through200001
open Dec26 Contact Secant

theorem spread {a m d : ℕ} (h : Hit a m d) : 200000 < m+d+m :=
  large_span Deep.up200000 (by decide) (by decide) h

theorem weight {a m d p q r w : ℕ} (e : Hit a m d)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r) (s : 0 < w)
    (h : total a m d ∣ p*q*r*w) : 787 ≤ w := by
  have t := Fresh.linear e hp hq hr pq pr qr s h
  have l := spread e
  omega

theorem beyond :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ FarOrdinary 200000 C ∧ FarPath 200000) :=
  Dec26.advance Deep.up200000 Beam.up200000 (by decide) (by decide) (by decide) (by decide)

end A366724.Through200001
#check @A366724.Through200001.beyond
#print axioms A366724.Through200001.spread
#print axioms A366724.Through200001.weight
#print axioms A366724.Through200001.beyond

