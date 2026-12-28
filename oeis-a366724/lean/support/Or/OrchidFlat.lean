import OrchidJet

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

open Filter
open scoped Topology

structure Orbit (f g l r : Poly) (x y u v : ℂ → ℂ) : Prop where
  law : Rule f g l r
  mx : AnalyticAt ℂ x 0
  my : AnalyticAt ℂ y 0
  mu : AnalyticAt ℂ u 0
  mv : AnalyticAt ℂ v 0
  iu : u 0=0
  iv : v 0=0
  localEq : ∀ᶠ z in 𝓝 0, At f g l r x y u v z

variable {p f g l r : Poly} {x y u v : ℂ → ℂ}

theorem jet_values (s : Orbit f g l r x y u v) (h : Invariant p f g l r)
    (zero : line p x y 0=0) (n : ℕ) :
    (∀ A B, p ∣ evenRel p f A B → iteratedDeriv n (evenLine A B x y u v) 0=0) ∧
    (∀ C D, p ∣ oddRel p C D → iteratedDeriv n (oddLine C D x y u v) 0=0) := by
  induction n with
  | zero =>
    constructor
    · intro A B e
      have b : line f x y 0=0 := by rw [s.localEq.self_of_nhds.e,s.iu];norm_num
      have w := h.base e (aevalAeval (x 0) (y 0)).toRingHom zero b
      change line A x y 0=0 at w
      simp only [iteratedDeriv_zero,evenLine,Pi.add_apply,Pi.mul_apply,s.iu,mul_zero,
        zero_mul,add_zero,w]
    intro C D _
    simp [oddLine,s.iu,s.iv]
  | succ n ih =>
    constructor
    · intro A B e
      have a : deriv (evenLine A B x y u v) =ᶠ[𝓝 0]
          oddLine (toLeft g r A B) (toRight f l A B) x y u v :=
        s.localEq.mono fun _ t ↦ t.turn A B
      rw [iteratedDeriv_succ',a.iteratedDeriv_eq n]
      exact ih.2 _ _ (h.turn e)
    intro C D e
    have a : deriv (oddLine C D x y u v) =ᶠ[𝓝 0]
        evenLine (toBase f g l r C D) (toPair C D) x y u v :=
      s.localEq.mono fun _ t ↦ t.back C D
    rw [iteratedDeriv_succ',a.iteratedDeriv_eq n]
    exact ih.1 _ _ (h.back e)

theorem vanish (s : Orbit f g l r x y u v) (h : Invariant p f g l r)
    (zero : line p x y 0=0) : ∀ᶠ z in 𝓝 0, line p x y z=0 := by
  apply analyticOrderAt_eq_top.mp
  apply ENat.eq_top_iff_forall_ge.mpr
  intro n
  apply (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (regular p s.mx s.my)).mpr
  intro i _
  have w := (jet_values s h zero i).1 p 0
    (by simp only [evenRel,mul_zero,sub_zero];exact dvd_mul_left p _)
  simpa only [evenLine,line_zero,zero_mul,add_zero] using w

end
end A366724.Orchid
#print axioms A366724.Orchid.jet_values
#print axioms A366724.Orchid.vanish
