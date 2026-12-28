import Contact17Point

namespace A366724.Jet
open Series
variable {i : Fin 4} {y z x s : ℝ}

noncomputable def defect (i : Fin 4) (y z x s : ℝ) :=
  y^2*(x-y*F i z) - (29/2)*y*L i z+fee s*H i z

noncomputable def rest (i : Fin 4) (y z x s : ℝ) :=
  raw i y z x s + 58*(x-y*F i z)*(x+y*F i z) - 4*fee s*(x-y*F i z) -
  (x-y*F i z)^2*(x^2+2*x*(y*F i z)+3*(y*F i z)^2)

theorem transformed (i : Fin 4) (y z x s : ℝ) :
    4*y*F i z^3*defect i y z x s =
      rest i y z x s - y*(y^3*(F i z^4-(1+abscissa i*z))) -
      58*y*F i z^2*(y*(F i z*L i z-1)) + 4*y*fee s*F i z*(F i z^2*H i z-1) := by
  unfold defect rest raw
  ring

namespace Point
variable (p : Point i y z x s)
include p

theorem y1 : 1 ≤ y := by linarith only [p.fine.large]

theorem err_le : |x-y*F i z| ≤ 10^7 := by
  linarith only [p.rough,mul_le_mul_of_nonneg_right p.y1 (abs_nonneg (x-y*F i z))]

theorem central : 0 ≤ y*F i z ∧ y*F i z ≤ 2*y := by
  obtain ⟨l,r⟩ := (shape p.fine i).main
  have yp := p.fine.yp
  exact ⟨mul_nonneg yp.le (by linarith only [l]),
    by linarith only [mul_le_mul_of_nonneg_left r yp.le]⟩

theorem cost : |rest i y z x s| ≤ 10^17 := by
  set f := y*F i z
  have yp := p.fine.yp
  have xp := p.xp
  obtain ⟨fp,fr⟩ : 0 ≤ f ∧ f ≤ 2*y := p.central
  have s1 : |(x-f)*(x+f)| ≤ 6*10^7 := by
    rw [abs_mul,abs_of_nonneg (add_nonneg xp fp)]
    linarith only [mul_le_mul_of_nonneg_left
      (show x+f ≤ 6*y by linarith only [fr,p.cap]) (abs_nonneg (x-f)),p.rough]
  have s2 : |fee s*(x-f)| ≤ 1000*10^7 := by
    rw [abs_mul]
    exact mul_le_mul p.price p.err_le (abs_nonneg _) (by norm_num)
  have s3 : |(x-f)^2*(x^2+2*x*f+3*f^2)| ≤ 44*(10^7)^2 := by
    have l : x^2+2*x*f+3*f^2 ≤ 44*y^2 := by
      linarith only [pow_le_pow_left₀ xp p.cap 2,pow_le_pow_left₀ fp fr 2,
        mul_le_mul p.cap fr fp (by positivity)]
    rw [abs_mul,abs_pow,abs_of_nonneg (by positivity : 0 ≤ x^2+2*x*f+3*f^2)]
    have r : (y*|x-f|)^2 ≤ (10^7:ℝ)^2 :=
      pow_le_pow_left₀ (by positivity) p.rough 2
    linarith only [r,mul_le_mul_of_nonneg_left l (sq_nonneg |x-f|)]
  have l := abs_le.mp p.err
  rw [abs_le] at s1 s2 s3
  unfold rest
  rw [abs_le]
  constructor <;> linarith only [l,s1,s2,s3]

end Point
end A366724.Jet
#print axioms A366724.Jet.transformed
#print axioms A366724.Jet.Point.cost
