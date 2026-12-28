import StoneExact
namespace A366724.Stone

variable {a b c u v w i j l : ℤ}

theorem primitive {a b c : ℤ} :
    ∃ x y z : ℤ,(common a b c:ℤ)=x*a+y*b+z*c := by
  let p := (a.gcd b:ℤ)
  refine ⟨p.gcdA c*a.gcdA b,p.gcdA c*a.gcdB b,p.gcdB c,?_⟩
  unfold common
  rw [Int.gcd_eq_gcd_ab,show (a.gcd b:ℤ)=a*a.gcdA b+b*a.gcdB b from Int.gcd_eq_gcd_ab _ _]
  unfold p
  rw [Int.gcd_eq_gcd_ab a b]
  ring

def tangent (a b c u v w : ℤ) := der a*u+der c*w=2*der b*v

theorem minor (h : P a+P c=2*P b) (t : tangent a b c u v w) (s : tangent a b c i j l) :
    der c ∣ common (der a) (b-a) (c-b)*(u*j-v*i) := by
  obtain ⟨x,y,z,p⟩ := primitive (a:=der a) (b:=der b) (c:=der c)
  rw [← exact_gcd h,p]
  have g : der c ∣ 2*((x*der a+y*der b+z*der c)*(u*j-v*i)) := by
    unfold tangent at s t
    refine ⟨2*x*(v*l-j*w)+y*(u*l-i*w)+2*z*(u*j-v*i),?_⟩
    linear_combination (2*x*j+y*i)*t-(2*x*v+y*u)*s
  exact (parity c).dvd_of_dvd_mul_left g

theorem size (c : ℤ) (p : 1 ≤ c) : c^3 ≤ der c := by
  by_cases w : c ≤ 3
  · have q : c=1 ∨ c=2 ∨ c=3 := by omega
    rcases q with rfl|rfl|rfl <;> decide
  unfold der
  nlinarith [mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ c^2-13 by nlinarith)]

theorem leap (p : 1 ≤ c) (r : a < b) (_y : b < c) (h : P a+P c=2*P b)
    (t : tangent a b c u v w) (s : tangent a b c i j l)
    (n : u*j-v*i ≠ 0) :
    c^3 ≤ (Int.gcd (b-a) (c-b):ℤ)*|u*j-v*i| := by
  let g := common (der a) (b-a) (c-b)
  have e : (g:ℤ) ∣ (Int.gcd (b-a) (c-b):ℤ) := by
    have k := (factor (g:=(g:ℤ)) (a:=der a) (b:=b-a) (c:=c-b)).mp (dvd_refl _)
    exact Int.dvd_coe_gcd k.2.1 k.2.2
  have f := (minor h t s).trans (mul_dvd_mul e (dvd_refl _))
  have gp : (0:ℤ) < Int.gcd (b-a) (c-b) := by
    have x : 0 < Int.gcd (b-a) (c-b) := by
      rw [Int.gcd_eq_natAbs]
      exact Nat.gcd_pos_of_pos_left _ (Int.natAbs_pos.mpr (by omega))
    exact_mod_cast x
  apply (size c p).trans
  apply Int.le_of_dvd (mul_pos gp (abs_pos.mpr n))
  rcases le_total 0 (u*j-v*i) with m|m
  · rwa [abs_of_nonneg m]
  rwa [abs_of_nonpos m,mul_neg,dvd_neg]

end A366724.Stone
#print axioms A366724.Stone.minor
#print axioms A366724.Stone.leap
