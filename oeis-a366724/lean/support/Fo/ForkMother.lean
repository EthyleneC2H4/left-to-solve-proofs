import ForkEntry
import StoneEntry

namespace A366724.Fork
open OMA.R_oeis_a366724_R2 Contact Quartic

def starts (u v : ℕ) :=
  0 < u ∧ 0 < v ∧ u.Coprime v ∧ 10*v < 43*u

def large (a u v g : ℕ) :=
  0 < a ∧ 0 < g ∧ 1000000 < g*(2*u+v)

def small : Prop := ∀ u v : ℕ, starts u v → u ≤ 5 →
    ∀ a g : ℕ, large a u v g → ¬ AP a u v g

def continued : Prop := ∀ u v : ℕ, starts u v → 6 ≤ u →
    ∀ t : ℝ, limit u v t → ∀ n : ℕ,
    ∀ a g : ℕ, large a u v g → ¬ certify a u v g ((direction u v t).convergent n)

theorem all_hits : H2 ↔ ∀ a m d : ℕ, ¬ Hit a m d := by
  constructor
  · intro test a m d h
    have p : inc a (m+d) = inc (a+(m+d)) m := by
      change Moving.P (a+(m+d))-Moving.P a=Moving.P (a+(m+d)+m)-Moving.P (a+(m+d))
      linarith only [h.eq]
    exact reduce_starts test _ _ _ h.hl h.fall h.ha (start_bound h.ha h.hh h.hl p) p
  intro test
  change FixedImbalance
  intro d m a hd hm _ ha _ _ w
  apply lt_of_le_of_ne w
  intro eq
  apply test a m d
  refine ⟨ha,by omega,hm,?_⟩
  change P a+P (a+(m+d)+m)=2*P (a+(m+d))
  unfold inc at eq
  linarith only [eq]

theorem move_hit {a u v g : ℕ} (e : large a u v g) (q : starts u v) :
    AP a u v g ↔ Hit a (g*u) (g*v) := by
  have p := e.1
  have m := Nat.mul_pos e.2.1 q.1
  constructor
  · intro h
    refine ⟨p,by omega,m,?_⟩
    unfold AP at h
    unfold Moving.P
    push_cast
    unfold Stone.P at h
    rw [mul_add (g:ℤ)] at h
    exact h
  intro h
  have y := h.eq
  unfold AP Stone.P
  rw [mul_add (g:ℤ)]
  unfold Moving.P at y
  push_cast at y
  exact y

theorem here {a u v g : ℕ} (q : starts u v) (f : large a u v g) :
    Ray u v g := by
  have u₁ := q.1
  have g₁ := f.2.1
  have s : 10*(g*(2*u+v)) < 63*(g*u) := by
    linarith only [Nat.mul_lt_mul_of_pos_left q.2.2.2 g₁]
  have h : 100 ≤ u*g := by rw [mul_comm];have := f.2.2;omega
  exact ⟨by exact_mod_cast u₁,by exact_mod_cast q.2.1,by exact_mod_cast g₁,
    by exact_mod_cast q.2.2.2,by exact_mod_cast h⟩

theorem split_H2 : H2 ↔ small ∧ continued := by
  rw [all_hits]
  constructor
  · intro test
    constructor
    · intro u v h _ a g t y
      exact test _ _ _ ((move_hit t h).mp y)
    intro u v h _ t _ n a g w e
    exact test _ _ _ ((move_hit w h).mp (closes (by exact_mod_cast h.2.1) _ e))
  rintro ⟨first,next⟩ a m d h
  let g := Contact.common m d
  let u := Contact.U m d
  let v := Contact.V m d
  have gp : 0 < g := h.cp
  have mu : g*u=m := (decomp m d).1
  have dv : g*v=d := (decomp m d).2.1
  have s : starts u v := by
    refine ⟨h.up,?_,h.primitive.symm,?_⟩
    · by_contra! l
      rw [show v=0 by omega,mul_zero] at dv
      have := h.positive
      omega
    apply Nat.lt_of_mul_lt_mul_left (a:=g)
    rw [mul_left_comm g 10,mul_left_comm g 43,mu,dv]
    exact h.right
  have l : large a u v g := by
    refine ⟨h.ha,gp,?_⟩
    rw [mul_add,mul_left_comm g 2,mu,dv]
    have := Through1000001.spread h
    omega
  have p := (move_hit l s).mpr (by rwa [mu,dv])
  rcases le_or_gt u 5 with k|k
  · exact first u v s k a g l p
  obtain ⟨t,r⟩ := exists_limit (by exact_mod_cast s.1 : (0:ℝ)<u)
    (by exact_mod_cast s.2.1 : (0:ℝ)<v)
  obtain ⟨n,e⟩ := (exact_cf (by exact_mod_cast (show 0 < a from h.ha)) (here s l)
    (by exact_mod_cast (show 6 ≤ u by omega)) r).mp p
  exact next u v s (by omega) t r n a g l e

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (small ∧ continued) ∧ H3 :=
  Connected2048.root_iff.trans (and_congr_right fun _ ↦ and_congr split_H2 Iff.rfl)

end A366724.Fork
#check @A366724.Fork.mother
#print axioms A366724.Fork.split_H2
#print axioms A366724.Fork.mother
