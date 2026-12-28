import OrbitStart
import BayDual
import MeasureProject

namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

theorem bridge (x m : ℤ) (h : plane x m=0) :
    (quad x m-1295832*den x m^2)^2*D1 x m=
    ((N1 x m+11907*D1 x m)*den x m+(num x m-2*den x m)*D1 x m)*
    den x m*((num x m-2*den x m)-11904*den x m)^2 := by
  unfold quad den num N1 D1
  unfold plane at h
  linear_combination 1152*(-466911713826041436*m^2-35010710998165876*m*x+
    2020020935594456556*m+1285102513638753*x^2+64083115562642578*x-2434126857859819152)*h

theorem swap {q d u n l : ℚ} (a : d ≠ 0) (b : l ≠ 0) (c : u-11904*d ≠ 0)
    (e : (q-1295832*d^2)^2*l=((n+11907*l)*d+u*l)*d*(u-11904*d)^2) :
    Chord.step (u/d) (q/d^2) 11904 1295832=n/l-2 := by
  rw [Chord.step,show u/d-11904=(u-11904*d)/d by field_simp]
  generalize u-11904*d=w at c e ⊢
  field_simp
  linear_combination e

variable {x m : ℤ}

noncomputable def point (h : plane x m=0) (s : 6 ≤ m) :=
  pt (image h (project h s).1.ne')

theorem fixed (h : plane x m=0) (s : 6 ≤ m) :
    coord (point h s + A)=(N1 x m:ℚ)/D1 x m-2 := by
  have u := (MW.between h s).1
  have a : (den x m:ℚ) ≠ 0 := by exact_mod_cast (project h s).1.ne'
  have b : (D1 x m:ℚ) ≠ 0 := by
    exact_mod_cast (show D1 x m ≠ 0 by unfold D1;omega)
  have c : (num x m:ℚ)-2*den x m-11904*den x m ≠ 0 := by
    have k : num x m-2*den x m-11904*den x m ≠ 0 := by unfold num den;omega
    exact_mod_cast k
  have d : (num x m:ℚ)/den x m-2 ≠ 11904 := by
    intro k
    apply c
    field_simp at k
    linarith only [k]
  rw [point,A,addition _ _ d,show (num x m:ℚ)/den x m-2=
    (num x m-2*(den x m:ℚ))/den x m by field_simp]
  apply swap a b c
  exact_mod_cast bridge x m h

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.fixed
