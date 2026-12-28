import MeasureFree

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section
namespace Seed

theorem num_min (P : Base) : P.X.num ≤ P.num := by
  have t := P.X.num_div_den
  change (P.X.num:ℚ)/P.X.den=P.num/(P.v:ℚ) at t
  have e : P.X.num*P.v=P.num*(P.X.den:ℤ) := by
    exact_mod_cast (div_eq_div_iff (by exact_mod_cast P.X.den_nz) (by exact_mod_cast P.vp.ne')).mp t
  exact Int.le_of_dvd P.npos ((prim P.X).dvd_of_dvd_mul_right ⟨_,e.symm⟩)

theorem diag : ((19291601133862023:ℚ)/5065407344024)^2=
    cubic (356902928677/294946276) := by norm_num [cubic]
theorem base : ((24876407439260609116:ℚ)/157402771937657)^2=
    cubic (8833751745188/2915244049) := by norm_num [cubic]

theorem sum : A+B=pt diag := by
  have n : (11904:ℚ) ≠ 13668768/8281 := by norm_num
  rw [A,B,pt,pt,pt,Point.add_of_X_ne n,Point.some.injEq,slope_of_X_ne n]
  norm_num [addY,negAddY,negY,addX,W]

theorem dupA : A+A=pt base := by
  have n : (1295832:ℚ) ≠ W.negY 11904 1295832 := by rw [MW.neg];norm_num
  rw [A,pt,pt,Point.add_self_of_Y_ne n,Point.some.injEq,slope_of_Y_ne rfl n]
  norm_num [addY,negAddY,negY,addX,W]

def Big (R : W.Point) (h : ℤ) := h < (coord R).num

variable {P : Base} {R : W.Point} {k : ℤ}

theorem Big.neg (a : Big R k) : Big (-R) k := by
  rwa [Big,coord_neg]

theorem Big.exclude (a : Big R k) (b : P.X=coord R) (u : P.num ≤ k) : False := by
  have t := num_min P
  rw [b] at t
  exact (not_lt_of_ge (t.trans u)) a

theorem bigB : Big B 2000000 := by rw [Big,B,pt,coord];decide +kernel
theorem bigC : Big C 2000000 := by rw [Big,C,pt,coord];decide +kernel
theorem bigD : Big (A+B) 2000000 := by rw [Big,sum,pt,coord];decide +kernel

theorem bigU : Big (A+A) (10^12) := by rw [Big,dupA,pt,coord];decide +kernel

theorem bigUA : Big (A+A+A) (10^12) := by
  rw [Big,dupA,A,addition base first (by norm_num)]
  decide +kernel

theorem bigUB : Big (A+A+B) (10^12) := by
  rw [Big,dupA,B,addition base second (by norm_num)]
  decide +kernel

theorem bigUnB : Big (A+A+ -B) (10^12) := by
  rw [Big,dupA,B,negate,addition base _ (by norm_num)]
  decide +kernel

theorem bigUC : Big (A+A+(A+ -B)) (10^12) := by
  rw [← sub_eq_add_neg,subtract,Big,dupA,C,addition base third (by norm_num)]
  decide +kernel

theorem bigUD : Big (A+A+(A+B)) (10^12) := by
  rw [Big,dupA,sum,addition base diag (by norm_num)]
  decide +kernel

end Seed
end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.Seed.bigUD

