import YarrowCore

/- YarrowCurve -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d : ℤ} {x y z t : ℚ}

def W (d : ℤ) : Affine ℚ := ⟨0,0,0,a (d:ℚ),b (d:ℚ)⟩

structure Good (d : ℤ) : Prop where
  dp : 100 ≤ d
  clean : Clean d

variable {R S : (W d).Point}

theorem on_iff (d : ℤ) (x y : ℚ) : (W d).Equation x y ↔ y^2=rhs (d:ℚ) x := by
  rw [equation_iff]
  simp [W,rhs]

theorem different (g : Good d) (h : y^2=rhs (d:ℚ) x) : y ≠ -y :=
  fun e ↦ nonzero g.dp g.clean h (by linarith only [e])

theorem smooth (g : Good d) (h : y^2=rhs (d:ℚ) x) : (W d).Nonsingular x y := by
  rw [nonsingular_iff,on_iff]
  exact ⟨h,Or.inr (by simpa [W] using different g h)⟩

def pt (g : Good d) (h : y^2=rhs (d:ℚ) x) : (W d).Point := .some x y (smooth g h)
def coord : (W d).Point → ℚ
  | .zero => 0
  | .some u _ _ => u

theorem neg (d : ℤ) (x y : ℚ) : (W d).negY x y= -y := by simp [negY,W]

theorem negate (g : Good d) (p : y^2=rhs (d:ℚ) x) :
    -pt g p=pt g (show (-y)^2=rhs (d:ℚ) x by rwa [neg_sq]) := by
  rw [pt,Point.neg_some,pt,Point.some.injEq]
  exact ⟨rfl,neg d x y⟩

theorem coord_neg (R : (W d).Point) : coord (-R)=coord R := by
  cases R with
  | zero => rfl
  | some _ _ h => rw [Point.neg_some]; rfl

theorem affine (g : Good d) (h : R ≠ 0) :
    ∃ x y : ℚ, ∃ f : y^2=rhs (d:ℚ) x, R=pt g f := by
  cases R with
  | zero => exact (h rfl).elim
  | some x y u => exact ⟨x,y,(on_iff d x y).mp u.1,rfl⟩

theorem same (g : Good d) (p : R≠0) (q : S≠0) (e : coord R=coord S) :
    R=S ∨ R= -S := by
  obtain ⟨x,y,f,rfl⟩ := affine g p
  obtain ⟨z,t,h,rfl⟩ := affine g q
  exact Point.X_eq_iff.mp e

theorem add_x (d : ℤ) (x z l : ℚ) : (W d).addX x z l=l^2-x-z := by
  simp [addX,W]

theorem different_X (g : Good d) (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (e : x ≠ z) :
    pt g p+pt g q ≠ 0 := by
  rw [pt,pt,Point.add_of_X_ne e]
  exact Point.some_ne_zero _

theorem addition (g : Good d) (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (e : x ≠ z) :
    coord (pt g p+pt g q)=step x y z t := by
  rw [pt,pt,Point.add_of_X_ne e,coord,add_x,slope_of_X_ne e]
  rfl

theorem twice (g : Good d) (p : y^2=rhs (d:ℚ) x) : dup d (coord (pt g p+pt g p)) x := by
  have h : y ≠ (W d).negY x y := by rw [neg];exact different g p
  rw [pt,Point.add_self_of_Y_ne h,coord,add_x,slope_of_Y_ne rfl h,neg,dup,← p]
  have u := nonzero g.dp g.clean p
  simp only [W,zero_mul,sub_zero]
  rw [show y- -y=2*y by ring]
  field_simp
  unfold rhs at p
  linear_combination -32*x*p

theorem no_two (g : Good d) (e : R+R=0) : R=0 := by
  cases R with
  | zero => rfl
  | some x y h =>
    have n : y ≠ (W d).negY x y := by rw [neg];exact different g ((on_iff d x y).mp h.1)
    rw [Point.add_self_of_Y_ne n] at e
    exact (Point.some_ne_zero _ e).elim

end
end A366724.Yarrow
#print axioms A366724.Yarrow.smooth
#print axioms A366724.Yarrow.same
#print axioms A366724.Yarrow.addition
#print axioms A366724.Yarrow.twice
#print axioms A366724.Yarrow.no_two
end

/- YarrowHeight -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d : ℤ} {x y z t : ℚ}
variable {P U : Base d} {R S : (W d).Point}
open Classical

def ht (R : (W d).Point) := if R=0 then (1:ℤ) else (coord R).num+3*d^2*(coord R).den

theorem hzero (d : ℤ) : ht (0 : (W d).Point)=1 := by simp [ht]

theorem hneg (R : (W d).Point) : ht (-R)=ht R := by simp [ht,coord_neg]

theorem base_of (g : Good d) (h : R ≠ 0) : ∃ P : Base d, P.X=coord R := by
  obtain ⟨x,y,f,rfl⟩ := affine g h
  obtain ⟨P,t,_,_⟩ := model g.dp f
  exact ⟨P,t⟩

theorem num_eq (t : R≠0) (e : P.X=coord R) : ht R=P.mass := by
  have h : P.u.natAbs.Coprime P.v.natAbs := by
    rw [Nat.Coprime,← Int.gcd_eq_natAbs]
    exact Int.isCoprime_iff_gcd_eq_one.mp P.cop
  rw [ht,if_neg t,← e,Base.X,
    Rat.num_div_eq_of_coprime P.vp h,Rat.den_div_eq_of_coprime P.vp h]
  rfl

theorem least (g : Good d) (v : R≠0) : d^2 ≤ ht R := by
  obtain ⟨P,t⟩ := base_of g v
  rw [num_eq v t]
  exact P.least

theorem hpos (g : Good d) (R : (W d).Point) : 0 < ht R := by
  by_cases p : R=0
  · rw [p,hzero];decide
  have := least g p
  exact lt_of_lt_of_le (pow_pos (show 0<d by have := g.dp;omega) _) this

theorem doubled (g : Good d) (R : (W d).Point) :
    6*(ht R)^4 ≤ d^5*ht (R+R) ∧ ht (R+R) ≤ (30*ht R*ht R)^2 := by
  by_cases p : R=0
  · rw [p,add_zero,hzero]
    constructor
    · linarith only [pow_le_pow_left₀ (by decide) g.dp 5]
    decide
  obtain ⟨x,y,h,rfl⟩ := affine g p
  obtain ⟨Q,rfl,_,_⟩ := model g.dp h
  have n : pt g h+pt g h≠0 := fun e ↦ p (no_two g e)
  obtain ⟨P,v⟩ := base_of g n
  have f := twice g h
  rw [← v] at f
  rw [num_eq n v,num_eq (P:=Q) p rfl]
  exact doubles g.clean (clear_dup f)

theorem unequal (g : Good d) (p : R ≠ 0) (q : S ≠ 0) (e : coord R ≠ coord S) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  obtain ⟨x,y,f,rfl⟩ := affine g p
  obtain ⟨z,t,j,rfl⟩ := affine g q
  obtain ⟨P,rfl,_,_⟩ := model g.dp f
  obtain ⟨Q,rfl,_,_⟩ := model g.dp j
  change P.X ≠ Q.X at e
  have r := different_X g f j e
  obtain ⟨U,u⟩ := base_of g r
  have n : (-t)^2=rhs (d:ℚ) Q.X := by rw [neg_sq];exact j
  rw [sub_eq_add_neg,negate]
  have s := different_X g f n e
  obtain ⟨V,v⟩ := base_of g s
  rw [num_eq r u,num_eq s v,num_eq (P:=P) p rfl,num_eq (P:=Q) q rfl]
  exact bound f j e (u.trans (addition g f j e)) (v.trans (addition g f n e))

theorem pair_height (g : Good d) (R S : (W d).Point) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  by_cases p : R=0
  · rw [p,zero_add,zero_sub,hneg,hzero]
    nlinarith only [sq_nonneg (ht S)]
  by_cases q : S=0
  · rw [q,add_zero,sub_zero,hzero]
    nlinarith only [sq_nonneg (ht R)]
  by_cases e : coord R=coord S
  · rcases same g p q e with rfl|rfl
    · rw [sub_self,hzero,mul_one]
      exact (doubled g R).2
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact (doubled g S).2
  exact unequal g p q e

end
end A366724.Yarrow
#print axioms A366724.Yarrow.least
#print axioms A366724.Yarrow.hpos
#print axioms A366724.Yarrow.doubled
#print axioms A366724.Yarrow.unequal
#print axioms A366724.Yarrow.pair_height
end

/- YarrowMultiples -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d : ℤ} {R S : (W d).Point}

theorem basic_even (g : Good d) (p : R≠0) (w : ht R ≤ ht S) :
    6*d*ht R ≤ ht (S+S) := by
  have d₀ : 0<d := by have := g.dp;omega
  have y := hpos g R
  apply le_of_mul_le_mul_left _ (show 0<d^5 by positivity)
  linarith only [mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (sq_nonneg _) (least g p) 3) y.le,
    pow_le_pow_left₀ y.le w 4, (doubled g S).1,show 0≤ht S^4 by positivity]

theorem big_even (g : Good d) (p : R≠0) (w : 6*d*ht R ≤ ht S) :
    7776*d*ht R^3 ≤ ht (S+S) := by
  have d₀ : 0<d := by have := g.dp;omega
  have y := hpos g R
  apply le_of_mul_le_mul_left _ (show 0<d^5 by positivity)
  linarith only [mul_le_mul_of_nonneg_right (least g p)
    (show 0≤d^4*ht R^3 by positivity),pow_le_pow_left₀ (by positivity) w 4,
    (doubled g S).1]

theorem odd_step (g : Good d) (p : R≠0) (w : ht R ≤ ht S)
    (z : 6*d*ht R ≤ ht (S+R)) : 6*d*ht R ≤ ht (S+S+R) := by
  have d₀ : 0<d := by have := g.dp;omega
  have y := hpos g R
  have t := basic_even g p w
  have i := big_even g p z
  have a := pair_height g (S+S+R) R
  rw [show S+S+R+R=S+R+(S+R) by abel,add_sub_cancel_right] at a
  have b := mul_le_mul i t (by positivity) (hpos g _).le
  suffices h : 30*(6*d*ht R)*ht R ≤ 30*ht (S+S+R)*ht R from by
    exact le_of_mul_le_mul_left (le_of_mul_le_mul_right h y) (by norm_num)
  apply le_of_sq_le_sq _ (by have := hpos g (S+S+R);positivity)
  linarith only [a,b,show 0≤d^2*ht R^4 by positivity]

theorem multiple (g : Good d) (p : R≠0) (n : ℕ) (t : 0<n) :
    ht R ≤ ht (n • R) ∧ (2≤n → 6*d*ht R ≤ ht (n • R)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases a : n=1
    · rw [a,one_smul];exact ⟨le_rfl,by omega⟩
    suffices w : 6*d*ht R ≤ ht (n • R) from
      ⟨(le_mul_of_one_le_left (hpos g R).le (show 1≤6*d by have := g.dp;omega)).trans w,
        fun _ ↦ w⟩
    let k := n/2
    have b := (ih k (by unfold k;omega) (by unfold k;omega)).1
    rcases (show n=k+k ∨ n=k+k+1 by unfold k;omega) with v|v
    · rw [v,add_smul]
      exact basic_even g p b
    have j := (ih (k+1) (by omega) (by omega)).2 (by omega)
    rw [add_smul,one_smul] at j
    rw [v,add_smul,one_smul,add_smul]
    exact odd_step g p b j

end
end A366724.Yarrow
#print axioms A366724.Yarrow.basic_even
#print axioms A366724.Yarrow.big_even
#print axioms A366724.Yarrow.odd_step
#print axioms A366724.Yarrow.multiple
end

/- YarrowRelation -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d : ℤ} {R S : (W d).Point}

theorem abs_height (n : ℤ) (R : (W d).Point) :
    ht (n • R)=ht (n.natAbs • R) := by
  rcases le_or_gt 0 n with h|h
  · rw [← natCast_zsmul,Int.natAbs_of_nonneg h]
  rw [← hneg,← neg_zsmul,← natCast_zsmul,show (n.natAbs:ℤ)= -n by omega]

theorem no_torsion (g : Good d) (p : R≠0) {n : ℤ} (z : n • R=0) : n=0 := by
  by_contra t
  have h := (multiple g p n.natAbs (Int.natAbs_pos.mpr t)).1
  rw [← abs_height,z,hzero] at h
  linarith only [least g p,pow_le_pow_left₀ (by decide) g.dp 2,h]

theorem primitive (g : Good d) (p : R≠0) (h : ht R < d^3) {n : ℤ}
    (z : n • S=R) : coord R=coord S := by
  have q : S≠0 := by intro t;rw [t,zsmul_zero] at z;exact p z.symm
  have y : n≠0 := by intro t;rw [t,zero_zsmul] at z;exact p z.symm
  have t := (multiple g q n.natAbs (Int.natAbs_pos.mpr y)).2
  rw [← abs_height,z] at t
  have v : n=1 ∨ n= -1 := by
    by_contra k
    linarith only [h,t (by omega),mul_le_mul_of_nonneg_left (least g q)
      (show 0≤d by have := g.dp;omega),show 0≤d^3 by have := g.dp;positivity]
  rcases v with rfl|rfl
  · rw [one_zsmul] at z;rw [← z]
  rw [neg_zsmul,one_zsmul] at z
  rw [← z,coord_neg]

theorem common_source {m n : ℤ} (u : IsCoprime m n) (h : m • R=n • S) :
    ∃ T : (W d).Point, n • T=R ∧ m • T=S := by
  obtain ⟨i,j,a⟩ := u
  refine ⟨i • S+j • R,?_,?_⟩
  · rw [zsmul_add,zsmul_comm _ i n,← h,zsmul_comm _ j n,← mul_zsmul,← mul_zsmul,← add_zsmul,a,one_zsmul]
  rw [zsmul_add,zsmul_comm _ i m,zsmul_comm _ j m,h,← mul_zsmul,← mul_zsmul,← add_zsmul,a,one_zsmul]

theorem relation (g : Good d) (p : R≠0) (q : S≠0) (h : ht R<d^3)
    (k : ht S<d^3) (e : coord R≠coord S) {m n : ℤ} (t : m • R=n • S) :
    m=0 ∧ n=0 := by
  by_cases y : m=0
  · rw [y,zero_zsmul] at t;exact ⟨y,no_torsion g q t.symm⟩
  have v := Int.gcd_pos_of_ne_zero_left n y
  obtain ⟨a,b,c,r,s⟩ := Int.exists_gcd_one v
  have z : (m.gcd n:ℤ) • (a • R-b • S)=0 := by
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul,mul_comm _ a,mul_comm _ b,← r,← s,t,sub_self]
  have j : a • R=b • S := sub_eq_zero.mp (by
    by_contra w;exact (Nat.cast_ne_zero.mpr v.ne') (no_torsion g w z))
  obtain ⟨T,u,v⟩ := common_source (Int.isCoprime_iff_gcd_eq_one.mpr c) j
  exact (e ((primitive g p h u).trans (primitive g q k v).symm)).elim

theorem free_pair (g : Good d) (p : R≠0) (q : S≠0) (h : ht R<d^3) (k : ht S<d^3)
    (e : coord R≠coord S) : LinearIndependent ℤ ![R,S] := by
  apply LinearIndependent.pair_iff.mpr
  intro i j t
  have v := relation g p q h k e (m:=i) (n:= -j) (by
    rw [neg_zsmul]
    exact eq_neg_of_add_eq_zero_left t)
  exact ⟨v.1,neg_eq_zero.mp v.2⟩

end
end A366724.Yarrow
#print axioms A366724.Yarrow.no_torsion
#print axioms A366724.Yarrow.primitive
#print axioms A366724.Yarrow.common_source
#print axioms A366724.Yarrow.relation
#print axioms A366724.Yarrow.free_pair
end

/- YarrowSection -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d : ℤ} {R S : (W d).Point}

theorem ratio_height (g : Good d) (p : R≠0) {i j : ℤ}
    (w : 0<j) (f : coord R=(i:ℚ)/j) : ht R ≤ i+3*d^2*j := by
  obtain ⟨P,r⟩ := base_of g p
  have h : P.u*j=i*P.v := by
    have y := (div_eq_div_iff (show (P.v:ℚ) ≠ 0 by exact_mod_cast P.vp.ne')
      (show (j:ℚ) ≠ 0 by exact_mod_cast w.ne')).mp (r.trans f)
    exact_mod_cast y
  have t : P.v ∣ j := P.cop.symm.dvd_of_dvd_mul_left ⟨i,h.trans (mul_comm _ _)⟩
  obtain ⟨l,rfl⟩ := t
  have v : 1≤l := pos_of_mul_pos_right w P.vp.le
  have u : i=P.u*l := by
    apply mul_left_cancel₀ P.vp.ne'
    linear_combination -h
  rw [num_eq p r,u,show P.u*l+3*d^2*(P.v*l)=P.mass*l by unfold Base.mass;ring]
  exact le_mul_of_one_le_right P.mp.le v

theorem positive_index (h : 100≤d) {r w : ℤ} (v : 0<r)
    (f : Sable.base d r w=0) : 0<Sable.index d w := by
  by_cases p : w<0
  · unfold Sable.index; linarith only [sq_nonneg d,p]
  have q : 0≤w := le_of_not_gt p
  have d₀ : 0<d := by omega
  have k : 0<d^4-29*d^2 := by
    rw [show d^4-29*d^2=(d^2-29)*d^2 by ring]
    have : 0<d^2-29 := by nlinarith only [h]
    positivity
  apply pos_of_mul_pos_right _ (show 0≤4*r^2 by positivity)
  rw [Sable.factors f];positivity

def tx (d : ℤ) := ((261-8*d^2:ℤ):ℚ)/9
def ty (d : ℤ) := ((28*d^3-783*d:ℤ):ℚ)/27

theorem fixed_on (d : ℤ) : ty d^2=rhs (d:ℚ) (tx d) := by
  unfold ty tx rhs
  push_cast
  linear_combination section_T (d:ℚ)/729

def sectionPoint (g : Good d) := pt g (fixed_on d)

theorem sec_ne (g : Good d) : sectionPoint g≠0 :=
  WeierstrassCurve.Affine.Point.some_ne_zero _

theorem sec_small (g : Good d) : ht (sectionPoint g)<d^3 := by
  have u := ratio_height g (sec_ne g) (i:=261-8*d^2) (j:=9) (by decide) (by
    rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
  linarith only [u,pow_le_pow_left₀ (by decide) g.dp 2,
    mul_le_mul_of_nonneg_right g.dp (sq_nonneg d)]

end
end A366724.Yarrow
#print axioms A366724.Yarrow.ratio_height
#print axioms A366724.Yarrow.positive_index
#print axioms A366724.Yarrow.fixed_on
#print axioms A366724.Yarrow.sec_small
end

/- YarrowTwin -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d : ℤ} {R S : (W d).Point}

def Two (d : ℤ) := ∃ R S : (W d).Point, LinearIndependent ℤ ![R,S]

def Twin (d : ℤ) := ∃ R S : (W d).Point, coord S=tx d ∧
  (∃ x : ℤ, coord R=(x:ℚ) ∧ 9*x<261-8*d^2) ∧
  ht R < 3*d^2 ∧ ht S ≤ 261+19*d^2 ∧ LinearIndependent ℤ ![R,S]

theorem Twin.two (h : Twin d) : Two d := by
  obtain ⟨P,Q,_,_,_,_,k⟩ := h
  exact ⟨P,Q,k⟩

theorem blocked (g : Good d) {r w : ℤ} (h : 0<r) (f : Sable.base d r w=0) : Twin d := by
  have i := positive_index g.dp h f
  obtain ⟨z,b⟩ := Sable.div_d f
  have d₀ : 0<d := by have := g.dp;omega
  obtain ⟨j,y⟩ := Hinge.surface f b d₀
  rw [y] at i
  let x := w-d^2+29
  have p : (z:ℚ)^2=rhs (d:ℚ) (x:ℚ) := by
    change z^2=rhs d x at j
    unfold rhs Hinge.a Hinge.b at j ⊢
    exact_mod_cast j
  let P := pt g p
  have n : P≠0 := WeierstrassCurve.Affine.Point.some_ne_zero _
  have e : 9*x<261-8*d^2 := by unfold J at i;unfold x;linarith only [i]
  have a : ht P < 3*d^2 := by
    have v := ratio_height g n (i:=x) (j:=1) (by decide) (by norm_num; rfl)
    linarith only [v,e,pow_le_pow_left₀ (by decide) g.dp 2]
  have u : ht (sectionPoint g) ≤ 261+19*d^2 := by
    have v := ratio_height g (sec_ne g) (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [v]
  refine ⟨P,sectionPoint g,rfl,⟨x,rfl,e⟩,a,u,free_pair g n (sec_ne g) ?_ (sec_small g) ?_⟩
  · linarith only [a,mul_le_mul_of_nonneg_right g.dp (sq_nonneg d),sq_nonneg d]
  change (x:ℚ) ≠ ((261-8*d^2:ℤ):ℚ)/9
  exact ne_of_lt ((lt_div_iff₀ (by norm_num : (0:ℚ)<9)).mpr (by
    rw [mul_comm]; exact_mod_cast e))

theorem physical {a u : ℤ} (g : Good d) (h : 0<u) (f : Fork.AP a u d 1) : Twin d := by
  have d₀ : 0<d := by have := g.dp;omega
  exact blocked g (by unfold Fork.M;positivity) (Sable.equation f)

end
end A366724.Yarrow
#print axioms A366724.Yarrow.Twin.two
#print axioms A366724.Yarrow.blocked
#print axioms A366724.Yarrow.physical
end

/- YarrowRadical -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d : ℤ} {R S : (W d).Point}

def Heavy (d : ℤ) := ∃ k : ℤ, k^2 ∣ Q d*G d ∧ d^3 < 19200*k^2

theorem good_of_not_heavy (p : 100≤d) (t : ¬Heavy d) : Good d := by
  have dp : 0<d := by omega
  refine ⟨p,?_⟩
  intro k w
  let g : ℤ := Int.gcd (4*d) k
  have gp : 0 < g := by
    unfold g
    exact_mod_cast Int.gcd_pos_of_ne_zero_left k (show 4*d≠0 by positivity)
  obtain ⟨i,j,a,e,f⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left k
    (show 4*d≠0 by positivity))
  change 4*d=i*g at e
  change k=j*g at f
  have u : j^2 ∣ Q d*G d := by
    apply (Int.isCoprime_iff_gcd_eq_one.mpr a).symm.pow_left.pow_right.dvd_of_dvd_mul_left
      (y:=i^2)
    apply (mul_dvd_mul_iff_right (pow_ne_zero 2 gp.ne')).mp
    rw [← mul_pow,← f,show i^2*(Q d*G d)*g^2=(i*g)^2*Q d*G d by ring,← e,
      show (4*d)^2=16*d^2 by ring]
    exact w
  have m : 19200*j^2 ≤ d^3 := le_of_not_gt fun r ↦ t ⟨j,u,r⟩
  have b : g ≤ 4*d := Int.le_of_dvd (by positivity) (Int.gcd_dvd_left _ _)
  rw [f]
  linarith only [mul_le_mul_of_nonneg_right m (sq_nonneg d),
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ gp.le b 2) (sq_nonneg j)]

theorem alternative {a u : ℤ} (h : 100≤d) (i : 0<u) (p : Fork.AP a u d 1) :
    Heavy d ∨ Twin d := by
  by_cases z : Heavy d
  · exact .inl z
  exact .inr (physical (good_of_not_heavy h z) i p)

theorem general {a u v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (p : Fork.AP a u v g) :
    480 < g*v ∧ (Heavy (g*v) ∨ Twin (g*v)) := by
  have e : 480 < g*v := by
    by_contra! z
    linarith only [(Sable.any f i j k p).1,pow_le_pow_left₀ (by positivity) z 7,
      pow_le_pow_left₀ (by decide) l.le 4]
  exact ⟨e,alternative (by omega) (mul_pos k i) (Sable.rescale p)⟩

end
end A366724.Yarrow
#print axioms A366724.Yarrow.good_of_not_heavy
#print axioms A366724.Yarrow.alternative
#print axioms A366724.Yarrow.general
end
