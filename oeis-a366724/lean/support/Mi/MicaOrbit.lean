import BriarCyclic

namespace A366724.Briar.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

structure Pair (R : Type) where
  a : R
  b : R
deriving DecidableEq

variable {R S : Type} [CommRing R] [CommRing S]

def Pair.byVal (u : Pair R) (r : R) : Pair R := ⟨r*u.a,r*u.b⟩
def Pair.map (u : Pair R) (f : R →+* S) : Pair S := ⟨f u.a,f u.b⟩

def bot (x y : Pair R) := (x.a*y.b-y.a*x.b)^2
def top (x y : Pair R) :=
  (x.a*y.a+126217560*x.b*y.b)^2+4*1043829712404*x.b*y.b*(x.a*y.b+y.a*x.b-x.b*y.b)
def mid (x y : Pair R) :=
  2*((x.a*y.b+y.a*x.b)*(x.a*y.a-126217560*x.b*y.b)-2*x.a*y.a*x.b*y.b-
     2*1043829712404*x.b^2*y.b^2)

def Law (x y z t : Pair R) :=
  bot x y*(z.a*t.a)=top x y*(z.b*t.b) ∧
  bot x y*(z.a*t.b+z.b*t.a)=mid x y*(z.b*t.b) ∧
  top x y*(z.a*t.b+z.b*t.a)=mid x y*(z.a*t.a)

variable {x y z t : Pair R}
theorem Law.reverse (h : Law x y z t) : Law x y t z := by
  unfold Law at *
  simpa only [mul_comm t.a z.a,mul_comm t.b z.b,mul_comm t.a z.b,mul_comm t.b z.a,
    add_comm (z.b*t.a)] using h

theorem Law.scale (h : Law x y z t) (u v w r : R) :
    Law (x.byVal u) (y.byVal v) (z.byVal w) (t.byVal r) := by
  have b : bot (x.byVal u) (y.byVal v)=u^2*v^2*bot x y := by
    unfold bot Pair.byVal;dsimp only;ring
  have f : top (x.byVal u) (y.byVal v)=u^2*v^2*top x y := by
    unfold top Pair.byVal;dsimp only;ring
  have g : mid (x.byVal u) (y.byVal v)=u^2*v^2*mid x y := by
    unfold mid Pair.byVal;dsimp only;ring
  rw [Law,b,f,g]
  simp only [Pair.byVal]
  refine ⟨?_,?_,?_⟩
  · linear_combination u^2*v^2*w*r*h.1
  · linear_combination u^2*v^2*w*r*h.2.1
  linear_combination u^2*v^2*w*r*h.2.2

theorem Law.reduce (h : Law x y z t) (f : R →+* S) :
    Law (x.map f) (y.map f) (z.map f) (t.map f) := by
  obtain ⟨a,b,c⟩ := h
  unfold bot top at a
  unfold bot mid at b
  unfold mid top at c
  have u := congrArg f a
  have v := congrArg f b
  have w := congrArg f c
  simp only [map_mul,map_add,map_sub,map_pow,map_ofNat] at u v w
  exact ⟨u,v,w⟩

noncomputable section
def raw : W.Point → Pair ℤ
  | .zero => ⟨1,0⟩
  | .some u _ _ => ⟨u.num,u.den⟩

def form : W.Point → Pair ℚ
  | .zero => ⟨1,0⟩
  | .some u _ _ => ⟨u,1⟩

theorem primitive (P : W.Point) : IsCoprime (raw P).a (raw P).b := by
  cases P with
  | zero => exact isCoprime_one_left
  | some u _ _ => exact prim u

theorem casts (P : W.Point) :
    ∃ l : ℚ, (raw P).map (Int.castRingHom ℚ)=(form P).byVal l := by
  cases P with
  | zero => exact ⟨1,by simp [raw,form,Pair.map,Pair.byVal]⟩
  | some u _ _ =>
    refine ⟨u.den,?_⟩
    simp [raw,form,Pair.map,Pair.byVal]

end
end A366724.Briar.Orbit
#print axioms A366724.Briar.Orbit.Law.scale
