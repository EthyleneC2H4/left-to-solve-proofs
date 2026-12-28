import AltoLink
import OrbitLaw
import MeasureDouble
namespace A366724.Bay.Alto
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

def V (P : W.Point) := 1000/coord P

theorem null : V 0=0 := by change (1000:ℚ)/0=0;rw [div_zero]

theorem sign (P : W.Point) : 0 ≤ V P ∧ V P ≤ 1 := by
  cases P with
  | zero => norm_num [V,coord]
  | some x y t =>
    change 0 ≤ (1000:ℚ)/x ∧ (1000:ℚ)/x ≤ 1
    have e := (on_iff _ _).mp t.1
    have xp := hx e
    refine ⟨by positivity,(div_le_one xp).mpr ?_⟩
    obtain ⟨p,rfl,_⟩ := model e
    have l : (0:ℚ) < p.v := by exact_mod_cast p.vp
    apply (le_div_iff₀ l).mpr
    exact_mod_cast (show 1000*p.v ≤ p.num by have := p.height;have := p.vp;omega)

theorem reflect (P : W.Point) : V (-P)=V P := by rw [V,V,coord_neg]

theorem normalize (P : W.Point) :
    ∃ v : ℚ, (Orbit.form P).byVal v=⟨1000,V P⟩ := by
  cases P with
  | zero =>
    refine ⟨1000,?_⟩
    simp [Orbit.Pair.byVal,Orbit.form,V,coord]
  | some x y t =>
    refine ⟨1000/x,?_⟩
    have xp := hx ((on_iff _ _).mp t.1)
    simp [Orbit.Pair.byVal,Orbit.form,V,coord,div_mul_cancel₀ _ xp.ne']

def mid (x y : ℚ) := 2000000000000*(x+y)-1238496000000*x*y*(x+y)+
  20000000000*x*y-4061267712000*x^2*y^2

theorem law (P Q : W.Point) :
    V (P+Q)*V (P-Q)*same (1:ℚ) (V P) (V Q)=10^12*(V P-V Q)^2 ∧
    (V (P+Q)+V (P-Q))*same (1:ℚ) (V P) (V Q)=mid (V P) (V Q) := by
  obtain ⟨a,p⟩ := normalize P
  obtain ⟨b,q⟩ := normalize Q
  obtain ⟨c,r⟩ := normalize (P+Q)
  obtain ⟨d,l⟩ := normalize (P-Q)
  have h := (Orbit.rational P Q).scale a b c d
  rw [p,q,r,l] at h
  obtain ⟨u,_,v⟩ := h
  simp only [Orbit.bot,Orbit.top,Orbit.mid] at u v
  unfold same mid
  constructor
  · linear_combination -u
  linear_combination v/1000

end
end A366724.Bay.Alto
#print axioms A366724.Bay.Alto.sign
#print axioms A366724.Bay.Alto.law

