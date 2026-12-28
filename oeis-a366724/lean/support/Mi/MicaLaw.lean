import MicaLink
import MicaOrbitLaw
namespace A366724.Briar.Mica
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem xpos {x y : ℚ} (p : y^2=cubic x) : 0 < x := by
  obtain ⟨P,rfl,_,_⟩ := model p
  exact div_pos (by exact_mod_cast P.npos) (by exact_mod_cast P.vp)

def V (P : W.Point) := 10000/coord P

theorem null : V 0=0 := by change (10000:ℚ)/0=0;rw [div_zero]

theorem sign (P : W.Point) : 0 ≤ V P ∧ V P ≤ 1 := by
  cases P with
  | zero => norm_num [V,coord]
  | some x y t =>
    change 0 ≤ (10000:ℚ)/x ∧ (10000:ℚ)/x ≤ 1
    have e := (on_iff _ _).mp t.1
    have xp := xpos e
    refine ⟨by positivity,(div_le_one xp).mpr ?_⟩
    obtain ⟨p,rfl,_,_⟩ := model e
    have l : (0:ℚ) < p.v := by exact_mod_cast p.vp
    apply (le_div_iff₀ l).mpr
    exact_mod_cast (show 10000*p.v ≤ p.num by have := p.height;have := p.vp;omega)

theorem reflect (P : W.Point) : V (-P)=V P := by rw [V,V,coord_neg]

theorem normalize (P : W.Point) :
    ∃ v : ℚ, (Orbit.form P).byVal v=⟨10000,V P⟩ := by
  cases P with
  | zero =>
    refine ⟨10000,?_⟩
    simp [Orbit.Pair.byVal,Orbit.form,V,coord]
  | some x y t =>
    refine ⟨10000/x,?_⟩
    have xp := xpos ((on_iff _ _).mp t.1)
    simp [Orbit.Pair.byVal,Orbit.form,V,coord,div_mul_cancel₀ _ xp.ne']

def mid (x y : ℚ) := 20000000000000000*(x+y)-25243512000000000*x*y*(x+y)-
  4000000000000*x*y-41753188496160000*x^2*y^2

theorem law (P Q : W.Point) :
    V (P+Q)*V (P-Q)*same (1:ℚ) (V P) (V Q)=10000^4*(V P-V Q)^2 ∧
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
  linear_combination v/10000

end
end A366724.Briar.Mica
#print axioms A366724.Briar.Mica.sign
#print axioms A366724.Briar.Mica.law
