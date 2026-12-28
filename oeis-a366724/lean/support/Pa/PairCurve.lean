import PairJ

namespace A366724.Pair
open Contact Secant
variable {a m d u v g y : ℕ}

/-- The arithmetic of the secant after dividing the two jumps by their gcd. -/
def jplus (u v a g : ℕ) :=
  let h := g*(u+v)
  let l := g*(2*u+v)
  h^2+h*l+l^2+(4*a+2)*(h+l)+6*a^2+6*a

def pos (_u v a g y : ℕ) := v*(4*a^3+6*a^2+82)+g*v^2*y
def neg (u v a g y : ℕ) :=
  let h := g*(u+v)
  let l := g*(2*u+v)
  v*(26*a+h*l*(4*a+2+h+l))+2*g*u^2*y

structure Node (u v a g y : ℕ) : Prop where
  line : jplus u v a g = y+13
  step : pos u v a g y = neg u v a g y

theorem jump_coords (m d : ℕ) :
    common m d*(U m d+V m d)=m+d ∧ common m d*(2*U m d+V m d)=m+d+m := by
  rw [mul_add,mul_add,mul_left_comm (common m d) 2,(decomp m d).1,(decomp m d).2.1]
  omega

theorem view (e : Hit a m d) :
    Node (U m d) (V m d) a (common m d) (jval a m d).natAbs := by
  have b := Solution.big e
  have w : (0:ℤ) < jval a m d := by
    linarith only [b,sq_nonneg ((a:ℤ)+(m+d:ℤ))]
  obtain ⟨k,l⟩ := jump_coords m d
  constructor
  · apply Int.ofNat_inj.mp
    simp only [jplus,k,l,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      Int.natCast_natAbs,abs_of_pos w]
    unfold jval J Moving.A Moving.B
    ring
  apply Int.ofNat_inj.mp
  simp only [pos,neg,k,l,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
    Int.natCast_natAbs,abs_of_pos w]
  have f := Solution.reduced e
  have u1 : (common m d:ℤ)*U m d=m := by exact_mod_cast (decomp m d).1
  have v1 : (common m d:ℤ)*V m d=d := by exact_mod_cast (decomp m d).2.1
  unfold kval K Moving.A Moving.C at f
  linear_combination f + (V m d:ℤ)*jval a m d*v1 - 2*(U m d:ℤ)*jval a m d*u1

end A366724.Pair
#print axioms A366724.Pair.view
