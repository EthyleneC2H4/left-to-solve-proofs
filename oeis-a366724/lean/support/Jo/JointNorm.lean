import JointParts

namespace A366724.Joint
variable {R : Type} [CommRing R]

def resultant (a b c u v : R) :=
  a^3*v^2-a^2*b*u*v+a^2*c*u^2+3*a*b*c*v-2*a*c^2*u-b^3*v+b^2*c*u+c^3

theorem common_root {a b c u v t : R}
    (h : t^3+u*t+v=0) (q : a*t^2+b*t+c=0) :
    resultant a b c u v=0 := by
  unfold resultant
  linear_combination (a^2*t^2*u-a^2*t*v+a^2*u^2+a*b*v-a*c*t^2-2*a*c*u+
    b^2*t^2+b^2*u-b*c*t+c^2)*q-
    (-a^3*v+a^2*b*u-2*a*b*c+b^3+t*(a^3*u-a^2*c+a*b^2))*h

def relation (m g : R) :=
  resultant (5*m^2-29) (576+g) (m^4-58*m^2-2247-12*m*g) (m^2-29) (192-g)

theorem elimination {t m g : ℤ} (h : pair t m) (e : g=chord t m) :
    relation m g=0 := by
  subst g
  apply common_root (t:=t)
  · unfold chord slope;ring
  have y := center h
  unfold quartic chord slope at y
  unfold chord slope
  linear_combination y

theorem reduce (p : ℕ) {t m g : ℤ} (h : pair t m) (e : g=chord t m) :
    relation (m:ZMod p) g=0 := by
  have q := congrArg (Int.castRingHom (ZMod p)) (elimination h e)
  unfold relation resultant at q
  simp only [map_mul,map_add,map_sub,map_pow,map_ofNat,map_zero,Int.coe_castRingHom] at q
  exact q

theorem m_zero (g : R) :
    relation 0 g=g^4+1536*g^3+484448*g^2-13081396992 := by
  unfold relation resultant;ring

theorem g_zero (m : R) :
    relation m 0=16*m^12-1856*m^10+56032*m^8+2989376*m^6-
      137287024*m^4-2858243200*m^2-13081396992 := by
  unfold relation resultant;ring

end A366724.Joint
#print axioms A366724.Joint.elimination
#print axioms A366724.Joint.reduce
