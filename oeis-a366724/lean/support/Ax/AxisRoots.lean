import Axis
namespace A366724.PellPoint
open A366724.Fiber
variable {R : Type} [CommRing R] {X Z : R} {b c n : ℕ}

def A (x : R) := x^2-66816
def B (x : R) := (2*x-193)^2-66816
def base : ℕ := 16678596865
def delta (z : R) := 400896-296831*z
def support (n : ℕ) : Prop := ∃ z w : ZMod n, z^2=2 ∧ w^2=delta z

theorem bezout (x : R) :
    (base:R) = (237697+772*x)*(B x-4*A x) + 772^2*A x := by
  unfold base A B
  push_cast
  ring

theorem unit (h : B X^2=2*A X^2) (e : IsUnit (base:R)) : IsUnit (A X) := by
  let s := 237697+772*X
  let t := 772^2-4*s
  have g : (base:R) = s*B X+t*A X := by
    rw [bezout X]
    unfold s t
    ring
  have r : A X*((2*s^2+t^2)*A X+2*s*t*B X)=(base:R)^2 := by
    rw [g]
    linear_combination -s^2*h
  exact isUnit_of_mul_isUnit_left (r.symm ▸ e.pow 2)

theorem square (u : Z^2=(2:R)) (w : B X=Z*A X) :
    ((4-Z)*X-386)^2=delta Z := by
  unfold delta
  unfold A B at w
  linear_combination (4-Z)*w + 66816*u

theorem lift (h : B X^2=2*A X^2) (a : IsUnit (A X)) :
    ∃ z w : R, z^2=2 ∧ w^2=delta z ∧ B X=z*A X := by
  obtain ⟨t,ht⟩ := a.exists_right_inv
  let z := B X*t
  have w : B X=z*A X := by unfold z;rw [mul_assoc,mul_comm t,ht,mul_one]
  have u : z^2=(2:R) := by
    unfold z
    rw [mul_pow,h,mul_assoc,← mul_pow,ht,one_pow,mul_one]
  exact ⟨z,_,u,square u w,w⟩

theorem region (h : Candidate b c) (d : n ∣ axis b c) :
    B (first b:ZMod n)^2 = 2*A (first b:ZMod n)^2 := by
  have a : (((axis b c:ℕ):ℤ):ZMod n)=0 := by
    rw [Int.cast_natCast,ZMod.natCast_eq_zero_iff];exact d
  have q := congrArg (fun t : ℤ ↦ (t:ZMod n)) (scaled h)
  have p := congrArg (fun t : ℤ ↦ (t:ZMod n)) (move h)
  change ((second c:ℤ):ZMod n)=_ at p
  rw [Int.cast_sub,Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_ofNat,a,sub_zero] at p
  rw [Int.cast_mul,a,mul_zero] at q
  push_cast at q
  rw [p,sub_eq_zero] at q
  exact q

theorem primitive (h : Candidate b c) (d : n ∣ axis b c)
    (free : base.Coprime n) :
    ∃ z w : ZMod n, z^2=2 ∧ w^2=delta z ∧ B (first b:ZMod n)=z*A (first b:ZMod n) := by
  have t := region h d
  exact lift t (unit t ((ZMod.isUnit_iff_coprime base n).mpr free))

theorem splits (h : Candidate b c) (d : n ∣ axis b c)
    (free : base.Coprime n) : support n := by
  obtain ⟨z,w,p,q,_⟩ := primitive h d free
  exact ⟨z,w,p,q⟩
end A366724.PellPoint
#print axioms A366724.PellPoint.primitive
#print axioms A366724.PellPoint.splits
