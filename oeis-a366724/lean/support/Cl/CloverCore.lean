import SorrelAll

/- CloverGroup -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def lane (T : (W d).Point) : AddSubgroup (W d).Point where
  carrier := {R | ∃ m n : ℤ, Odd m ∧ m • R=n • T}
  zero_mem' := ⟨1,0,odd_one,by simp⟩
  neg_mem' := by
    rintro _ ⟨m,n,h,e⟩
    exact ⟨m,-n,h,by rw [zsmul_neg,e,neg_zsmul]⟩
  add_mem' := by
    rintro R S ⟨m,n,h,e⟩ ⟨a,b,q,j⟩
    refine ⟨m*a,a*n+m*b,h.mul q,?_⟩
    rw [zsmul_add,add_zsmul,show (m*a) • R=a • (m • R) by rw [← mul_zsmul,mul_comm],
      mul_zsmul,e,j,mul_zsmul,mul_zsmul]

theorem start (T : (W d).Point) : T ∈ lane T := by
  exact ⟨1,1,odd_one,rfl⟩

theorem must_double [Fact p.Prime] (g : 480<d) (a : Node d r)
    (e : ¬ singular r T) (v : R ∈ lane T) (h : singular r R) : singular r (R+R) := by
  obtain ⟨m,n,⟨i,w⟩,z⟩ := v
  by_contra b
  have k := a.odd g h b i
  rw [two_mul] at w
  rw [← w,z] at k
  exact a.mul_away g e n k

theorem outside (g : 480<d) (a : coord T<0) (z : R ∉ lane T)
    (m n : ℤ) (h : m • R=n • T) : m=0 ∧ n=0 := by
  suffices y : ∀ k : ℕ, ∀ i j : ℤ, i.natAbs+j.natAbs≤k → i • R=j • T → i=0 ∧ j=0 from
    y _ m n le_rfl h
  intro k
  induction k with
  | zero => intro i j u _;omega
  | succ k ih =>
    intro i j v t
    obtain ⟨u,rfl|rfl⟩ := parity i
    · obtain ⟨l,rfl|rfl⟩ := parity j
      · rw [add_zsmul,add_zsmul] at t
        have w : u • R-l • T=0 := real_no_two g (by
          rw [show u • R-l • T+(u • R-l • T)=(u • R+u • R)-(l • T+l • T) by abel,
            t,sub_self])
        obtain ⟨f,h⟩ := ih u l (by omega) (sub_eq_zero.mp w)
        omega
      rw [add_zsmul,add_zsmul,add_zsmul,one_zsmul] at t
      apply (a.not_ge (right_side g ?_)).elim
      refine ⟨u • R-l • T,?_⟩
      rw [show u • R-l • T+(u • R-l • T)=(u • R+u • R)-(l • T+l • T) by abel,t]
      abel
    exact (z ⟨u+u+1,j,⟨u,by ring⟩,t⟩).elim

end
end A366724.Clover
#print axioms A366724.Clover.start
#print axioms A366724.Clover.must_double
#print axioms A366724.Clover.outside
end

/- CloverSection -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

def bad : ℤ := 1327347569025

def ram (p : ℕ) (d : ℤ) := (p:ℤ)∣6*d ∨ ((p:ℤ)∣bad ∧ (p:ℤ)∣29*d-72576)

theorem nonzero (h : ¬ram p d) :
    (2:ZMod p)≠0 ∧ (3:ZMod p)≠0 ∧ (d:ZMod p)≠0 := by
  have a : (↑(6*d:ℤ):ZMod p)≠0 := mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    (fun i ↦ h (.inl i))
  push_cast at a
  rw [show (6:ZMod p)=2*3 by ring] at a
  have b := left_ne_zero_of_mul a
  exact ⟨left_ne_zero_of_mul b,right_ne_zero_of_mul b,right_ne_zero_of_mul a⟩

theorem point_coord (h : along r (tx d)) :
    (261-8*(d:ZMod p)^2)=9*r := by
  let x := tx d
  have e : (9:ℤ)*x.num=(261-8*d^2)*(x.den:ℤ) := by
    have t : (x.num:ℚ)/x.den=↑(261-8*d^2:ℤ)/9 := x.num_div_den
    have n : (x.den:ℚ)≠0 := by exact_mod_cast x.den_nz
    have z := (div_eq_div_iff n (by decide : (9:ℚ)≠0)).mp t
    rw [mul_comm] at z
    exact_mod_cast z
  have j := congrArg (Int.cast (R:=ZMod p)) e
  push_cast at j
  have t : (x.num:ZMod p)=r*(x.den:ZMod p) := h
  have k := coord_nonzero (prim x) (r:=r) (by rw [Int.cast_natCast];exact t)
  rw [Int.cast_natCast] at k
  rw [t,← mul_assoc] at j
  exact mul_right_cancel₀ k j.symm

theorem fixed_away (e : Node d r) (h : ¬ram p d) (t : coord T=tx d) :
    ¬ singular r T := by
  intro y
  obtain ⟨u,c,g⟩ := nonzero h
  have x := point_coord (t ▸ y.2 : along r (tx d))
  have m : a (d:ZMod p)= -3*r^2 := by
    have i := e.one
    unfold a at i ⊢;push_cast at i;exact i
  have n : b (d:ZMod p)=2*r^3 := by
    have i := e.two
    unfold b at i ⊢;push_cast at i;exact i
  have w := section_T (d:ZMod p)
  rw [x,m,n] at w
  have k : (28*(d:ZMod p)^2-783)=0 := by
    apply mul_left_cancel₀ g
    rw [mul_zero]
    apply eq_zero_of_pow_eq_zero (n:=2)
    linear_combination w
  have l : 10*(d:ZMod p)^3-261*d-46656 = 0 := by
    apply mul_left_cancel₀ (mul_ne_zero c g)
    unfold a at m
    linear_combination 81*m+3*((261-8*(d:ZMod p)^2)+9*r)*x
  apply h
  right
  constructor
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd bad p).mp
    unfold bad
    push_cast
    linear_combination (4060*(d:ZMod p)^2+10160640*d+7569)*k -
      (11368*(d:ZMod p)+28449792)*l
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
  push_cast
  apply mul_left_cancel₀ (mul_ne_zero u (pow_ne_zero 2 c))
  linear_combination 28*l-10*(d:ZMod p)*k

end
end A366724.Clover
#print axioms A366724.Clover.nonzero
#print axioms A366724.Clover.point_coord
#print axioms A366724.Clover.fixed_away
end

/- CloverNode -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem cast_of_dvd (y : u ∣ v) (z : (u:ZMod p)=0) : (v:ZMod p)=0 := by
  obtain ⟨b,rfl⟩ := y
  rw [Int.cast_mul,z,zero_mul]

theorem common (P : Base d) (n : (2:ZMod p)≠0) (k : (overlap P:ZMod p)=0) :
    (↑(F d P.u P.v):ZMod p)=0 ∧ (↑(L d P.u P.v):ZMod p)=0 := by
  refine ⟨?_,cast_of_dvd (Int.gcd_dvd_right _ _) k⟩
  have t : (↑(2*P.w:ℤ):ZMod p)=0 := cast_of_dvd (Int.gcd_dvd_left _ _) k
  rw [Int.cast_mul,Int.cast_ofNat] at t
  rw [P.eqn,Int.cast_pow,(mul_eq_zero.mp t).resolve_left n]
  exact zero_pow (by decide)

theorem make_node (P : Base d)
    (i : (↑(F d P.u P.v):ZMod p)=0) (j : (↑(L d P.u P.v):ZMod p)=0) :
    ∃ r : ZMod p, Node d r ∧ (P.u:ZMod p)=r*P.v := by
  unfold F at i
  unfold L at j
  push_cast at i j
  have v : (P.v:ZMod p)≠0 := by
    intro h
    have y : (P.u:ZMod p)=0 := by
      apply eq_zero_of_pow_eq_zero (n:=3)
      simpa [h] using i
    exact coord_nonzero P.cop (r:=0) (by rw [y,zero_mul]) h
  let r := (P.u:ZMod p)/P.v
  have h : (P.u:ZMod p)=r*P.v := (div_mul_cancel₀ _ v).symm
  refine ⟨r,⟨?_,?_⟩,h⟩
  · rw [h] at j
    apply mul_right_cancel₀ (pow_ne_zero 2 v)
    linear_combination j
  rw [h] at i j
  apply mul_right_cancel₀ (pow_ne_zero 3 v)
  linear_combination i-r*(P.v:ZMod p)*j

end
end A366724.Clover
#print axioms A366724.Clover.cast_of_dvd
#print axioms A366724.Clover.common
#print axioms A366724.Clover.make_node
end

/- CloverExtra -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def total (d : ℤ) := 16*d^2*Hinge.Q d*Hinge.G d

theorem alternate (d u v : ℤ) :
    total d*v^6 = (36*u^2-16*L d u v)*N d u v+
      (22*u*L d u v-36*u^3-27*F d u v)*(4*F d u v) := by
  unfold total
  rw [disc_id d u v,derivative d u v]
  ring

theorem strip (P I : Base d) (q : Double I P) (z : k ≠ 0)
    (a : total d = k^2*j) (b : N d P.u P.v=k^2*m) (c : 4*F d P.u P.v=k^2*n) :
    n*P.v*I.u=m*I.v ∧
    j*P.v^6=(36*P.u^2-16*L d P.u P.v)*m+
      (22*P.u*L d P.u P.v-36*P.u^3-27*F d P.u P.v)*n := by
  constructor
  · unfold Double at q
    rw [b,c] at q
    apply mul_left_cancel₀ (pow_ne_zero 2 z)
    linear_combination q
  have t := alternate d P.u P.v
  rw [a,b,c] at t
  apply mul_left_cancel₀ (pow_ne_zero 2 z)
  linear_combination t

theorem inside_extra [Fact p.Prime] (q : Double I P) (z : k ≠ 0)
    (a : total d = k^2*j) (b : N d P.u P.v=k^2*m) (c : 4*F d P.u P.v=k^2*n)
    (s : (P.u:ZMod p)=r*P.v) (t : (I.u:ZMod p)=r*I.v)
    (f : (↑(F d P.u P.v):ZMod p)=0) (l : (↑(L d P.u P.v):ZMod p)=0) :
    (j:ZMod p)=0 := by
  obtain ⟨v,w⟩ := strip P I q z a b c
  have i := congrArg (Int.cast (R:=ZMod p)) v
  have y := congrArg (Int.cast (R:=ZMod p)) w
  push_cast at i y
  rw [t] at i
  have x : (m:ZMod p)=n*(P.u:ZMod p) := by
    apply mul_right_cancel₀ (coord_nonzero I.cop t)
    rw [s]
    linear_combination -i
  apply mul_right_cancel₀ (pow_ne_zero 6 (coord_nonzero P.cop s))
  rw [x,l,f] at y
  linear_combination y

end
end A366724.Clover
#print axioms A366724.Clover.alternate
#print axioms A366724.Clover.strip
#print axioms A366724.Clover.inside_extra
end

/- CloverLocal -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def Local (d k : ℤ) := k^2 ∣ total d ∧ ∀ p : ℕ, p.Prime → (p:ℤ) ∣ k →
    ¬ram p d → (p:ℤ)*k^2 ∣ total d

theorem local_bound (h : 480<d) (t : coord T=tx d) (v : R ∈ lane T) (b : R≠0)
    (e : P.u=(coord R).num) (f : P.v=(coord R).den) (q : Double I P)
    (i : I.u=(coord (R+R)).num) (j : I.v=(coord (R+R)).den) :
    Local d (overlap P) := by
  obtain ⟨g,y⟩ := P.disjoint
  refine ⟨g,?_⟩
  intro p r m a
  have : Fact p.Prime := ⟨r⟩
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr m
  obtain ⟨s,l⟩ := common P (nonzero a).1 z
  obtain ⟨root,c,w⟩ := make_node P s l
  have x : singular root R := by
    refine ⟨b,?_⟩
    rw [e,f,Int.cast_natCast] at w
    exact w
  have k : (I.u:ZMod p)=root*I.v := by
    rw [i,j,Int.cast_natCast]
    exact (must_double h c (fixed_away c a t) v x).2
  have k₀ : overlap P ≠ 0 := by
    intro o
    have n := P.Npos
    rw [o,zero_pow (by decide),zero_dvd_iff] at y
    exact n.ne' y
  have v₀ : overlap P^2 ∣ 4*F d P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring]
    exact pow_dvd_pow_of_dvd (Int.gcd_dvd_left _ _) 2
  obtain ⟨a₀,g₀⟩ := (show overlap P^2 ∣ total d from g)
  obtain ⟨a₁,g₁⟩ := y
  obtain ⟨a₂,g₂⟩ := v₀
  have zz := inside_extra q k₀ g₀ g₁ g₂ w k s l
  have d₀ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp zz
  rw [g₀,mul_comm (p:ℤ)]
  exact mul_dvd_mul_left _ d₀

structure Thin (d B : ℤ) : Prop where
  pos : 4≤B
  top : B≤d^6
  cube : B^3 ≤ d^16
  small : ∀ k : ℤ, Local d k → 128*k^2 ≤ B

end
end A366724.Clover
#print axioms A366724.Clover.local_bound
end

/- CloverSize -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem coeff (h : 480<d) :
    -2*d^4 ≤ a d ∧ 100*a d ≤ -199*d^4 ∧
    0 ≤ b d ∧ 1000*b d ≤ d^6 := by
  obtain ⟨i,hi,rfl⟩ := show ∃ i : ℤ, 0 ≤ i ∧ d=481+i from ⟨d-481,by omega,by omega⟩
  unfold a b
  refine ⟨?_,?_,?_,?_⟩ <;> apply sub_nonneg.mp <;> ring_nf <;> positivity

theorem lower (h : 480<d) (P : Base d) : 3*d^2 ≤ 2*P.mass := by
  have m := P.vp
  have t : 0<d := by omega
  have i : 3*d^2*P.v < 2*P.mass := by
    by_contra! z
    have j : 3*d^2*P.v ≤ -2*P.u := by unfold Base.mass at z;linarith only [z]
    have n : 0 ≤ -P.u := by linarith only [j,show 0<d^2*P.v by positivity]
    obtain ⟨r,_,_,b⟩ := coeff h
    have f := P.good
    unfold F at f
    linarith only [f,mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) j 2) n,
      mul_le_mul_of_nonneg_right r (mul_nonneg n (sq_nonneg P.v)),
      mul_le_mul_of_nonneg_right j (by positivity : 0≤d^4*P.v^2),
      mul_le_mul_of_nonneg_right b (by positivity : 0≤P.v^3),show 0<d^6*P.v^3 by positivity]
  exact (le_mul_of_one_le_right (by positivity) (show 1≤P.v by omega)).trans i.le

theorem numerator (h : 480<d) (p : 0<v) :
    121*(u^2+2*d^4*v^2)^2 ≤ 125*N d u v := by
  obtain ⟨_,e,j,t⟩ := coeff h
  have z : 199*(u^2+2*d^4*v^2) ≤ 200*(u^2-a d*v^2) := by
    linarith only [mul_le_mul_of_nonneg_right e (sq_nonneg v),sq_nonneg u]
  have g : 1000*b d*u*v^3 ≤ (u^2+2*d^4*v^2)^2 := by
    by_cases w : u ≤ 0
    · exact le_trans (mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (by positivity) w) (by positivity)) (sq_nonneg _)
    have up : 0<u := by omega
    linarith only [mul_le_mul_of_nonneg_right t (by positivity : 0 ≤ u*v^3),
      sq_nonneg (u*d^2*v-d^4*v^2),sq_nonneg (u*d^2*v),sq_nonneg (u^2),sq_nonneg (d^4*v^2)]
  unfold N
  linarith only [g,pow_le_pow_left₀ (by positivity) z 2,sq_nonneg (u^2+2*d^4*v^2)]

theorem fourth (h : 480<d) (P : Base d) : P.mass^4 ≤ 32*N d P.u P.v := by
  have e : 2*P.mass^2 ≤ 11*(P.u^2+2*d^4*P.v^2) := by
    unfold Base.mass;linarith only [sq_nonneg (3*P.u-2*d^2*P.v)]
  linarith only [pow_le_pow_left₀ (by positivity) e 2,numerator (u:=P.u) h P.vp,P.Npos]

end
end A366724.Clover
#print axioms A366724.Clover.coeff
#print axioms A366724.Clover.lower
#print axioms A366724.Clover.numerator
#print axioms A366724.Clover.fourth
end

/- CloverCancel -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

/- The ratio between numerator and reduced height uses the local YarrowCore identities. -/
theorem positive_F (g : 480<d) (P : Base d) : 0<F d P.u P.v := by
  rcases P.good.eq_or_lt with e|e
  · have t := homogeneous (u:=P.u) d P.vp
    rw [← e,Int.cast_zero] at t
    have v : (P.v:ℚ)≠0 := by exact_mod_cast P.vp.ne'
    exact (Nettle.rational g P.X ((mul_eq_zero.mp t).resolve_right (pow_ne_zero _ v))).elim
  exact e

theorem cancellation (P : Base d) (c : 128*overlap P^2 ≤ H) (h : l ∣ 4*F d P.u P.v*P.v)
    (j : l ∣ N d P.u P.v) : 128*l ≤ H := by
  have e := (P.cop_N.of_isCoprime_of_dvd_left j).dvd_of_dvd_mul_right h
  have y : l ∣ L d P.u P.v^2 := by rw [derivative];exact dvd_add j (dvd_mul_of_dvd_left e _)
  rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring] at e
  have v : l ∣ overlap P^2 := gcd_cover e y
  have o : 0 < overlap P^2 := (sq_nonneg _).lt_of_ne (by
    intro z
    have k := P.disjoint.2
    rw [← z,zero_dvd_iff] at k
    exact P.Npos.ne' k)
  linarith only [Int.le_of_dvd o v,c]

theorem split_dup {P R : Base d} (g : 480<d) (c : 128*overlap R^2 ≤ H) (h : Double P R) :
    ∃ k : ℤ, 0 < k ∧ 128*k ≤ H ∧ amount R R=k*P.mass := by
  unfold Double at h
  let t := 4*F d R.u R.v*R.v
  have hp := P.vp
  have wp := positive_F g R
  have vp := R.vp
  have g : P.v ∣ t := P.cop.symm.dvd_of_dvd_mul_right ⟨_,h.trans (mul_comm _ _)⟩
  obtain ⟨k,x⟩ := g
  have y : N d R.u R.v=k*P.u := by
    apply mul_left_cancel₀ hp.ne'
    rw [← mul_assoc,← x,mul_comm P.v (N _ _ _)]
    exact h.symm
  have p : 0 < t := by unfold t;positivity
  have kp : 0 < k := pos_of_mul_pos_right (x ▸ p : 0 < P.v*k) hp.le
  refine ⟨k,kp,cancellation R c (show k ∣ t by rw [x];exact dvd_mul_left _ _)
    (by rw [y];exact dvd_mul_right _ _),?_⟩
  unfold amount mid top bot Base.mass
  unfold t F at x
  unfold N at y
  linear_combination y+3*d^2*x

theorem doubles {P R : Base d} (g : 480<d) (c : 128*overlap R^2 ≤ H) (h : Double P R) :
    4*R.mass^4 ≤ H*P.mass ∧ P.mass ≤ (30*R.mass*R.mass)^2 := by
  obtain ⟨k,p,q,y⟩ := split_dup g c h
  have v := small R R
  have e : N d R.u R.v ≤ amount R R := by
    have r := mul_nonneg (show 0≤12*d^2*R.v by have := R.vp;positivity) R.good
    unfold F at r
    unfold N amount mid top bot
    linarith only [r]
  rw [y] at v e
  exact ⟨by linarith only [fourth g R,e,mul_le_mul_of_nonneg_right q P.mp.le],
    (le_mul_of_one_le_left P.mp.le (show 1≤k by omega)).trans v⟩

end
end A366724.Clover
#print axioms A366724.Clover.positive_F
#print axioms A366724.Clover.cancellation
#print axioms A366724.Clover.split_dup
#print axioms A366724.Clover.doubles
end

/- CloverHeight -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem least (g : 480<d) (v : R≠0) : 3*d^2 ≤ 2*ht R := by
  obtain ⟨P,t,_,_⟩ := recover g v
  rw [num_eq v t]
  exact lower g P

theorem hpos (g : 480<d) (R : (W d).Point) : 0 < ht R := by
  by_cases p : R=0
  · rw [p,hzero];decide
  have := least g p
  linarith only [this,pow_le_pow_left₀ (by decide) g.le 2]

theorem twice_base (g : 480<d) (p : R ≠ 0) (u : P.X=coord R)
    (v : I.X=coord (R+R)) : Double I P := by
  obtain ⟨x,y,f,rfl⟩ := real_affine g p
  apply clear_dup
  rw [u,v]
  exact real_twice g f

theorem doubled (g : 480<d) (t : coord T=tx d) (c : Thin d H) (v : R ∈ lane T) :
    4*(ht R)^4 ≤ H*ht (R+R) ∧ ht (R+R) ≤ (30*ht R*ht R)^2 := by
  by_cases p : R=0
  · rw [p,add_zero,hzero]
    constructor
    · linarith only [c.pos]
    decide
  have n : R+R≠0 := fun e ↦ p (real_no_two g e)
  obtain ⟨P,u,i,j⟩ := recover g p
  obtain ⟨I,y,l,m⟩ := recover g n
  have x := twice_base g p u y
  have z := c.small _ (local_bound g t v p i j x l m)
  rw [num_eq n y,num_eq p u]
  exact doubles g z x

theorem same (g : 480<d) (p : R≠0) (q : S≠0) (e : coord R=coord S) :
    R=S ∨ R= -S := by
  obtain ⟨x,y,f,rfl⟩ := real_affine g p
  obtain ⟨z,t,h,rfl⟩ := real_affine g q
  exact Point.X_eq_iff.mp e

theorem unequal (g : 480<d) (p : R ≠ 0) (q : S ≠ 0) (e : coord R ≠ coord S) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  obtain ⟨x,y,f,rfl⟩ := real_affine g p
  obtain ⟨z,t,j,rfl⟩ := real_affine g q
  obtain ⟨P,rfl,_,_⟩ := model (by omega) f
  obtain ⟨Q,rfl,_,_⟩ := model (by omega) j
  change P.X ≠ Q.X at e
  have r := real_different_X g f j e
  obtain ⟨U,u,_,_⟩ := recover g r
  have n : (-t)^2=rhs (d:ℚ) Q.X := by rw [neg_sq];exact j
  rw [sub_eq_add_neg,real_negate]
  have s := real_different_X g f n e
  obtain ⟨V,v,_,_⟩ := recover g s
  rw [num_eq r u,num_eq s v,num_eq (P:=P) p rfl,num_eq (P:=Q) q rfl]
  exact bound f j e (u.trans (real_addition g f j e)) (v.trans (real_addition g f n e))

theorem pair_height (g : 480<d) (t : coord T=tx d) (c : Thin d H) (r : R ∈ lane T) (s : S ∈ lane T) :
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
      exact (doubled g t c r).2
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact (doubled g t c s).2
  exact unequal g p q e

end
end A366724.Clover
#print axioms A366724.Clover.least
#print axioms A366724.Clover.hpos
#print axioms A366724.Clover.doubled
#print axioms A366724.Clover.same
#print axioms A366724.Clover.unequal
#print axioms A366724.Clover.pair_height
end

/- CloverNumeric -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

variable {H d x y w a b : ℤ}

theorem improve (c : Thin d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*y) : 13*x ≤ y := by
  apply le_of_mul_le_mul_left _ (show 0<H by linarith [c.pos])
  have i := pow_le_pow_left₀ (by positivity) e 3
  linarith only [mul_le_mul_of_nonneg_right i v.le,
    mul_le_mul_of_nonneg_right c.top v.le,t,show 0≤d^6*x by positivity]

theorem fourth_twice (c : Thin d H) (e : 4*x^4 ≤ H*y) (f : 4*y^4 ≤ H*b) :
    1024*x^16 ≤ H^5*b := by
  have h : 0<H := by linarith [c.pos]
  linarith only [pow_le_pow_left₀ (by positivity) e 4,
    mul_le_mul_of_nonneg_left f (show 0 ≤ H^4 by positivity)]

theorem product_bound (c : Thin d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*a) (s : 1024*x^16 ≤ H^5*b)
    (p : a*b ≤ (30*w*x)^2) (o : 0<w) : 13*x ≤ w := by
  have h : 0<H := by linarith [c.pos]
  have g := mul_le_mul t s (by positivity) ((show 0 ≤ 4*x^4 by positivity).trans t)
  have r : H^6*3^16 ≤ 2^16*x^16 := by
    linarith only [mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) c.cube 2) (by positivity : (0:ℤ)≤3^16),
      pow_le_pow_left₀ (by positivity) e 16]
  have y := mul_le_mul_of_nonneg_left p (by positivity : 0 ≤ H^6)
  have k := mul_le_mul_of_nonneg_right r (sq_nonneg (30*w*x))
  by_contra! z
  have i := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ o.le z.le 2)
    (by positivity : (0:ℤ)≤x^18)
  linarith only [g,y,k,i,show 0<x^20 by positivity]

end
end A366724.Clover
#print axioms A366724.Clover.improve
#print axioms A366724.Clover.fourth_twice
#print axioms A366724.Clover.product_bound
end

/- CloverMultiple -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem intermediate (g : 480<d) (t : coord T=tx d) (c : Thin d H)
    (s : S ∈ lane T) (v : ht R ≤ ht S) : 4*ht R^4 ≤ H*ht (S+S) :=
  (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hpos g R).le v 4)
    (by decide : (0:ℤ)≤4)).trans (doubled g t c s).1

theorem odd_step (g : 480<d) (t : coord T=tx d) (c : Thin d H)
    (p : R≠0) (r : R ∈ lane T) (s : S ∈ lane T)
    (v : ht R ≤ ht S) (w : ht R ≤ ht (S+R))
    (h : 4*ht R^4 ≤ H*ht S ∨ 4*ht R^4 ≤ H*ht (S+R)) :
    13*ht R ≤ ht (S+S+R) := by
  have j := pair_height g t c ((lane T).add_mem ((lane T).add_mem s s) r) r
  rw [show S+S+R+R=S+R+(S+R) by abel,add_sub_cancel_right] at j
  have z := (lane T).add_mem s r
  rcases h with h|h
  · exact product_bound c (hpos g R) (least g p) (intermediate g t c z w)
      (fourth_twice c h (doubled g t c s).1) j (hpos g _)
  rw [mul_comm (ht _) (ht _)] at j
  exact product_bound c (hpos g R) (least g p) (intermediate g t c s v)
    (fourth_twice c h (doubled g t c z).1) j (hpos g _)

theorem multiple (g : 480<d) (t : coord T=tx d) (c : Thin d H)
    (p : R≠0) (r : R ∈ lane T) (n : ℕ) (a : 0<n) :
    ht R ≤ ht (n • R) ∧ (2≤n → 13*ht R ≤ ht (n • R)) ∧
      (n%2=0 → 4*ht R^4 ≤ H*ht (n • R)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases e : n=1
    · rw [e,one_smul]
      exact ⟨le_rfl,by omega,by omega⟩
    let k := n/2
    obtain ⟨b,_,i⟩ := ih k (by unfold k;omega) (by unfold k;omega)
    have z := (lane T).nsmul_mem r k
    have x := hpos g R
    rcases (show n=k+k ∨ n=k+k+1 by unfold k;omega) with v|v
    · rw [v,add_smul]
      have j := intermediate g t c z b
      have y := improve c x (least g p) j
      exact ⟨by omega,fun _ ↦ y,fun _ ↦ j⟩
    obtain ⟨o,_,j⟩ := ih (k+1) (by omega) (by omega)
    rw [add_smul,one_smul] at o j
    have f := odd_step g t c p r z b o (by
      by_cases l : k%2=0
      · exact .inl (i l)
      exact .inr (j (by omega)))
    rw [v,add_smul,one_smul,add_smul]
    exact ⟨by omega,fun _ ↦ f,by omega⟩

end
end A366724.Clover
#print axioms A366724.Clover.intermediate
#print axioms A366724.Clover.odd_step
#print axioms A366724.Clover.multiple
end

/- CloverRelation -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem no_torsion (g : 480<d) (t : coord T=tx d) (c : Thin d H)
    (r : R ∈ lane T) (p : R≠0) {n : ℤ} (z : n • R=0) : n=0 := by
  by_contra w
  have h := (multiple g t c p r n.natAbs (Int.natAbs_pos.mpr w)).1
  rw [← abs_height,z,hzero] at h
  linarith only [least g p,pow_le_pow_left₀ (by decide) g.le 2,h]

theorem primitive (g : 480<d) (t : coord T=tx d) (c : Thin d H)
    (s : S ∈ lane T) (p : R≠0) (h : 2*ht R < 39*d^2) {n : ℤ}
    (z : n • S=R) : coord R=coord S := by
  have q : S≠0 := by intro v;rw [v,zsmul_zero] at z;exact p z.symm
  have y : n≠0 := by intro v;rw [v,zero_zsmul] at z;exact p z.symm
  have u := (multiple g t c q s n.natAbs (Int.natAbs_pos.mpr y)).2.1
  rw [← abs_height,z] at u
  have v : n=1 ∨ n= -1 := by
    by_contra k
    linarith only [h,u (by omega),least g q]
  rcases v with v|v
  · rw [v,one_zsmul] at z;rw [← z]
  rw [v,neg_zsmul,one_zsmul] at z
  rw [← z,coord_neg]

theorem relation (g : 480<d) (t : coord T=tx d) (c : Thin d H) (y : coord T<0)
    (p : R≠0) (q : T≠0) (h : 2*ht R<39*d^2) (k : 2*ht T<39*d^2)
    (e : coord R≠coord T) {m n : ℤ} (v : m • R=n • T) : m=0 ∧ n=0 := by
  by_cases a : R ∈ lane T
  case neg => exact outside g y a m n v
  have z := start T
  by_cases w : m=0
  · rw [w,zero_zsmul] at v
    exact ⟨w,no_torsion g t c z q v.symm⟩
  have d₀ := Int.gcd_pos_of_ne_zero_left n w
  obtain ⟨i,j,f,u,s⟩ := Int.exists_gcd_one d₀
  have d₁ : (m.gcd n:ℤ) • (i • R-j • T)=0 := by
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul,mul_comm _ i,mul_comm _ j,← u,← s,v,sub_self]
  have mem := (lane T).sub_mem ((lane T).zsmul_mem a i) ((lane T).zsmul_mem z j)
  have b : i • R=j • T := sub_eq_zero.mp (by
    by_contra r
    exact (Nat.cast_ne_zero.mpr d₀.ne') (no_torsion g t c mem r d₁))
  obtain ⟨P,l,r⟩ := common_source (Int.isCoprime_iff_gcd_eq_one.mpr f) b
  have o : P ∈ lane T := by
    obtain ⟨d,rfl|rfl⟩ := parity i
    · rw [add_zsmul] at r
      exact (y.not_ge (right_side g ⟨d • P,r.symm⟩)).elim
    exact ⟨d+d+1,1,⟨d,by ring⟩,by rw [one_zsmul,r]⟩
  exact (e ((primitive g t c o p h l).trans (primitive g t c o q k r).symm)).elim

theorem free_pair (g : 480<d) (t : coord T=tx d) (c : Thin d H) (y : coord T<0)
    (p : R≠0) (q : T≠0) (h : 2*ht R<39*d^2) (k : 2*ht T<39*d^2)
    (e : coord R≠coord T) : LinearIndependent ℤ ![R,T] := by
  apply LinearIndependent.pair_iff.mpr
  intro i j v
  have u := relation g t c y p q h k e (m:=i) (n:= -j) (by
    rw [neg_zsmul]
    exact eq_neg_of_add_eq_zero_left v)
  exact ⟨u.1,neg_eq_zero.mp u.2⟩

end
end A366724.Clover
#print axioms A366724.Clover.no_torsion
#print axioms A366724.Clover.primitive
#print axioms A366724.Clover.relation
#print axioms A366724.Clover.free_pair
end

/- CloverDeep -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def Deep (d : ℤ) := ∃ k : ℤ, Local d k ∧ d^16 < (128*k^2)^3

theorem thin_of_not_deep (g : 480<d) (h : ¬Deep d) : ∃ H, Thin d H := by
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

theorem alternative {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1) :
    Twin d ∨ Deep d := by
  by_cases r : Deep d
  · exact .inr r
  obtain ⟨H,c⟩ := thin_of_not_deep g r
  left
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
  have k : ht P < 3*d^2 := by
    have t := bounded g n (i:=x) (j:=1) (by decide) (by norm_num;rfl)
    linarith only [t,e,pow_le_pow_left₀ (by decide) g.le 2]
  have h : ht T ≤ 261+19*d^2 := by
    have t := bounded g q (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [t]
  refine ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,?_⟩
  apply free_pair g (T:=T) rfl c w n q _ _ l.ne
  · linarith only [k,pow_le_pow_left₀ (by decide) g.le 2]
  linarith only [h,pow_le_pow_left₀ (by decide) g.le 2]

end
end A366724.Clover
#print axioms A366724.Clover.thin_of_not_deep
#print axioms A366724.Clover.alternative
end
