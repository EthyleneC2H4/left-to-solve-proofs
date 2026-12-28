import MeasureCurve

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine Elm
noncomputable section

theorem first : (1295832:ℚ)^2=cubic 11904 := by norm_num [cubic]
theorem second : (37477098840/(91:ℚ)^3)^2=cubic (13668768/8281) := by norm_num [cubic]
theorem third : (-(234093186956:ℚ)/103^3)^2=cubic (38850548/10609) := by norm_num [cubic]

def A : W.Point := pt first
def B : W.Point := pt second
def C : W.Point := pt third

theorem subtract : A-B=C := by
  have n : (11904:ℚ) ≠ 13668768/8281 := by norm_num
  rw [A,B,C,sub_eq_add_neg,negate,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,
    slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

variable {x y z t : ℚ}

theorem relatedA (e : Kummer x 1) : Chord.related x 11904 := by
  apply Chord.from_class (r:=1) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq,one_def]

theorem relatedB (e : Kummer x 2) : Chord.related x (13668768/8281) := by
  apply Chord.from_class (r:=91) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedC (e : Kummer x 3) : Chord.related x (38850548/10609) := by
  apply Chord.from_class (r:=103) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem at_most {P : Base} {a b : ℤ} (h : P.X=(a:ℚ)/b)
    (u : 0 < a) (v : 0 < b) : P.num ≤ a := by
  have g : P.num*b=a*P.v := by
    exact_mod_cast (div_eq_div_iff (by exact_mod_cast P.vp.ne') (by exact_mod_cast v.ne')).mp h
  exact Int.le_of_dvd u (P.cop_num.dvd_of_dvd_mul_right ⟨_,g.symm⟩)

theorem atA {P : Base} (h : P.X=11904) : P.num ≤ 38850548 := by
  exact (at_most (P:=P) (a:=11904) (b:=1) (by norm_num [h]) (by decide) (by decide)).trans (by decide)

theorem atB {P : Base} (h : P.X=13668768/8281) : P.num ≤ 38850548 := by
  exact (at_most (P:=P) (a:=13668768) (b:=8281) (by norm_num [h]) (by decide) (by decide)).trans (by decide)

theorem atC {P : Base} (h : P.X=38850548/10609) : P.num ≤ 38850548 :=
  at_most (P:=P) (a:=38850548) (b:=10609) (by norm_num [h]) (by decide) (by decide)

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.subtract
#print axioms A366724.Bay.MW.relatedC
