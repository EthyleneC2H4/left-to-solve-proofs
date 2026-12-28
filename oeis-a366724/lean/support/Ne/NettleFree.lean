import NettleCore

/- NettleGroup -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine Yarrow
variable {d : ℤ} {x y z t : ℚ} {R S : (W d).Point}

theorem y_ne (g : 480<d) (h : y^2=rhs (d:ℚ) x) : y≠0 := by
  intro p
  rw [p,zero_pow (by decide)] at h
  exact rational g x h.symm

theorem real_different (g : 480<d) (h : y^2=rhs (d:ℚ) x) : y ≠ -y :=
  fun e ↦ y_ne g h (by linarith only [e])

theorem real_smooth (g : 480<d) (h : y^2=rhs (d:ℚ) x) : (W d).Nonsingular x y := by
  rw [nonsingular_iff,on_iff]
  exact ⟨h,Or.inr (by simpa [W] using real_different g h)⟩

def real_pt (g : 480<d) (h : y^2=rhs (d:ℚ) x) : (W d).Point := .some x y (real_smooth g h)
theorem real_negate (g : 480<d) (p : y^2=rhs (d:ℚ) x) :
    -real_pt g p=real_pt g (show (-y)^2=rhs (d:ℚ) x by rwa [neg_sq]) := by
  rw [real_pt,Point.neg_some,real_pt,Point.some.injEq]
  exact ⟨rfl,neg d x y⟩

theorem real_affine (g : 480<d) (h : R ≠ 0) :
    ∃ x y : ℚ, ∃ f : y^2=rhs (d:ℚ) x, R=real_pt g f := by
  cases R with
  | zero => exact (h rfl).elim
  | some x y u => exact ⟨x,y,(on_iff d x y).mp u.1,rfl⟩

theorem real_different_X (g : 480<d) (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (e : x ≠ z) :
    real_pt g p+real_pt g q ≠ 0 := by
  rw [real_pt,real_pt,Point.add_of_X_ne e]
  exact Point.some_ne_zero _

theorem real_addition (g : 480<d) (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (e : x ≠ z) :
    coord (real_pt g p+real_pt g q)=step x y z t := by
  rw [real_pt,real_pt,Point.add_of_X_ne e,coord,add_x,slope_of_X_ne e]
  rfl

theorem real_twice (g : 480<d) (p : y^2=rhs (d:ℚ) x) : dup d (coord (real_pt g p+real_pt g p)) x := by
  have h : y ≠ (W d).negY x y := by rw [neg];exact real_different g p
  rw [real_pt,Point.add_self_of_Y_ne h,coord,add_x,slope_of_Y_ne rfl h,neg,dup,← p]
  have u := y_ne g p
  simp only [W,zero_mul,sub_zero]
  rw [show y- -y=2*y by ring]
  field_simp
  unfold rhs at p
  linear_combination -32*x*p

theorem real_no_two (g : 480<d) (e : R+R=0) : R=0 := by
  cases R with
  | zero => rfl
  | some x y h =>
    have n : y ≠ (W d).negY x y := by rw [neg];exact real_different g ((on_iff d x y).mp h.1)
    rw [Point.add_self_of_Y_ne n] at e
    exact (Point.some_ne_zero _ e).elim

end
end A366724.Nettle
#print axioms A366724.Nettle.y_ne
#print axioms A366724.Nettle.real_affine
#print axioms A366724.Nettle.real_twice
#print axioms A366724.Nettle.real_no_two
end

/- NettleHalf -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine Yarrow
variable {d : ℤ} {x y z t : ℚ} {R S : (W d).Point}

def Half (R : (W d).Point) := ∃ S, R=S+S
def Preimage (d k : ℤ) := ∃ i j : ℤ,
    rhs d i=j^2 ∧ (i^2-a d)^2-8*b d*i=4*j^2*k

theorem recover (p : 480<d) (n : R≠0) : ∃ P : Base d,
    P.X=coord R ∧ P.u=(coord R).num ∧ P.v=(coord R).den := by
  obtain ⟨x,y,h,rfl⟩ := real_affine p n
  exact model (by omega) h

theorem factor_point (p : 480<d) (n : R≠0) (f : Half R) :
    ∃ A U : Base d, A.X=coord R ∧ A.u=(coord R).num ∧ A.v=(coord R).den ∧ Double A U := by
  obtain ⟨T,rfl⟩ := f
  have h : T≠0 := by rintro rfl;exact n (zero_add _)
  obtain ⟨x,y,t,rfl⟩ := real_affine p h
  obtain ⟨U,rfl,_,_⟩ := model (by omega) t
  obtain ⟨A,v,a,b⟩ := recover p n
  have w := real_twice p t
  rw [← v] at w
  exact ⟨A,U,v,a,b,clear_dup w⟩

theorem right_side (p : 480<d) (f : Half R) : 0≤coord R := by
  by_cases n : R=0
  · subst R;exact le_rfl
  obtain ⟨A,U,v,_,_,t⟩ := factor_point p n f
  have x : 0<A.u := by
    unfold Double at t
    have z : 0<4*F d U.u U.v*U.v*A.u := t.symm ▸ mul_pos U.Npos A.vp
    exact pos_of_mul_pos_right z (mul_nonneg (mul_nonneg (by decide) U.good) U.vp.le)
  rw [← v,Base.X]
  have := A.vp
  positivity

theorem integral_preimage (p : 480<d) (n : R≠0) (f : Half R) {k : ℤ}
    (e : coord R=(k:ℚ)) : Preimage d k := by
  obtain ⟨A,U,_,a,b,t⟩ := factor_point p n f
  rw [e,Rat.num_intCast] at a
  rw [e,Rat.den_intCast,Nat.cast_one] at b
  unfold Double at t
  rw [a,b,mul_one] at t
  have v : U.v ∣ N d U.u U.v := t ▸ dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  have w : U.v∣1 := U.cop_N.symm.dvd_of_dvd_mul_left (show U.v∣N d U.u U.v*1 by simpa using v)
  have z : U.v=1 := by have := Int.le_of_dvd (by decide) w;have := U.vp;omega
  have h := U.eqn
  rw [h,z] at t
  rw [z] at h
  refine ⟨U.u,U.w,?_,?_⟩
  · simpa only [F,one_pow,mul_one,rhs] using h
  simpa only [N,one_pow,mul_one] using t.symm

end
end A366724.Nettle
#print axioms A366724.Nettle.factor_point
#print axioms A366724.Nettle.right_side
#print axioms A366724.Nettle.integral_preimage
end

/- NettleIndependence -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine Yarrow
variable {d : ℤ} {x y z t : ℚ} {R S : (W d).Point}

theorem parity (i : ℤ) : ∃ j : ℤ, i=j+j ∨ i=j+j+1 := by
  exact ⟨i/2,by omega⟩

theorem descend (p : 480<d) (a : ¬Half R) (b : ¬Half S) (c : ¬Half (R-S))
    (m n : ℤ) (h : m • R=n • S) : m=0 ∧ n=0 := by
  suffices y : ∀ k : ℕ, ∀ i j : ℤ, i.natAbs+j.natAbs≤k → i • R=j • S → i=0 ∧ j=0 from
    y _ m n le_rfl h
  intro k
  induction k with
  | zero => intro i j u _;omega
  | succ k ih =>
    intro i j v t
    obtain ⟨l,rfl|rfl⟩ := parity i <;> obtain ⟨r,rfl|rfl⟩ := parity j
    · rw [add_zsmul,add_zsmul] at t
      have w : l • R-r • S=0 := real_no_two p (by
        rw [show l • R-r • S+(l • R-r • S)=(l • R+l • R)-(r • S+r • S) by abel,
          t,sub_self])
      obtain ⟨u,v⟩ := ih l r (by omega) (sub_eq_zero.mp w)
      omega
    · rw [add_zsmul,add_zsmul,add_zsmul,one_zsmul] at t
      apply (b ?_).elim
      refine ⟨l • R-r • S,?_⟩
      rw [show l • R-r • S+(l • R-r • S)=(l • R+l • R)-(r • S+r • S) by abel,t]
      abel
    · rw [add_zsmul,add_zsmul,one_zsmul,add_zsmul] at t
      apply (a ?_).elim
      refine ⟨r • S-l • R,?_⟩
      rw [show r • S-l • R+(r • S-l • R)=(r • S+r • S)-(l • R+l • R) by abel,← t]
      abel
    simp only [add_zsmul,one_zsmul] at t
    apply (c ?_).elim
    refine ⟨r • S-l • R,?_⟩
    have j : r • S+r • S=l • R+l • R+R-S := by rw [t];abel
    rw [show r • S-l • R+(r • S-l • R)=(r • S+r • S)-(l • R+l • R) by abel,j]
    abel

theorem free (p : 480<d) (a : coord R<0) (b : coord S<0) (c : ¬ Half (R-S)) :
    LinearIndependent ℤ ![R,S] := by
  apply LinearIndependent.pair_iff.mpr
  intro i j t
  have y := descend p (fun k ↦ a.not_ge (right_side p k)) (fun k ↦ b.not_ge (right_side p k))
    c i (-j) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left t)
  exact ⟨y.1,neg_eq_zero.mp y.2⟩

end
end A366724.Nettle
#print axioms A366724.Nettle.descend
#print axioms A366724.Nettle.free
end

/- NettleLine -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

def moved (d u a : ℤ) := Sable.shift a u d-d^2+29

def chord (d u a : ℤ) :=
  36*a^2+38*a*d+72*a*u+36*a+12*d^2+44*d*u+19*d+42*u^2+36*u-49

def slope3 (d u a : ℤ) := -(18*a+10*d+18*u+9)

theorem tangent (d u a : ℤ) :
    27*Sable.S d (Fork.M u d) (Sable.shift a u d)+d*(28*d^3-783*d)
     =d*slope3 d u a*(9*moved d u a-(261-8*d^2)) := by
  unfold moved slope3 Sable.S Sable.index Sable.B Sable.shift Fork.M Fork.Z
  ring

theorem chord_id (d u a : ℤ) :
    slope3 d u a^2-9*moved d u a-(261-8*d^2)=9*chord d u a := by
  unfold slope3 moved chord Sable.shift Fork.M Fork.Z;ring

theorem line {a : ℤ} (p : 480<d) (v : Sable.S d (Fork.M u d) (Sable.shift a u d)=d*z)
    (h : 9*moved d u a<261-8*d^2) :
    Yarrow.step (moved d u a) z (Yarrow.tx d) (-Yarrow.ty d)=chord d u a := by
  have e : 27*z+(28*d^3-783*d)=slope3 d u a*(9*moved d u a-(261-8*d^2)) := by
    have w := tangent d u a
    rw [v] at w
    apply mul_left_cancel₀ (show d≠0 by omega)
    linear_combination w
  have q : (moved d u a:ℚ) < Yarrow.tx d := by
    unfold Yarrow.tx
    rw [lt_div_iff₀ (by norm_num),mul_comm]; exact_mod_cast h
  have m : ((z:ℚ)- -Yarrow.ty d)/((moved d u a:ℚ)-Yarrow.tx d)=(slope3 d u a:ℚ)/3 := by
    rw [div_eq_iff (sub_ne_zero.mpr q.ne)]
    have t := congrArg (Int.cast (R:=ℚ)) e
    unfold Yarrow.tx Yarrow.ty
    push_cast at t ⊢
    linear_combination t/27
  unfold Yarrow.step
  rw [m]
  have t := congrArg (Int.cast (R:=ℚ)) (chord_id d u a)
  unfold Yarrow.tx
  push_cast at t ⊢
  linear_combination t/9

end
end A366724.Nettle
#print axioms A366724.Nettle.tangent
#print axioms A366724.Nettle.chord_id
#print axioms A366724.Nettle.line
end

/- NettleAligned -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine Yarrow
variable {d : ℤ} {x y z t : ℚ} {R S : (W d).Point}
variable {P : Base d}

theorem bounded (g : 480<d) (p : R≠0) {i j : ℤ}
    (w : 0<j) (f : coord R=(i:ℚ)/j) : ht R ≤ i+3*d^2*j := by
  obtain ⟨P,r,_,_⟩ := recover g p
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


def test (a u d : ℤ) := Twin d ∨ (Heavy d ∧ Preimage d (chord d u a))

theorem based {a u : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1) :
    test a u d := by
  by_cases y : Heavy d
  case neg => exact .inl (physical (good_of_not_heavy (by omega) y) i f)
  have d₀ : 0<d := by omega
  have m := Sable.equation f
  obtain ⟨z,b⟩ := Sable.div_d m
  obtain ⟨j,t⟩ := Hinge.surface m b d₀
  have v := positive_index (by omega) (by unfold Fork.M;positivity) m
  rw [t] at v
  let x := moved d u a
  have p : (z:ℚ)^2=rhs (d:ℚ) (x:ℚ) := by
    change z^2=rhs d x at j
    unfold rhs Hinge.a Hinge.b at j ⊢
    exact_mod_cast j
  let P := real_pt g p
  let T := real_pt g (fixed_on d)
  have n : P≠0 := Point.some_ne_zero _
  have q : T≠0 := Point.some_ne_zero _
  have e : 9*x<261-8*d^2 := by unfold J at v;unfold x moved;linarith only [v]
  have l : coord P < coord T := by
    change (x:ℚ) < ((261-8*d^2:ℤ):ℚ)/9
    rw [lt_div_iff₀ (by norm_num),mul_comm];exact_mod_cast e
  have w : coord T < 0 := by
    change ((261-8*d^2:ℤ):ℚ)/9 < 0
    rw [div_lt_iff₀ (by norm_num),zero_mul]
    exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) g.le 2])
  by_cases r : Half (P-T)
  · right
    have z₀ : P-T≠0 := sub_ne_zero.mpr (fun j ↦ l.ne (congrArg coord j))
    refine ⟨y,integral_preimage g z₀ r ?_⟩
    unfold P T
    rw [sub_eq_add_neg,real_negate]
    have nt : (-ty d)^2=rhs (d:ℚ) (tx d) := by rw [neg_sq];exact fixed_on d
    exact (real_addition g p nt l.ne).trans (line g b e)
  have k : ht P < 3*d^2 := by
    have t := bounded g n (i:=x) (j:=1) (by decide) (by norm_num;rfl)
    linarith only [t,e,pow_le_pow_left₀ (by decide) g.le 2]
  have h : ht T ≤ 261+19*d^2 := by
    have t := bounded g q (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [t]
  exact .inl ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,free g (l.trans w) w r⟩

theorem all_ratios {a u v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (p : Fork.AP a u v g) :
    480 < g*v ∧ test a (g*u) (g*v) := by
  have t := (general f i j k l p).1
  exact ⟨t,based t (mul_pos k i) (Sable.rescale p)⟩

end
end A366724.Nettle
#print axioms A366724.Nettle.bounded
#print axioms A366724.Nettle.based
#print axioms A366724.Nettle.all_ratios
end
