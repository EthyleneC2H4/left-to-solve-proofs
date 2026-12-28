import LiltSymmetry

namespace A366724.Stem
open Lilt
noncomputable section

variable {R : Type} [CommRing R]

def bot (a b c x : R) := base a b c x x

def botD (a b c x : R) := -4*b*x-24*c*x^2+4*(b^2-4*a*c)*x^3

def top (a b c x : R) := 4*rhs a b c x

def step (a b c x : R) :=
  Lilt.slope a b c x * bot a b c x - rhs a b c x * botD a b c x

def high (a b c p q : R) := 4*p*(q^3+a*p*q^2+b*p^2*q+c*p^3)
def low (a b c p q : R) := (q^2-b*p^2)^2-4*c*p^2*(2*p*q+a*p^2)

theorem bot_expand (a b c x : R) :
    bot a b c x=1-2*b*x^2-8*c*x^3+(b^2-4*a*c)*x^4 := by
  unfold bot base
  ring

theorem high_id (a b c v q : R) :
    high a b c (v*q) q=top a b c v*q^4 := by
  unfold high top rhs curve
  ring

theorem low_id (a b c v q : R) :
    low a b c (v*q) q=bot a b c v*q^4 := by
  unfold low bot base
  ring

set_option maxHeartbeats 2000000 in
theorem doubling_law (a b c x : R) :
    high a b c (top a b c x) (bot a b c x)=16*rhs a b c x*step a b c x^2 := by
  unfold high top step Lilt.slope rhs curve botD
  rw [bot_expand]
  ring

theorem keep {a b c x y : R} [IsDomain R]
    (e : y*bot a b c x=top a b c x) (four : (4:R) ≠ 0) :
    rhs a b c y*bot a b c x^4=4*rhs a b c x*step a b c x^2 := by
  have k := high_id a b c y (bot a b c x)
  rw [e,doubling_law] at k
  unfold top at k
  apply mul_left_cancel₀ four
  linear_combination -k

end
end A366724.Stem
#print axioms A366724.Stem.bot_expand
#print axioms A366724.Stem.high_id
#print axioms A366724.Stem.low_id
#print axioms A366724.Stem.doubling_law
#print axioms A366724.Stem.keep
