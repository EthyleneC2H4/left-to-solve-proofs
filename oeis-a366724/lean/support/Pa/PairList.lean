import PairLabel

namespace A366724.Pair
abbrev Row := ℕ × ℕ × ℕ × ℕ

def ratios : List Row :=
  [
    (1,3,5,1),
    (1,4,5,1),
    (2,1,5,1),
    (2,3,5,7),
    (2,5,3,7),
    (2,7,3,11),
    (3,1,7,1),
    (3,2,5,1),
    (3,4,5,7),
    (3,5,11,1),
    (3,7,5,13),
    (3,8,7,11),
    (3,10,13,1),
    (3,11,7,17),
    (4,1,3,5),
    (4,3,7,11),
    (4,5,3,13),
    (4,7,5,11),
    (4,9,13,17),
    (4,11,5,19),
    (4,13,7,17),
    (4,15,19,23),
    (4,17,5,7),
    (5,1,5,11),
    (5,2,5,7),
    (5,3,5,13),
    (5,6,5,11),
    (5,7,5,17),
    (5,14,5,19),
    (5,19,5,29),
    (6,1,7,13),
    (6,5,11,17),
    (6,7,13,19),
    (6,11,17,23),
    (6,13,5,19),
    (6,17,23,29),
    (6,19,5,31),
    (6,25,31,37),
    (7,1,5,7),
    (7,2,3,7),
    (7,5,7,19),
    (7,10,7,17),
    (7,17,7,31),
    (8,1,3,17),
    (8,3,11,19),
    (8,5,7,13),
    (8,7,5,23),
    (8,9,5,17),
    (8,11,3,19),
    (8,13,7,29),
    (8,15,23,31),
    (8,17,5,11),
    (8,21,29,37),
    (8,23,13,31),
    (8,25,11,41),
    (8,31,13,47),
    (8,33,7,41),
    (11,1,11,23),
    (11,2,11,13),
    (11,26,11,37),
    (12,1,5,13),
    (12,5,17,29),
    (12,7,19,31),
    (12,13,5,37),
    (12,17,29,41),
    (12,19,31,43),
    (12,25,7,37),
    (12,29,41,53),
    (12,35,47,59),
    (12,37,7,61),
    (12,47,59,71),
    (12,49,61,73),
    (13,11,13,37),
    (17,7,17,41),
    (17,14,17,31),
    (19,5,19,43),
    (19,10,19,29),
    (23,1,23,47),
    (23,2,5,23),
    (24,1,5,7),
    (24,5,29,53),
    (24,13,37,61),
    (24,19,43,67),
    (24,23,47,71),
    (24,25,7,73),
    (24,35,59,83),
    (24,49,73,97),
    (24,55,79,103),
    (24,59,83,107),
    (24,65,89,113),
    (24,73,11,97),
    (24,77,5,101),
    (24,79,103,127),
    (24,83,107,131),
    (24,89,113,137),
    (24,101,5,149),
    (24,103,127,151) ]

def short (u v : ℕ) : Prop := u=1 ∧ (v=1 ∨ v=2)

def possible (u v : ℕ) :=
  let n := D u v
  if n=1 then decide (u=1 ∧ (v=1 ∨ v=2))
  else if (rest n).minFac^24 % rest n = 0 then
    ratios.contains (u,v,label n)
  else true

set_option maxRecDepth 65000 in
set_option maxHeartbeats 40000000 in
theorem complete :
    ∀ u : Fin 49, ∀ v : Fin 207, 0 < u.val → 0 < v.val → 10*v.val < 43*u.val →
      v.val.gcd u.val=1 → possible u.val v.val = true := by
  decide +kernel

theorem contains {u v p q i j : ℕ} (hp : p.Prime) (hq : q.Prime) (s : Size u v)
    (w : D u v ∣ p^i*q^j) :
    short u v ∨
    (u,v,p,1) ∈ ratios ∨ (u,v,q,1) ∈ ratios ∨
    (u,v,p,q) ∈ ratios ∨ (u,v,q,p) ∈ ratios := by
  have l := s.low
  have t := s.comp
  have f := complete ⟨u,by omega⟩ ⟨v,by omega⟩ s.pos s.vp t s.cop
  change possible u v=true at f
  unfold possible at f
  dsimp only at f
  by_cases e : D u v=1
  · rw [if_pos e,decide_eq_true_eq] at f
    exact .inl f
  obtain ⟨g,h⟩ := classify hp hq s w e
  rw [if_neg e,if_pos (Nat.mod_eq_zero_of_dvd g),List.contains_iff_mem] at f
  right
  rcases h with a|a|a|a <;> rw [a] at f
  · exact .inl f
  · exact .inr (.inl f)
  · exact .inr (.inr (.inl f))
  exact .inr (.inr (.inr f))

end A366724.Pair
#print axioms A366724.Pair.complete
#print axioms A366724.Pair.contains
