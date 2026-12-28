import WedgeFive

namespace A366724.Wedge

def poly {R : Type} [CommRing R] (s b x : R) := x^4-58*x^2+4*s*x+b

def slope {R : Type} [CommRing R] (s x : R) := x^3-29*x+s

def locus {R : Type} [CommRing R] (s t : R) :=
  t^3+1682*t^2+(707281-522*s^2)*t+27*s^4-48778*s^2

def remainder {R : Type} [CommRing R] (s z : R) :=
  27*s^2+10*s*z^3-522*s*z+z^6-116*z^4+4205*z^2-48778

theorem multiplicity {R : Type} [CommRing R] (s b x : R) :
    locus s (poly s b x-b) = (slope s x)^2 * remainder s x := by
  unfold locus poly slope remainder
  ring

theorem divisor {s b x T : ℤ} (h : poly s b x=T) :
    slope s x^2 ∣ locus s (T-b) :=
  ⟨remainder s x, by rw [← h,multiplicity]⟩

theorem center {R : Type} [CommRing R] (s t : R) :
    27*locus s t =
      (3*t+1682)^3-(4698*s^2+2121843)*(3*t+1682)
       +729*s^4+6585030*s^2-1189646642 := by
  unfold locus
  ring

theorem discriminant {R : Type} [CommRing R] (s : R) :
    let a : R := 1682
    let b := 707281-522*s^2
    let c := 27*s^4-48778*s^2
    a^2*b^2 -4*b^3-4*a^3*c-27*c^2+18*a*b*c =
      -s^2*(27*s^2-97556)^3 := by
  dsimp only
  ring

theorem disjoint {s : ℤ} (h : 192 ≤ s) :
    -s^2*(27*s^2-97556)^3 ≠ 0 :=
  mul_ne_zero (neg_ne_zero.mpr (by positivity)) (pow_ne_zero _ (by nlinarith))

theorem large {s x : ℤ} (h : 192 ≤ s) (p : 8 ≤ x) : x^3 ≤ 2*slope s x := by
  unfold slope
  nlinarith [mul_nonneg (show 0 ≤ x by omega) (show 0 ≤ x^2-58 by nlinarith)]

theorem tangent_pair {a b u v t w d e : ℤ}
    (i : d ∣ a+t*b) (j : d ∣ u+t*v) (k : e ∣ a+w*b) (l : e ∣ u+w*v) :
    d*e ∣ (w-t)*(a*v-b*u) := by
  rw [show (w-t)*(a*v-b*u)=(a+t*b)*(u+w*v)-(u+t*v)*(a+w*b) by ring]
  exact dvd_sub (mul_dvd_mul i l) (mul_dvd_mul j k)

theorem critical3 {s t u x y z c d e P Q R k : ℤ}
    (X : poly s c x=P) (Y : poly t d y=Q) (Z : poly u e z=R)
    (span : ∃ a b f : ℤ, k=a*locus s (P-c)+b*locus t (Q-d)+f*locus u (R-e)) :
    let g := Int.gcd (Int.gcd (slope s x) (slope t y)) (slope u z)
    (g:ℤ)^2 ∣ k := by
  intro g
  obtain ⟨a,b,f,h⟩ := span
  rw [h]
  have p : (g:ℤ) ∣ (Int.gcd (slope s x) (slope t y):ℤ) := Int.gcd_dvd_left _ _
  have q : (g:ℤ) ∣ slope u z := Int.gcd_dvd_right _ _
  exact dvd_add (dvd_add
    (dvd_mul_of_dvd_right ((pow_dvd_pow_of_dvd (p.trans (Int.gcd_dvd_left _ _)) 2).trans (divisor X)) _)
    (dvd_mul_of_dvd_right ((pow_dvd_pow_of_dvd (p.trans (Int.gcd_dvd_right _ _)) 2).trans (divisor Y)) _))
    (dvd_mul_of_dvd_right ((pow_dvd_pow_of_dvd q 2).trans (divisor Z)) _)

end A366724.Wedge
#print axioms A366724.Wedge.multiplicity
#print axioms A366724.Wedge.discriminant
#print axioms A366724.Wedge.center
#print axioms A366724.Wedge.critical3
#print axioms A366724.Wedge.tangent_pair
