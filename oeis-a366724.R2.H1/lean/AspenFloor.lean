import AspenAll
import DahliaFinal
import MapleFinal

namespace A366724.Aspen

theorem lower {b c z w n : ℕ} (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) : 65536 < n := by
  have p := Dahlia.lower l h e u (Maple.lower l h e u)
  have v : 65536≤n := by
    by_contra! q
    exact all n p q b c w z l h e u
  rcases v.eq_or_lt with r|r
  · subst n
    exact absurd (Nat.isUnit_iff.mp (u 2 (by decide))) (by decide)
  exact r

theorem isolated {b c w z n : ℕ} (p : 10≤b) (i : b<c)
    (f : (b:ℤ)^4+2*(b:ℤ)^3-13*(b:ℤ)^2+82*(b:ℤ)-96=24*(w:ℤ))
    (g : (c:ℤ)^4+2*(c:ℤ)^3-13*(c:ℤ)^2+82*(c:ℤ)-96=48*(w:ℤ))
    (e : w=z^2*n) (u : Squarefree n) : 65536<n := by
  apply lower p (c:=c) _ e u
  exact ⟨by omega,i,f,g⟩

end A366724.Aspen
#print axioms A366724.Aspen.lower
#print axioms A366724.Aspen.isolated

