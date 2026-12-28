import StoneStrip
namespace A366724.Stone
open Wedge

abbrev f (x : ℤ) := poly 192 0 x
abbrev d (x : ℤ) := Wedge.slope 192 x

def weight (x : ℤ) := (3*x+1682)^2-(4698*192^2+2121843)

theorem key (x w : ℤ) :
    2464477453724*w^2 =
      -weight x*locus 192 (x-w)+(2*weight x+54*w^2)*locus 192 x-weight x*locus 192 (x+w) := by
  unfold weight locus
  ring

variable {x y z g : ℤ}

theorem close (e : f x+f z=2*f y)
    (a : g ∣ d x) (b : g ∣ d y) (c : g ∣ d z) : g ∣ 2*(f y-f x) := by
  have m (s : ℤ) (h : g ∣ d s) : g^2 ∣ locus 192 (f s) := by
    have j := (pow_dvd_pow_of_dvd h 2).trans (divisor (s:=192) (b:=0) (x:=s) rfl)
    rwa [sub_zero] at j
  apply halve
  rw [key,show f y-(f y-f x)=f x by ring,show f y+(f y-f x)=f z by linarith only [e]]
  exact dvd_sub (dvd_add (dvd_mul_of_dvd_right (m x a) _) (dvd_mul_of_dvd_right (m y b) _))
    (dvd_mul_of_dvd_right (m z c) _)

theorem critPair (e : f x+f z=2*f y)
    (a : g ∣ d x) (b : g ∣ d y) (c : g ∣ d z) (odd : IsCoprime g (2:ℤ)) :
    g ∣ f y-f x ∧ g ∣ f z-f y := by
  have q := odd.dvd_of_dvd_mul_left (close e a b c)
  exact ⟨q,by rw [show f z-f y=f y-f x by linarith only [e]];exact q⟩

theorem inverse (x : ℤ) :
    let r := f x-x*d x
    29*r^2+356165*r-186015744=(24389*x-968832)*d x+172372224*x := by
  unfold f poly d Wedge.slope
  dsimp only
  ring

theorem split_formula (x y : ℤ) :
    d y-d x=(y-x)*(x^2+x*y+y^2-29) ∧
    f y-y*d y-(f x-x*d x)=(y-x)*(576-29*(x+y)) := by
  unfold f poly d Wedge.slope
  constructor <;> ring

theorem repeated_formula (x : ℤ) :
    897772=(3*x^2-29)^2*(3*x^2-116)+27*d x*(384-d x) := by
  unfold d Wedge.slope
  ring

end A366724.Stone
#print axioms A366724.Stone.critPair
#print axioms A366724.Stone.inverse
#print axioms A366724.Stone.repeated_formula

