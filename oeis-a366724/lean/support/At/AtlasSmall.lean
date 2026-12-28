import AtlasCard
import AtlasPower
namespace A366724.Atlas.Shape

variable {a g u v z W p q r t i j k l w : ℕ} (h : Shape a g u v z W)
include h

theorem beyond3 (low : 10^2318 < g*(v+2*u)) (cap : a ≤ 645)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (wp : 0 < w)
    (e : W ∣ p^i*q^j*r^k*w) : 10^1140 < w := by
  by_contra! b
  have y := Nat.mul_le_mul (Nat.mul_le_mul_left (10^12) (Nat.pow_le_pow_left cap 9))
    (Nat.pow_le_pow_left b 2)
  exact low.not_ge ((h.triple hp hq hr wp e).trans (y.trans (by decide +kernel)))

theorem beyond4 (low : 10^2318 < g*(v+2*u)) (cap : a ≤ 645)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime) (wp : 0 < w)
    (e : W ∣ p^i*q^j*r^k*t^l*w) : 10^304 < w := by
  by_contra! b
  have y := Nat.mul_le_mul (Nat.mul_le_mul_left (10^82) (Nat.pow_le_pow_left cap 38))
    (Nat.pow_le_pow_left b 7)
  exact low.not_ge ((h.quartet hp hq hr ht wp e).trans (y.trans (by decide +kernel)))

theorem many (low : 10^2318 < g*(v+2*u)) (cap : a ≤ 645) (wp : W ≠ 0) :
    5 ≤ W.primeFactors.card := by
  by_contra! small
  obtain ⟨p,q,r,t,i,j,k,l,hp,hq,hr,ht,e⟩ := at_most_four W wp (by omega)
  have y := h.beyond4 low cap hp hq hr ht (by decide : 0 < 1)
    (i:=i) (j:=j) (k:=k) (l:=l) (by rw [mul_one,e])
  exact (by decide +kernel : ¬(10:ℕ)^304 < 1) y

theorem many_general (low : 10^2318 < g*(v+2*u)) (cap : a ≤ 10^58) (wp : W ≠ 0) :
    5 ≤ W.primeFactors.card := by
  by_contra! small
  obtain ⟨p,q,r,t,i,j,k,l,hp,hq,hr,ht,e⟩ := at_most_four W wp (by omega)
  have y := h.quartet hp hq hr ht (by decide : 0 < 1)
    (i:=i) (j:=j) (k:=k) (l:=l) (by rw [mul_one,e])
  rw [one_pow,mul_one] at y
  exact low.not_ge (y.trans ((Nat.mul_le_mul_left _ (Nat.pow_le_pow_left cap 38)).trans (by decide +kernel)))

end A366724.Atlas.Shape
#print axioms A366724.Atlas.Shape.beyond3
#print axioms A366724.Atlas.Shape.beyond4
#print axioms A366724.Atlas.Shape.many
#print axioms A366724.Atlas.Shape.many_general
