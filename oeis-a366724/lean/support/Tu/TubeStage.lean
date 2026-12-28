import ForkMother
import OrderedEntry
import TubeStart

namespace A366724.Tube
open Fork OMA.R_oeis_a366724_R2 Contact

def threshold (u v g : ℕ) : Prop :=
  (u=1 → (v=1 ∨ v=3) ∧ 10^(10^308:ℕ) < g) ∧ (2 ≤ u → 2^4096 ≤ g)

theorem first_choice {v g : ℕ} (p : 0 < g)
    (r : g+g*v=2*g ∨ g+g*v=4*g) : v=1 ∨ v=3 := by
  have e : 1+v=2 ∨ 1+v=4 := by
    rcases r with r|r
    · left
      apply Nat.eq_of_mul_eq_mul_left p
      rwa [mul_add,mul_one,mul_comm g 2]
    right
    apply Nat.eq_of_mul_eq_mul_left p
    rwa [mul_add,mul_one,mul_comm g 4]
  omega

theorem integral {a v g : ℕ} (q : starts 1 v) (k : large a 1 v g)
    (p : AP a 1 v g) : (v=1 ∨ v=3) ∧ 10^(10^308:ℕ) < g := by
  have w := (move_hit k q).mp (by simpa using p)
  rw [mul_one] at w
  have y := Fixed.integral w (dvd_add (Nat.dvd_refl _) (dvd_mul_right _ _))
  exact ⟨first_choice k.2.1 y.1,y.2⟩

theorem need (s : Each slopes) {a u v g : ℕ} (q : starts u v) (ub : u ≤ 5)
    (k : large a u v g) (p : AP a u v g) : threshold u v g := by
  constructor
  · rintro rfl
    exact integral q k (by simpa using p)
  intro up
  exact stage s up ub q.2.1 q.2.2.1 q.2.2.2 k.1 k.2.1 k.2.2 p

def tiny : Prop :=
  ∀ u v : ℕ, starts u v → u ≤ 5 → ∀ a g : ℕ,
    large a u v g → threshold u v g → ¬ AP a u v g

theorem sharpen (s : Each slopes) : small ↔ tiny := by
  constructor
  · intro h u v q ub a g k _
    exact h u v q ub a g k
  intro h u v q ub a g k p
  exact h u v q ub a g k (need s q ub k p) p

theorem equivalent (s : Each slopes) :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (tiny ∧ continued) ∧ H3 :=
  Fork.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr (sharpen s) Iff.rfl)

theorem jump (s : Each slopes) {a m d : ℕ} (h : Hit a m d) (ub : U m d ≤ 5) :
    threshold (U m d) (Contact.V m d) (common m d) := by
  let g := common m d
  let u := U m d
  let v := Contact.V m d
  have gp : 0 < g := h.cp
  have mu : g*u=m := (decomp m d).1
  have dv : g*v=d := (decomp m d).2.1
  have q : starts u v := by
    refine ⟨h.up,?_,h.primitive.symm,?_⟩
    · by_contra! l
      rw [show v=0 by omega,mul_zero] at dv
      have := h.positive
      omega
    apply Nat.lt_of_mul_lt_mul_left (a:=g)
    rw [mul_left_comm g 10,mul_left_comm g 43,mu,dv]
    exact h.right
  have k : large a u v g := by
    refine ⟨h.ha,gp,?_⟩
    rw [mul_add,mul_left_comm g 2,mu,dv]
    have := Through1000001.spread h
    omega
  exact need s q ub k ((move_hit k q).mpr (by rwa [mu,dv]))

end A366724.Tube
#print axioms A366724.Tube.jump
#print axioms A366724.Tube.equivalent
