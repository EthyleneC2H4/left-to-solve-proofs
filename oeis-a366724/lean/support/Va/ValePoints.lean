import ValeCurve
namespace A366724.Vale.MW
open WeierstrassCurve WeierstrassCurve.Affine Elm
noncomputable section

theorem first : ((13884:ℚ)/1^3)^2=cubic 8220 := by norm_num [cubic]
def A : W.Point := pt first

theorem second : ((92772289580:ℚ)/47^3)^2=cubic (24496684/2209) := by norm_num [cubic]
def B : W.Point := pt second

theorem third : ((455056734144:ℚ)/103^3)^2=cubic (95586192/10609) := by norm_num [cubic]
def C : W.Point := pt third

theorem fourth : ((-3832050882143028:ℚ)/551^3)^2=cubic (24500873508/303601) := by norm_num [cubic]
def D : W.Point := pt fourth

theorem fifth : ((-4708191738927552:ℚ)/317^3)^2=cubic (28091884176/100489) := by norm_num [cubic]
def E : W.Point := pt fifth

theorem sixth : ((105560308716288:ℚ)/77^3)^2=cubic (2233605840/5929) := by norm_num [cubic]
def F : W.Point := pt sixth

theorem seventh : ((-594151056256622784:ℚ)/11873^3)^2=cubic (1241626209168/140968129) := by norm_num [cubic]
def G : W.Point := pt seventh

theorem subD : B-A=D := by
  have n : ((24496684/2209):ℚ) ≠ 8220 := by norm_num
  rw [B,A,D,sub_eq_add_neg,negate,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,
    slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

theorem subE : C-A=E := by
  have n : ((95586192/10609):ℚ) ≠ 8220 := by norm_num
  rw [C,A,E,sub_eq_add_neg,negate,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,
    slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

theorem subF : C-B=F := by
  have n : ((95586192/10609):ℚ) ≠ (24496684/2209) := by norm_num
  rw [C,B,F,sub_eq_add_neg,negate,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,
    slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

theorem subG : F-A=G := by
  have n : ((2233605840/5929):ℚ) ≠ 8220 := by norm_num
  rw [F,A,G,sub_eq_add_neg,negate,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,
    slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

variable {x : ℚ}

theorem relatedA (e : Kummer x 1) : Chord.related x 8220 := by
  apply Chord.from_class (r:=1) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq,one_def]

theorem relatedB (e : Kummer x 2) : Chord.related x (24496684/2209) := by
  apply Chord.from_class (r:=47) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedC (e : Kummer x 3) : Chord.related x (95586192/10609) := by
  apply Chord.from_class (r:=103) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedD (e : Kummer x 4) : Chord.related x (24500873508/303601) := by
  apply Chord.from_class (r:=551) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedE (e : Kummer x 5) : Chord.related x (28091884176/100489) := by
  apply Chord.from_class (r:=317) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedF (e : Kummer x 6) : Chord.related x (2233605840/5929) := by
  apply Chord.from_class (r:=77) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem relatedG (e : Kummer x 7) : Chord.related x (1241626209168/140968129) := by
  apply Chord.from_class (r:=11873) e _ (by norm_num)
  apply Elm.ext <;> norm_num [delta,rat,lift_def,alpha,mul_def,prod,emb_def,sq]

theorem at_most {P : Base} {a b : ℤ} (h : P.X=(a:ℚ)/b)
    (u : 0 < a) (v : 0 < b) : P.num ≤ a := by
  have g : P.num*b=a*P.v := by
    exact_mod_cast (div_eq_div_iff (by exact_mod_cast P.vp.ne') (by exact_mod_cast v.ne')).mp h
  exact Int.le_of_dvd u (P.cop_num.dvd_of_dvd_mul_right ⟨_,g.symm⟩)


theorem atA {P : Base} (e : P.X=8220) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=8220) (b:=1) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atB {P : Base} (e : P.X=(24496684/2209)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=24496684) (b:=2209) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atC {P : Base} (e : P.X=(95586192/10609)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=95586192) (b:=10609) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atD {P : Base} (e : P.X=(24500873508/303601)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=24500873508) (b:=303601) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atE {P : Base} (e : P.X=(28091884176/100489)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=28091884176) (b:=100489) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atF {P : Base} (e : P.X=(2233605840/5929)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=2233605840) (b:=5929) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

theorem atG {P : Base} (e : P.X=(1241626209168/140968129)) : P.num ≤ 1241626209168 :=
  (at_most (P:=P) (a:=1241626209168) (b:=140968129) (by norm_num [e]) (by decide) (by decide)).trans (by decide)

end
end A366724.Vale.MW
#print axioms A366724.Vale.MW.subG
#print axioms A366724.Vale.MW.relatedG
