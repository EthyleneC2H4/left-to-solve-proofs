import PairList
import PairSecond

namespace A366724.Pair
open Secant Contact
variable {a m d u v p q i j : ℕ}

def certified (row : Row) : Prop :=
  let (u,v,p,q) := row
  if q=1 then First u v p ∧ Second u v p
  else Double u v p q ∧ Double u v q p

def allClosed : List Row → Prop
  | [] => True
  | x::xs => certified x ∧ allClosed xs

theorem getRule {r : Row} {rs : List Row} (good : allClosed rs) (w : r ∈ rs) :
    certified r := by
  induction rs with
  | nil => simp at w
  | cons s rs ih =>
    rw [allClosed] at good
    rcases List.mem_cons.mp w with e|e
    · exact e.symm ▸ good.1
    exact ih good.2 e

theorem narrowed (good : allClosed ratios) (e : Sources a m d p q) :
    short (U m d) (V m d) := by
  obtain ⟨i,j,w⟩ := e.covered
  rcases contains e.hp e.hq e.shape ((D_dvd e.hit).trans w) with k|k|k|k|k
  · exact k
  · have t := getRule good k
    simp only [certified,if_true] at t
    exact (t.1 q a m d e rfl rfl).elim
  · have t := getRule good k
    simp only [certified,if_true] at t
    exact (t.2 p a m d e rfl rfl).elim
  · have t := getRule good k
    simp only [certified,if_neg e.hq.ne_one] at t
    exact (t.1 a m d e rfl rfl).elim
  have t := getRule good k
  simp only [certified,if_neg e.hp.ne_one] at t
  exact (t.2 a m d e rfl rfl).elim

theorem orient (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (w : total a m d ∣ p^i*q^j) :
    Sources a m d p q ∨ Sources a m d q p := by
  rcases (hard e).both p q i j hp hq w with h|h
  · exact .inl ⟨e,hp,hq,h.1,h.2,i,j,w⟩
  exact .inr ⟨e,hq,hp,h.1,h.2,j,i,by rwa [mul_comm (q^j)]⟩

theorem jumps (h : short (U m d) (V m d)) :
    common m d=m ∧ (d=m ∨ d=2*m) := by
  obtain ⟨u,v⟩ := h
  obtain ⟨x,y,_⟩ := decomp m d
  rw [u,mul_one] at x
  refine ⟨x,?_⟩
  rcases v with i|i <;> rw [i] at y <;> omega

end A366724.Pair
#print axioms A366724.Pair.narrowed
#print axioms A366724.Pair.orient
#print axioms A366724.Pair.jumps
