import StratumPair
namespace A366724.Horizon
open Polynomial
noncomputable section

namespace Gauge
variable {R : Type} [CommRing R] {L K : R[X]} {g : R}
  {m n t : ℕ} {p q : Pair R[X]} {b c x y : R}

theorem shift {z : R[X]} (h : Gauge L K g m t p b x)
    (w : Layer z t y) (e : t ≤ 2) : Gauge L K g m t (p.shift z) b (x+y) := by
  have f := h.ac
  refine ⟨h.main,h.base,h.bn,(natDegree_add_le _ _).trans (max_le f (w.le.trans (by omega))),h.bc,?_⟩
  have k : Layer (p.a+p.a) (3+m) 0 :=
    Layer.of_lt ((natDegree_add_le _ _).trans_lt (by omega))
  have u := k.add (h.main.mul h.bc)
  rw [Pair.shifting]
  exact ((h.val.add ((w.mul u).reindex (by omega))).add
    (w.sq.raise (by omega))).rep (by ring)

theorem drop (h : Gauge L K g m 2 p b 0) {a : R} (e : g*b*a=1) :
    ∃ z, Gauge L K g m 1 p b z := by
  refine ⟨a*(p.norm L K).coeff (m+3+1),h.main,h.base,h.bn,h.ac,h.bc,?_,?_⟩
  · exact (h.val.rep (mul_zero _)).down
  rw [← mul_assoc,e,one_mul]

variable [IsDomain R]
theorem sum (h : Gauge L K g m t p b x) (u : Gauge L K g n t q c y)
    (d : n < m) (e : t ≤ 2) : Gauge L K g m t (p.add q) b (x+y) := by
  have f := (h.bc.add (u.bc.raise d)).rep (add_zero _)
  refine ⟨h.main,h.base,h.bn,(natDegree_add_le _ _).trans (max_le h.ac (u.ac.trans (by omega))),f,?_⟩
  apply (h.bc.mul u.bc).cancel (mul_ne_zero h.bn u.bn)
  rw [Pair.addition]
  have w := (u.bc.mul h.val).add ((h.bc.mul u.val).reindex (by omega))
  have z : Layer ((p.cross q)^2) (m+n+(m+3+t)) 0 := by
    apply Layer.of_lt
    rw [pow_two]
    have k := h.cross_bound u d.le
    exact natDegree_mul_le.trans_lt ((Nat.add_le_add k k).trans_lt (by omega))
  exact (((f.mul w).reindex (by omega)).sub z).rep (by ring)

end Gauge
end
end A366724.Horizon
#print axioms A366724.Horizon.Gauge.shift
#print axioms A366724.Horizon.Gauge.sum
