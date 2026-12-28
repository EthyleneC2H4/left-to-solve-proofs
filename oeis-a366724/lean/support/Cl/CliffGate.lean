import CliffFinal
import TubeDone

namespace A366724.Cliff
open Contact OMA.R_oeis_a366724_R2 Fork Quartic
variable {a m d : ℕ}

theorem not_two (e : Hit a m m) : False := by
  have y := Through1000001.spread e
  exact no_two (Bay.actual_plane e) (by omega)

theorem not_four (e : Hit a m (3*m)) : False := by
  have y := Through1000001.spread e
  have h := e.eq
  rw [show m+3*m=4*m by omega] at h
  apply fourth (a:=a) (m:=m) (by exact_mod_cast e.ha) (by omega)
  unfold Moving.P at h
  push_cast at h
  exact h

theorem integral (e : Hit a m d) : ¬ m ∣ m+d := by
  intro div
  have p := (Fixed.integral e div).1
  rcases (show d=m ∨ d=3*m by omega) with rfl|rfl
  · exact not_two e
  exact not_four e

theorem exclude_primes {a b c k p q i j : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Secant.Q b-Secant.Q a=24*(k:ℤ)) (r : Secant.Q c-Secant.Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) : ¬ k ∣ p^i*q^j := by
  intro w
  have u := (Bay.two_large ha ab bc l r hp hq w).1
  let m := c-b
  have x : b=a+(m+m) := by unfold m;omega
  have t : c=a+(m+m)+m := by unfold m;omega
  apply not_two (a:=a) (m:=m)
  refine ⟨ha,by omega,by omega,?_⟩
  change Secant.Q a+Secant.Q (a+(m+m)+m)=2*Secant.Q (a+(m+m))
  rw [← t,← x]
  linarith only [l,r]

theorem not_divisible {a b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (e : Secant.Q a+Secant.Q c=2*Secant.Q b) (v : c-b < b-a) :
    ¬ (c-b) ∣ (b-a) := by
  have p : (c-b)+(b-a-(c-b))=b-a := by omega
  intro g
  apply integral (a:=a) (m:=c-b) (d:=b-a-(c-b)) _ (by rwa [p])
  refine ⟨ha,by omega,by omega,?_⟩
  rw [p,show a+(b-a)=b by omega,show b+(c-b)=c by omega]
  exact e

def rays : Prop := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 → ∀ a g : ℕ,
    large a u v g → 2^4096 ≤ g → ¬AP a u v g

theorem reduced : Fork.small ↔ rays := by
  constructor
  · intro test u v q _ ub a g k _
    exact test u v q ub a g k
  intro test u v q ub a g k p
  by_cases x : u=1
  · subst u
    have w := (move_hit k q).mp p
    rw [mul_one] at w
    exact integral w (dvd_add (Nat.dvd_refl _) (dvd_mul_right _ _))
  have up : 2 ≤ u := by have := q.1;omega
  exact test u v q up ub a g k ((Tube.need Tube.complete q ub k p).2 up) p

theorem h2 : H2 ↔ rays ∧ continued :=
  Fork.split_H2.trans (and_congr reduced Iff.rfl)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (rays ∧ continued) ∧ H3 :=
  Fork.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr reduced Iff.rfl)

end A366724.Cliff
#check @A366724.Cliff.integral
#check @A366724.Cliff.exclude_primes
#check @A366724.Cliff.mother
#print axioms A366724.Cliff.not_two
#print axioms A366724.Cliff.not_four
#print axioms A366724.Cliff.integral
#print axioms A366724.Cliff.exclude_primes
#print axioms A366724.Cliff.not_divisible
#print axioms A366724.Cliff.reduced
#print axioms A366724.Cliff.h2
#print axioms A366724.Cliff.mother
