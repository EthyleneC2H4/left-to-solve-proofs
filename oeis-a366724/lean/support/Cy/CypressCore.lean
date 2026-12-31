import LupinAll

/- CypressReduction -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

def num (p : ℕ) (R : (W d).Point) := ((coord R).num:ZMod p)
def den (p : ℕ) (R : (W d).Point) := ((coord R).den:ZMod p)
def affineAt (p : ℕ) (R : (W d).Point) := R ≠ 0 ∧ den p R ≠ 0

theorem either [Fact p.Prime] (y : den p R=0) : num p R ≠ 0 := by
  obtain ⟨i,j,e⟩ := prim (coord R)
  have h := congrArg (Int.cast (R:=ZMod p)) e
  push_cast at h
  intro u
  change _ * num p R + _ * den p R = 1 at h
  simp [y,u] at h

theorem affine_sum [Fact p.Prime] (g : 480<d) (a : R≠0) (b : S≠0)
    (w : num p R * den p S ≠ num p S * den p R) :
    affineAt p (R+S) := by
  have h : coord R≠coord S := by
    intro h;apply w;unfold num den;rw [h]
  obtain ⟨x,y,u,rfl⟩ := real_affine g a
  obtain ⟨z,t,l,rfl⟩ := real_affine g b
  change x≠z at h
  have q := real_different_X g u l h
  obtain ⟨P,i,v₀,v₁⟩ := recover g a
  obtain ⟨I,j,k₀,k₁⟩ := recover g b
  obtain ⟨K,o,h₁,h₂⟩ := recover g q
  change P.X=x at i
  change I.X=z at j
  rw [real_addition g u l h] at o
  have w₀ : bot P I*K.u^2 - mid P I*K.u*K.v+Yarrow.top P I*K.v^2=0 :=
    quadratic (y:=y) (t:=t) (by rwa [i,j]) (by rwa [i]) (by rwa [j]) (by rwa [i,j])
  refine ⟨q,?_⟩
  intro f
  have m := congrArg (Int.cast (R:=ZMod p)) w₀
  unfold bot at m
  rw [v₀,v₁,k₀,k₁,h₁,h₂] at m
  push_cast at m
  have e := either f
  simp only [num,den] at w f e
  rw [f,mul_zero,zero_pow (by decide),mul_zero,sub_zero,add_zero] at m
  exact mul_ne_zero (pow_ne_zero 2 (sub_ne_zero.mpr w)) (pow_ne_zero 2 e) m

end
end A366724.Cypress
#print axioms A366724.Cypress.either
#print axioms A366724.Cypress.affine_sum
end

/- CypressPole -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

theorem translate_inf [Fact p.Prime] (g : 480<d)
    (x : affineAt p R) (y : ¬affineAt p S) :
    affineAt p (R+S) := by
  by_cases e : S=0
  · rwa [e,add_zero]
  have i : den p S=0 := Classical.byContradiction fun z ↦ y ⟨e,z⟩
  apply affine_sum g x.1 e
  rw [i,mul_zero]
  exact (mul_ne_zero (either i) x.2).symm

theorem opp (y : ¬affineAt p S) : ¬affineAt p (-S) := by
  rintro ⟨n,f⟩
  unfold den at f
  rw [coord_neg] at f
  exact y ⟨neg_ne_zero.mp n,f⟩

def kernel (p : ℕ) [Fact p.Prime] (g : 480<d) : AddSubgroup (W d).Point where
  carrier := {S | ¬affineAt p S}
  zero_mem' := fun h ↦ h.1 rfl
  neg_mem' := opp
  add_mem' := by
    intro R S x y h
    have e := translate_inf g h (opp y)
    rw [add_neg_cancel_right] at e
    exact x e

theorem fixed_inf (s : ¬3∣d) (h : coord T=tx d) : ¬affineAt 3 T := by
  rintro ⟨_,f⟩
  have a : 9*(coord T).num=(261-8*d^2)*(coord T).den := by
    have n : ((coord T).den:ℚ)≠0 := by exact_mod_cast (coord T).den_nz
    have b : ((coord T).num:ℚ)/(coord T).den=↑(261-8*d^2:ℤ)/9 :=
      (coord T).num_div_den.trans h
    have v := (div_eq_div_iff n (by norm_num : (9:ℚ) ≠ 0)).mp b
    rw [mul_comm] at v
    exact_mod_cast v
  have m := congrArg (Int.cast (R:=ZMod 3)) a
  push_cast at m
  have z : (261-8*(d:ZMod 3)^2)≠0 :=
    (show ∀ t : ZMod 3, t≠0 → 261-8*t^2≠0 by decide) _
      (mt (ZMod.intCast_zmod_eq_zero_iff_dvd d 3).mp s)
  rw [show (9:ZMod 3)=0 by decide,zero_mul] at m
  exact mul_ne_zero z f m.symm

end
end A366724.Cypress
#print axioms A366724.Cypress.translate_inf
#print axioms A366724.Cypress.opp
#print axioms A366724.Cypress.fixed_inf
end

/- CypressFinite -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

abbrev Z3 := ZMod 3

theorem code : ∀ d : Z3, d≠0 → ∀ x v : Z3, v ≠ 0 → ∀ u w : Z3,
    (w=0 → u≠0) →
    4*(x^3+a d*x*v^2+b d*v^3)*v*u=((x^2-a d*v^2)^2-8*b d*x*v^3)*w →
    w≠0 ∧ u/w=x/v+1 := by decide +kernel

def red (R : (W d).Point) := num 3 R/den 3 R

theorem finite_double (g : 480<d) (x : ¬3∣d) (q : affineAt 3 R) :
    affineAt 3 (R+R) ∧ red (R+R)=red R+1 := by
  have n : R+R ≠ 0 := fun t ↦ q.1 (real_no_two g t)
  obtain ⟨P,i,a₀,b₀⟩ := recover g q.1
  obtain ⟨I,j,c₀,d₀⟩ := recover g n
  have k := twice_base g q.1 i j
  rw [Double,a₀,b₀,c₀,d₀] at k
  have f := congrArg (Int.cast (R:=Z3)) k
  unfold N F a b at f
  push_cast at f
  have v : (d:Z3)≠0 := mt (ZMod.intCast_zmod_eq_zero_iff_dvd d 3).mp x
  obtain ⟨r,h⟩ := code _ v (num 3 R) _ q.2 (num 3 (R+R)) (den 3 (R+R)) either f
  exact ⟨⟨n,r⟩,h⟩

theorem finite_add (g : 480<d) (q : affineAt 3 R) (v : affineAt 3 S) (w : red R≠red S) :
    affineAt 3 (R+S) := affine_sum g q.1 v.1
      (mt (div_eq_div_iff q.2 v.2).mpr w)

theorem finite_three (g : 480<d) (x : ¬3∣d) (q : affineAt 3 R) :
    affineAt 3 ((3:ℤ) • R) := by
  obtain ⟨a,h⟩ := finite_double g x q
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul]
  exact finite_add g a q (by rw [h];simp)

theorem finite_five (g : 480<d) (x : ¬3∣d) (q : affineAt 3 R) :
    affineAt 3 ((5:ℤ) • R) := by
  obtain ⟨a,h⟩ := finite_double g x q
  obtain ⟨b,k⟩ := finite_double g x a
  rw [show (5:ℤ)=(1+1)+(1+1)+1 by decide,add_zsmul,add_zsmul,add_zsmul,one_zsmul]
  apply finite_add g b q
  rw [k,h]
  exact (show ∀ y : Z3, y+1+1≠y by decide) _

theorem reject (g : 480<d) (x : ¬3∣d) (q : R≠0)
    (a : coord R=(u:ℚ)) (b : coord T=tx d) (n : ℤ) :
    (15:ℤ) • R ≠ n • T := by
  have t : affineAt 3 R := ⟨q,by rw [den,a,Rat.den_intCast];decide⟩
  have i := finite_five g x (finite_three g x t)
  rw [← mul_zsmul,show (5:ℤ)*3=15 by decide] at i
  intro h
  rw [h] at i
  exact (kernel 3 g).zsmul_mem (x:=T) (fixed_inf x b) n i

end
end A366724.Cypress
#print axioms A366724.Cypress.code
#print axioms A366724.Cypress.finite_double
#print axioms A366724.Cypress.finite_add
#print axioms A366724.Cypress.finite_three
#print axioms A366724.Cypress.finite_five
#print axioms A366724.Cypress.reject
end

/- CypressLift -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

structure Lift (R : (W d).Point) (P : Base d) : Prop where
  nz : R≠0
  x : P.X=coord R
  top : P.u=(coord R).num
  low : P.v=(coord R).den

theorem lift (g : 480<d) (q : R≠0) : ∃ P : Base d, Lift R P := by
  obtain ⟨P,h⟩ := recover g q
  exact ⟨P,q,h.1,h.2.1,h.2.2⟩

def branch (r : ZMod p) (P : Base d) := (P.u:ZMod p)=r*P.v

theorem Lift.branch_at (e : Lift R P) (h : singular r R) : branch r P := by
  rw [branch,e.top,e.low,Int.cast_natCast]
  exact h.2

theorem Lift.ordinate (e : Lift R P) : rhs (d:ℚ) P.X*(P.v:ℚ)^3=(P.w:ℚ)^2 := by
  rw [e.x,← e.x,Base.X,homogeneous (u:=P.u) d P.vp,P.eqn,Int.cast_pow]

theorem cross (g : 480<d) (h : Lift R P) (i : Lift S I)
    (x : Lift (R+S) J₀) (y : Lift (R-S) K) :
    (P.u*I.v-I.u*P.v)^4*(J₀.u*K.v-K.u*J₀.v)^2 =
      (2*P.w*(2*I.w))^2*P.v*I.v*J₀.v^2*K.v^2 := by
  have t : coord R≠coord S := by
    intro a
    rcases Clover.same g h.nz i.nz a with l|l
    · exact y.nz (sub_eq_zero.mpr l)
    exact x.nz (by rw [l,neg_add_cancel])
  have m := (trace_id g h.nz i.nz t).2
  rw [← h.x,← i.x,← x.x,← y.x] at m
  have z (A : Base d) : A.X*A.v=A.u := div_mul_cancel₀ _ (by exact_mod_cast A.vp.ne')
  apply Int.cast_injective (α:=ℚ)
  push_cast
  rw [← z P,← z I,← z J₀,← z K,mul_pow (2*↑P.w:ℚ),mul_pow (2:ℚ) (↑P.w),
    mul_pow (2:ℚ) (↑I.w),← h.ordinate,← i.ordinate]
  linear_combination (P.v:ℚ)^4*I.v^4*J₀.v^2*K.v^2*m

end
end A366724.Cypress
#print axioms A366724.Cypress.lift
#print axioms A366724.Cypress.Lift.branch_at
#print axioms A366724.Cypress.Lift.ordinate
#print axioms A366724.Cypress.cross
end

/- CypressDepth -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem measure {n : ℕ} (g : 480<d)
    (h : Lift R P) (i : Lift S I) (a : singular r R) (b : singular r S)
    (c : singular r (R+S)) (f : singular r (R-S))
    (w : (p:ℤ)^n ∣ P.u*I.v-I.u*P.v) :
    (p:ℤ)^(2*n+1) ∣ 2*P.w*(2*I.w) := by
  obtain ⟨J₀,e⟩ := lift g c.1
  obtain ⟨K,y⟩ := lift g f.1
  have x := cross g h i e y
  have t := det_dvd (e.branch_at c) (y.branch_at f)
  have v : (p:ℤ)^(4*n+2) ∣ (2*P.w*(2*I.w))^2*P.v*I.v*J₀.v^2*K.v^2 := by
    rw [← x,pow_add,mul_comm 4 n,pow_mul]
    exact mul_dvd_mul (pow_dvd_pow_of_dvd w _) (pow_dvd_pow_of_dvd t _)
  have s := (cop_den (h.branch_at a)).pow_left.dvd_of_dvd_mul_right
    ((cop_den (i.branch_at b)).pow_left.dvd_of_dvd_mul_right
      ((cop_den (e.branch_at c)).pow_left.pow_right.dvd_of_dvd_mul_right
        ((cop_den (y.branch_at f)).pow_left.pow_right.dvd_of_dvd_mul_right v)))
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  rw [← pow_mul,show (2*n+1)*2=4*n+2 by omega]
  exact s

theorem depth (g : 480<d)
    (h : Lift R P) (i : Lift S I) (a : singular r R) (b : singular r S)
    (c : singular r (R+S)) (f : singular r (R-S)) :
    (p:ℤ)^2∣2*P.w ∨ (p:ℤ)^2∣2*I.w := by
  have t := det_dvd (h.branch_at a) (i.branch_at b)
  have y := measure (n:=1) g h i a b c f (by rwa [pow_one])
  exact split_cube (Int.prime_iff_natAbs_prime.mpr (by rw [Int.natAbs_natCast];exact Fact.out)) y

omit [Fact p.Prime] in
theorem split_five {a b q : ℤ} (g : Prime q) (e : q^5 ∣ a*b)
    (u : q^2∣a) (v : q^2∣b) : q^3∣a ∨ q^3∣b := by
  obtain ⟨x,rfl⟩ := u
  obtain ⟨y,rfl⟩ := v
  rw [mul_mul_mul_comm,← pow_add,show q^5=q^(2+2)*q by ring] at e
  rcases g.dvd_mul.mp (Int.dvd_of_mul_dvd_mul_left (pow_ne_zero _ g.ne_zero) e) with h|h
  · left;rw [show q^3=q^2*q by ring];exact mul_dvd_mul_left _ h
  right;rw [show q^3=q^2*q by ring];exact mul_dvd_mul_left _ h

end
end A366724.Cypress
#print axioms A366724.Cypress.measure
#print axioms A366724.Cypress.depth
#print axioms A366724.Cypress.split_five
end

/- CypressZero -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

def Seventh (d : ℤ) := ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^7∣Clover.form d

theorem ip (p : ℕ) [Fact p.Prime] : Prime (p:ℤ) :=
  Int.prime_iff_natAbs_prime.mpr (by rw [Int.natAbs_natCast];exact Fact.out)

omit [Fact p.Prime] in
theorem at_power {q : ℕ} (e : Double I P) (z : IsCoprime (p:ℤ) I.v)
    (w : (p:ℤ)^q ∣ 2*P.w) : (p:ℤ)^q ∣ overlap P := by
  have l : (p:ℤ)^q ∣ L d P.u P.v := by
    apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    apply z.pow_left.pow_left.dvd_of_dvd_mul_right
    rw [double_derivative e]
    exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd w _) _
  unfold overlap
  rw [← Nat.cast_pow,Int.natCast_dvd_natCast]
  exact Int.dvd_gcd (by rwa [Nat.cast_pow]) (by rwa [Nat.cast_pow])

theorem strip (x : ¬ram p d) (j : (p:ℤ)^7 ∣ total d) : Seventh d := by
  have h : p.Prime := Fact.out
  obtain ⟨a,e⟩ := regular_p h x
  unfold total at j
  rw [mul_assoc (16*d^2)] at j
  exact ⟨p,h,a,e.pow_left.dvd_of_dvd_mul_left j⟩

theorem third_depth (x : ¬ram p d) (l : Local d k)
    (t : (p:ℤ)^3∣k) : Seventh d := by
  apply strip x
  have u := l.2 p Fact.out ((dvd_pow_self _ (by decide : (3:ℕ)≠0)).trans t) x
  rw [show (p:ℤ)^7=p*((p:ℤ)^3)^2 by ring]
  exact (mul_dvd_mul_left _ (pow_dvd_pow_of_dvd t 2)).trans u

theorem zero_depth (x : ¬ram p d) (a : branch (0:ZMod p) P) (b : branch (0:ZMod p) I)
    (h : Double I P) (w : (p:ℤ)^2 ∣ 2*P.w) : Seventh d := by
  have u : (p:ℤ) ∣ P.u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    (by rw [show (P.u:ZMod p)=0*P.v from a,zero_mul])
  have v : (p:ℤ) ∣ I.u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    (by rw [show (I.u:ZMod p)=0*I.v from b,zero_mul])
  have k : (p:ℤ)^2 ∣ L d P.u P.v := (second_factor h b w).trans (Int.gcd_dvd_right _ _)
  have l : (p:ℤ)^5 ∣ L d P.u P.v^2 := by
    apply (cop_den b).pow_left.dvd_of_dvd_mul_right
    rw [double_derivative h,show (p:ℤ)^5=((p:ℤ)^2)^2*p by ring]
    exact mul_dvd_mul (pow_dvd_pow_of_dvd w 2)
      (dvd_add (dvd_mul_of_dvd_right v _) (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right u _) _))
  have q : (p:ℤ)^4 ∣ 4*F d P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring,show (p:ℤ)^4=((p:ℤ)^2)^2 by ring]
    exact pow_dvd_pow_of_dvd w _
  have t : (p:ℤ)^3 ∣ F d P.u P.v := by
    have c : IsCoprime (p:ℤ) 2 :=
      (ip p).coprime_iff_not_dvd.mpr (mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
        (by push_cast;exact (nonzero x).1))
    exact (pow_dvd_pow _ (by decide : 3≤4)).trans
      ((c.pow_right (n:=2)).pow_left.dvd_of_dvd_mul_left q)
  apply strip x
  apply ((cop_den a).pow_left.pow_right (n:=6)).dvd_of_dvd_mul_right
  unfold total
  rw [disc_id d P.u P.v]
  apply dvd_sub
  · rw [show (p:ℤ)^7=(p:ℤ)^2*p^5 by ring]
    exact mul_dvd_mul (dvd_mul_of_dvd_right
      (dvd_sub (dvd_mul_of_dvd_right k _) (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd u 2) _)) _) l
  rw [show (p:ℤ)^7=(p:ℤ)^3*p^4 by ring]
  refine mul_dvd_mul (dvd_add (dvd_sub (dvd_mul_of_dvd_right t _) ?_)
      (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd u 3) _)) q
  rw [show (p:ℤ)^3=(p:ℤ)*p^2 by ring]
  exact mul_dvd_mul (dvd_mul_of_dvd_right u _) k

end
end A366724.Cypress
#print axioms A366724.Cypress.ip
#print axioms A366724.Cypress.at_power
#print axioms A366724.Cypress.strip
#print axioms A366724.Cypress.third_depth
#print axioms A366724.Cypress.zero_depth
end

/- CypressPair -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem close (x : ¬ram p d) (s : r≠0)
    (a : branch r P) (b : branch r I)
    (u : (p:ℤ)^2 ∣ L d P.u P.v) (v : (p:ℤ)^2 ∣ L d I.u I.v) :
    (p:ℤ)^2 ∣ P.u*I.v-I.u*P.v := by
  obtain ⟨f,g,_⟩ := nonzero x
  have k : (↑(3*(P.u*I.v+I.u*P.v):ℤ):ZMod p)≠0 := by
    unfold branch at a b
    push_cast
    rw [a,b,show r*P.v*I.v+r*I.v*P.v=2*r*P.v*I.v by ring]
    exact mul_ne_zero g (mul_ne_zero (mul_ne_zero (mul_ne_zero f s)
      (coord_nonzero P.cop a)) (coord_nonzero I.cop b))
  have t := (ip p).coprime_iff_not_dvd.mpr
    (mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr k)
  apply t.pow_left.dvd_of_dvd_mul_left
  rw [show 3*(P.u*I.v+I.u*P.v)*(P.u*I.v-I.u*P.v) =
    L d P.u P.v*I.v^2-L d I.u I.v*P.v^2 by unfold L;ring]
  exact dvd_sub (dvd_mul_of_dvd_left u _) (dvd_mul_of_dvd_left v _)

theorem end_at (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (e : R∈lane T) (h : Lift R P) (a : singular r (R+R))
    (w : (p:ℤ)^3∣2*P.w) : Seventh d := by
  obtain ⟨I,i⟩ := lift g a.1
  have f := twice_base g h.nz h.x i.x
  exact third_depth x (local_bound g t e h.nz h.top h.low f i.top i.low)
    (at_power f (cop_den (i.branch_at a)) w)

theorem paired (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (e : R∈lane T) (v : S∈lane T) (h : Lift R P) (i : Lift S I)
    (a : singular r R) (b : singular r S)
    (j : singular r (R+R)) (w : singular r (S+S))
    (c : singular r (R+S)) (f : singular r (R-S))
    (u : (p:ℤ)^2∣2*P.w) (l : (p:ℤ)^2∣2*I.w) : Seventh d := by
  obtain ⟨U,m⟩ := lift g j.1
  have o := twice_base g h.nz h.x m.x
  by_cases z : r=0
  · subst r
    exact zero_depth x (h.branch_at a) (m.branch_at j) o u
  obtain ⟨V,n⟩ := lift g w.1
  have p₁ := (second_factor o (m.branch_at j) u).trans (Int.gcd_dvd_right _ _)
  have p₂ := (second_factor (twice_base g i.nz i.x n.x) (n.branch_at w) l).trans
    (Int.gcd_dvd_right _ _)
  have k := close x z (h.branch_at a) (i.branch_at b) p₁ p₂
  have q := measure g h i a b c f k
  exact (split_five (ip p) q u l).elim (end_at g t x e h j) (end_at g t x v i w)

end
end A366724.Cypress
#print axioms A366724.Cypress.close
#print axioms A366724.Cypress.end_at
#print axioms A366724.Cypress.paired
end

/- CypressTriangle -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem triangle (g : 480<d) (t : coord T=tx d) (a : ¬ram p d)
    (e : R∈lane T) (c : Node d r) (z : singular r ((15:ℤ) • R)) : Seventh d := by
  have y := fixed_away c a t
  have r₁ : singular r R := Classical.byContradiction (fun x ↦ c.mul_away g x 15 z)
  have r₃ : singular r (R+R+R) := by
    apply Classical.byContradiction
    intro x
    apply c.mul_away g x 5
    rwa [show (5:ℤ) • (R+R+R)=(15:ℤ) • R by abel]
  have r₅ : singular r (R+R+R+(R+R)) := by
    apply Classical.byContradiction
    intro x
    apply c.mul_away g x 3
    rwa [show (3:ℤ) • (R+R+R+(R+R))=(15:ℤ) • R by abel]
  have e₂ := (lane T).add_mem e e
  have e₃ := (lane T).add_mem e₂ e
  have r₂ := must_double g c y e r₁
  have r₄ := must_double g c y e₂ r₂
  have r₆ := must_double g c y e₃ r₃
  have f₂₁ : singular r (R+R-R) := by rwa [add_sub_cancel_right]
  have f₃₁ : singular r (R+R+R-R) := by rwa [add_sub_cancel_right]
  have f₃₂ : singular r (R+R+R-(R+R)) := by rwa [add_sub_cancel_left]
  have s₃₁ : singular r (R+R+R+R) := by rwa [add_assoc (R+R)]
  obtain ⟨P,h⟩ := lift g r₁.1
  obtain ⟨I,i⟩ := lift g r₂.1
  obtain ⟨J₀,j⟩ := lift g r₃.1
  by_cases v : (p:ℤ)^2∣2*P.w
  · rcases depth g j i r₃ r₂ r₅ f₃₂ with u|u
    · exact paired g t a e₃ e j h r₃ r₁ r₆ r₂ s₃₁ f₃₁ u v
    exact paired g t a e₂ e i h r₂ r₁ r₄ r₂ r₃ f₂₁ u v
  exact paired g t a e₃ e₂ j i r₃ r₂ r₆ r₄ r₅ f₃₂
    ((depth g j h r₃ r₁ s₃₁ f₃₁).resolve_right v)
    ((depth g i h r₂ r₁ r₃ f₂₁).resolve_right v)

end
end A366724.Cypress
#print axioms A366724.Cypress.triangle
end

/- CypressBand -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

def band (T : (W d).Point) : AddSubgroup (W d).Point where
  carrier := {R | ∃ S ∈ lane T, ∃ n : ℤ, R=n • T+(15:ℤ) • S}
  zero_mem' := ⟨0,(lane T).zero_mem,0,by rw [zsmul_zero,zero_zsmul,zero_add]⟩
  add_mem' := by
    rintro _ _ ⟨P,p,m,rfl⟩ ⟨Q,q,n,rfl⟩
    exact ⟨P+Q,(lane T).add_mem p q,m+n,by rw [add_zsmul,zsmul_add];abel⟩
  neg_mem' := by
    rintro _ ⟨P,p,m,rfl⟩
    exact ⟨-P,(lane T).neg_mem p,-m,by rw [neg_zsmul,zsmul_neg];abel⟩

theorem times (p : R∈lane T) : (15:ℤ) • R ∈ band T := ⟨R,p,0,by simp⟩
theorem base_mem (T : (W d).Point) : T ∈ band T :=
  ⟨0,(lane T).zero_mem,1,by rw [zsmul_zero,one_zsmul,add_zero]⟩

theorem contained (p : R ∈ band T) : R ∈ lane T := by
  obtain ⟨S,s,n,rfl⟩ := p
  exact (lane T).add_mem ((lane T).zsmul_mem (Clover.start T) n) ((lane T).zsmul_mem s _)

def Actual (d k : ℤ) := ∃ T R : (W d).Point, ∃ P : Base d,
    coord T=tx d ∧ R ∈ band T ∧ R≠0 ∧ P.u=(coord R).num ∧
    P.v=(coord R).den ∧ P.X=coord R ∧ k=overlap P

theorem actual_relevant (x : Actual d k) : Relevant d k := by
  obtain ⟨T,R,P,t,m,n,q,w,v,rfl⟩ := x
  exact ⟨T,R,P,t,contained m,n,q,w,v,rfl⟩

theorem special (g : 480<d) (s : ¬Seventh d)
    (x : Actual d k) (q : p.Prime) (l : (p:ℤ)∣k) : ram p d := by
  obtain ⟨T,R,P,t,⟨Y,v,n,rfl⟩,b,e,f,_,rfl⟩ := x
  by_contra a
  have : Fact p.Prime := ⟨q⟩
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr l
  obtain ⟨i,j⟩ := common P (nonzero a).1 z
  obtain ⟨root,c,w⟩ := make_node P i j
  rw [e,f,Int.cast_natCast] at w
  apply s
  apply triangle g t a v c
  exact Classical.byContradiction (fun u ↦ c.away g (c.mul_away g (fixed_away c a t) n) u ⟨b,w⟩)

end
end A366724.Cypress
#print axioms A366724.Cypress.times
#print axioms A366724.Cypress.base_mem
#print axioms A366724.Cypress.contained
#print axioms A366724.Cypress.actual_relevant
#print axioms A366724.Cypress.special
end

/- CypressBudget -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

structure Budget (d B : ℤ) : Prop where
  pos : 4≤B
  top : B≤d^6
  cube : B^3 ≤ d^16
  small : ∀ k : ℤ, Actual d k → 128*k^2 ≤ B

def high (d : ℤ) := ∃ k : ℤ, Actual d k ∧ d^16 < (128*k^2)^3

theorem int_thin_of_not_deep (g : 480<d) (h : ¬high d) : ∃ H, Budget d H := by
  let F : ℕ → Prop := fun n ↦ (n:ℤ)^3 ≤ d^16
  let _ : DecidablePred F := fun _ ↦ inferInstanceAs (Decidable (_ ≤ (d:ℤ)^16))
  let b := (d^6).toNat
  have w : (b:ℤ)=d^6 := Int.toNat_of_nonneg (by positivity)
  have t : (4:ℕ)≤b := by
    have e := pow_le_pow_left₀ (by decide) g.le 6
    omega
  have e : F 4 := by
    unfold F
    norm_num
    linarith only [pow_le_pow_left₀ (by decide) g.le 16]
  let B := Nat.findGreatest F b
  have v : 4≤B := Nat.le_findGreatest t e
  have u : B ≤ b := Nat.findGreatest_le _
  refine ⟨B,by omega,by omega,Nat.findGreatest_spec t e,?_⟩
  intro k y
  have c : (128*k^2)^3 ≤ d^16 := le_of_not_gt (fun j ↦ h ⟨k,y,j⟩)
  have f : 128*k^2 ≤ d^6 := by
    apply (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 3≠0)).mp
    rw [← pow_mul]
    exact c.trans (pow_le_pow_right₀ (by omega) (by decide))
  have l : (128*k^2).toNat ≤ b := by omega
  have q : F (128*k^2).toNat := by
    unfold F
    rwa [Int.toNat_of_nonneg (by positivity)]
  have m : (128*k^2).toNat ≤ B := Nat.le_findGreatest l q
  omega

theorem take_weight (h : 480<d) (t : high d) : ∃ j k : ℤ, Actual d k ∧ j∣k ∧ Weight d j := by
  obtain ⟨k,r,l⟩ := t
  obtain ⟨w,y⟩ := (actual_relevant r).original h
  have dp : 0<d := by omega
  let g : ℤ := Int.gcd (4*d) k
  have gp : 0 < g := by
    unfold g
    exact_mod_cast Int.gcd_pos_of_ne_zero_left k (show 4*d≠0 by positivity)
  obtain ⟨i,j,a,e,f⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left k
    (show 4*d≠0 by positivity))
  change 4*d=i*g at e
  change k=j*g at f
  have b : g ≤ 4*d := Int.le_of_dvd (by positivity) (Int.gcd_dvd_left _ _)
  have c := (Int.isCoprime_iff_gcd_eq_one.mpr a).symm
  have u : i^2*Clover.form d*g^2=total d := by
    rw [show i^2*Clover.form d*g^2=(i*g)^2*Clover.form d by ring,← e]
    unfold Clover.form total;ring
  refine ⟨j,k,r,⟨g,f⟩,?_,?_,?_⟩
  · apply c.pow_left.pow_right.dvd_of_dvd_mul_left (y:=i^2)
    apply (mul_dvd_mul_iff_right (pow_ne_zero 2 gp.ne')).mp
    rw [← mul_pow,← f,u]
    exact w
  · apply lt_of_mul_lt_mul_right _ (show 0≤d^6 by positivity)
    rw [f,mul_pow j] at l
    have r := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ gp.le b 2)
      (sq_nonneg j)
    linarith only [l,pow_le_pow_left₀ (by positivity) r 3]
  intro p q v s
  have m : (p:ℤ)*j^2 ∣ j^3 := by rw [show j^3=j*j^2 by ring];exact mul_dvd_mul_right v _
  apply (c.pow_left.of_isCoprime_of_dvd_left m).pow_right.dvd_of_dvd_mul_left (y:=i^2)
  apply (mul_dvd_mul_iff_right (pow_ne_zero 2 gp.ne')).mp
  rw [mul_assoc (p:ℤ),← mul_pow,← f,u]
  exact y p q (by rw [f];exact dvd_mul_of_dvd_left v _) s

end
end A366724.Cypress
#print axioms A366724.Cypress.int_thin_of_not_deep
#print axioms A366724.Cypress.take_weight
end
