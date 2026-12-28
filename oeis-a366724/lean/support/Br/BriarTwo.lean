import BriarGeometry
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.Abel

/- BriarCurve -/
section
namespace A366724.Briar.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def W : Affine ℚ := ⟨0,-1,0,-126217560,-1043829712404⟩

variable {x y z t : ℚ}
theorem on_iff (x y : ℚ) : W.Equation x y ↔ y^2=cubic x := by
  rw [equation_iff]
  norm_num [W,cubic,sub_eq_add_neg]

theorem different (h : y^2=cubic x) : y ≠ -y :=
  fun e ↦ nz h (by linarith only [e])

theorem smooth (h : y^2=cubic x) : W.Nonsingular x y := by
  rw [nonsingular_iff,on_iff]
  exact ⟨h,Or.inr (by simpa [W] using different h)⟩

def pt (h : y^2=cubic x) : W.Point := .some x y (smooth h)

def coord : W.Point → ℚ
  | .zero => 0
  | .some u _ _ => u

theorem hx (f : y^2=cubic x) : x ≠ 0 := by
  intro e
  subst x
  obtain ⟨P,_,u,v⟩ := model f
  simp at u v
  have h := P.mod4 (by rw [u];decide)
  omega

theorem neg (x y : ℚ) : W.negY x y= -y := by simp [negY,W]

theorem negate (p : y^2=cubic x) : -pt p=pt (show (-y)^2=cubic x by rwa [neg_sq]) := by
  rw [pt,Point.neg_some,pt,Point.some.injEq]
  exact ⟨rfl,neg x y⟩

theorem coord_neg (R : W.Point) : coord (-R)=coord R := by
  cases R with
  | zero => rfl
  | some _ _ h => rw [Point.neg_some]; rfl

theorem same {A B : W.Point} (h : coord A=coord B) : A=B ∨ A= -B := by
  cases A with
  | zero =>
    cases B with
    | zero => exact .inl rfl
    | some x y f => exact (hx ((on_iff x y).mp f.1) h.symm).elim
  | some x y f =>
    cases B with
    | zero => exact (hx ((on_iff x y).mp f.1) h).elim
    | some z t g => exact Point.X_eq_iff.mp h

theorem add_x (x z l : ℚ) : W.addX x z l=l^2-x-z+1 := by
  simp [addX,W]
  ring

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z+1

theorem addition (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    coord (pt p+pt q)=step x y z t := by
  rw [pt,pt,Point.add_of_X_ne e,coord,add_x,slope_of_X_ne e]
  rfl

theorem twice (p : y^2=cubic x) : dup (coord (pt p+pt p)) x := by
  have h : y ≠ W.negY x y := by rw [neg];exact different p
  rw [pt,Point.add_self_of_Y_ne h,coord,add_x,slope_of_Y_ne rfl h,neg,dup,← p]
  have u := Briar.nz p
  simp only [W,Briar.slope,zero_mul,sub_zero]
  rw [show y- -y=2*y by ring]
  field_simp
  ring

theorem no_two {A : W.Point} (e : A+A=0) : A=0 := by
  cases A with
  | zero => rfl
  | some x y h =>
    have n : y ≠ W.negY x y := by rw [neg];exact different ((on_iff x y).mp h.1)
    rw [Point.add_self_of_Y_ne n] at e
    exact (Point.some_ne_zero _ e).elim

theorem double {A : W.Point} (q : t^2=cubic z) (e : dup (coord A) z) :
    ∃ B : W.Point, coord B=z ∧ A=B+B := by
  have d := twice q
  rw [dup,← q] at d e
  have nz := Briar.nz q
  have f : coord A=coord (pt q+pt q) :=
    by linarith only [mul_left_cancel₀ (by positivity : 4*t^2 ≠ 0) (e.trans d.symm)]
  rcases same f with v|v
  · exact ⟨pt q,rfl,v⟩
  exact ⟨-pt q,coord_neg _,by rw [v,neg_add]⟩

theorem half_odd (f : Exhausted) (p : y^2=cubic x) (o : x.num%2=1) : ∃ B : W.Point, pt p=B+B := by
  obtain ⟨u,v,h,r⟩ := odd_half (scalars f) p o
  obtain ⟨b,_,e⟩ := double (A:=pt p) h r
  exact ⟨b,e⟩

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.double
#print axioms A366724.Briar.MW.no_two

#print axioms A366724.Briar.MW.half_odd
end

/- BriarTriple -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

set_option maxHeartbeats 6500000 in
theorem safe5 : ∀ i j : Fin 5, psi (i.val:ZMod 5) (j.val:ZMod 5)=0 →
    (i.val:ZMod 5)=0 ∧ (j.val:ZMod 5)=0 := by decide +kernel

theorem safe (p : y^2=cubic x) : psi x 1 ≠ 0 := by
  obtain ⟨P,rfl,_,_⟩ := model p
  intro h
  have l := psi_clear P
  rw [h,zero_mul] at l
  have m : psi P.u P.v=0 := by exact_mod_cast l.symm
  have t := congrArg (Int.castRingHom (ZMod 5)) m
  simp only [psi,Elm.F,der,map_sub,map_mul,map_ofNat,map_pow,map_zero,
    Int.coe_castRingHom] at t
  have q := safe5 ⟨_,(P.u:ZMod 5).val_lt⟩ ⟨_,(P.v:ZMod 5).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at q
  let _ : Fact (Nat.Prime 5) := ⟨by decide⟩
  exact P.nonvanish (p:=5) (q t).2 (q t).1

theorem tangent (p : y^2=cubic x) (a : m*(2*y)=der x 1) (b : z=m^2-x-x+1) :
    (x-z)*(4*y^2)=psi x 1 := by
  have f : Elm.F x 1=y^2 := by rw [p];unfold Elm.F cubic;ring
  rw [psi,f,← a,b]
  ring

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.safe5
#print axioms A366724.Briar.MW.safe
#print axioms A366724.Briar.MW.tangent
end

/- BriarChord -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem chord_law (p : y^2=cubic x) (a : m*(2*y)=der x 1)
    (b : z=m^2-x-x+1) (d : t=m*(x-z)-y) (e : x ≠ z) :
    Tripled x (step x y z t) := by
  have f : Elm.F x 1=y^2 := by rw [p];unfold Elm.F cubic;ring
  have h := tangent p a b
  have q : ((y-t)/(x-z))*psi x 1=8*y^3-m*psi x 1 := by
    rw [← h,d]
    field_simp
    ring
  unfold Tripled step
  rw [phi,f,← a]
  have g := congrArg (fun v : ℚ ↦ v^2) q
  change ((y-t)/(x-z)*psi x 1)^2=(8*y^3-m*psi x 1)^2 at g
  linear_combination -g+(psi x 1)^2*b

theorem affine_three (p : y^2=cubic x) :
    pt p+(pt p+pt p) ≠ 0 ∧ Tripled x (coord (pt p+(pt p+pt p))) := by
  let m := W.slope x x y y
  let z := W.addX x x m
  let t := W.addY x x y m
  have n : y ≠ W.negY x y := by rw [neg];exact different p
  have a : m*(2*y)=der x 1 := by
    unfold m
    rw [slope_of_Y_ne rfl n,neg,show y- -y=2*y by ring,
      div_mul_cancel₀ _ (by have := Briar.nz p;positivity)]
    simp [W,der]
    ring
  have b : z=m^2-x-x+1 := add_x _ _ _
  have d : t=m*(x-z)-y := by
    unfold t z
    rw [addY,neg,negAddY]
    ring
  have e : x ≠ z := by
    intro h
    have g := tangent p a b
    rw [← h,sub_self,zero_mul] at g
    exact safe p g.symm
  change x ≠ W.addX x x (W.slope x x y y) at e
  unfold pt
  rw [Point.add_self_of_Y_ne n,Point.add_of_X_ne e]
  refine ⟨Point.some_ne_zero _,?_⟩
  rw [coord,add_x,slope_of_X_ne e]
  exact chord_law p a b d e

theorem no_three (h : R+(R+R)=0) : R=0 := by
  cases R with
  | zero => rfl
  | some x y p => exact ((affine_three ((on_iff x y).mp p.1)).1 h).elim

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.chord_law
#print axioms A366724.Briar.MW.affine_three
#print axioms A366724.Briar.MW.no_three
end

/- BriarCosets -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def EvenPt (R : W.Point) := ∃ S, R=S+S

theorem origin : EvenPt 0 := ⟨0,by abel⟩

theorem affine (h : R ≠ 0) : ∃ x y : ℚ, ∃ f : y^2=cubic x, R=pt f := by
  cases R with
  | zero => exact (h rfl).elim
  | some x y u => exact ⟨x,y,(on_iff x y).mp u.1,rfl⟩

theorem half_num (ef : Exhausted) (h : (coord R).num%2=1) : EvenPt R := by
  by_cases p : R=0
  · exact p.symm ▸ origin
  obtain ⟨x,y,f,rfl⟩ := affine p
  exact half_odd ef f h

theorem bad_last (ef : Exhausted) (f : y^2=cubic P.X) (n : ¬EvenPt (pt f)) : Last P := by
  rcases three_cases P with h|h|h
  · exact (n (half_odd ef f h)).elim
  · obtain ⟨S,e⟩ := half_num ef (R:=pt f+(pt f+pt f)) (six h (affine_three f).2)
    apply False.elim
    apply n
    refine ⟨S-pt f,?_⟩
    calc
      _ = pt f+(pt f+pt f) - pt f - pt f := by abel
      _ = _ := by rw [e];abel
  exact h

theorem fixed : ay^2=cubic ax := by norm_num [ax,ay,cubic]

def A : W.Point := pt fixed

theorem different_X (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    pt p+pt q ≠ 0 := by
  rw [pt,pt,Point.add_of_X_ne e]
  exact Point.some_ne_zero _

theorem jump (ef : Exhausted) (f : y^2=cubic P.X) (n : ¬EvenPt (pt f)) (e : P.X ≠ ax)
    (q : t^2=cubic ax) : EvenPt (pt f+pt q) := by
  by_contra z
  obtain ⟨w,r,g,l⟩ := affine (different_X f q e)
  obtain ⟨Q,rfl,_,_⟩ := model g
  have h : ¬EvenPt (pt g) := by rwa [← l]
  have s := addition f q e
  rw [l] at s
  change Q.X=step P.X y ax t at s
  unfold step at s
  apply no_mix (bad_last ef f n) (bad_last ef g h) ((y-t)/(P.X-ax))
  linarith only [s]

theorem cosets (ef : Exhausted) (R : W.Point) : EvenPt R ∨ (EvenPt (R+A) ∧ EvenPt (R-A)) := by
  by_cases e : EvenPt R
  · exact .inl e
  have u : R ≠ 0 := by rintro rfl;exact e origin
  obtain ⟨x,y,f,rfl⟩ := affine u
  obtain ⟨P,rfl,_,_⟩ := model f
  right
  by_cases h : P.X=ax
  · rcases same (A:=pt f) (B:=A) h with w|w <;> rw [w]
    · exact ⟨⟨A,rfl⟩,by rw [sub_self];exact origin⟩
    exact ⟨by rw [neg_add_cancel];exact origin,⟨-A,by abel⟩⟩
  refine ⟨jump ef f e h fixed,?_⟩
  rw [sub_eq_add_neg,A,negate]
  exact jump ef f e h _

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.half_num
#print axioms A366724.Briar.MW.bad_last
#print axioms A366724.Briar.MW.jump
#print axioms A366724.Briar.MW.cosets
end
