import RedwoodCore

/- RedwoodVal -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

def orderTwo (i : ℕ) (u : ℤ) := ∃ a : ℤ, Odd a ∧ u=2^i*a
structure Pole (i : ℕ) (R : (W d).Point) : Prop where
  nz : R≠0
  pos : 0 < i
  exact_den : orderTwo i (coord R).den

theorem orderTwo.even (h : orderTwo i u) (p : 0 < i) : Even u := by
  obtain ⟨x,_,rfl⟩ := h
  exact even_iff_two_dvd.mpr ((dvd_pow_self _ p.ne').trans (dvd_mul_right _ _))

theorem orderTwo.unique (h : orderTwo i u) (l : orderTwo o u) : i=o := by
  have r {n k : ℕ} (a : orderTwo k u) (b : orderTwo n u) : ¬k<n := by
    obtain ⟨x,t,rfl⟩ := a
    obtain ⟨y,_,e⟩ := b
    intro q
    rw [show n=k+(n-k) by omega,pow_add,mul_assoc] at e
    have v := mul_left_cancel₀ (show (2:ℤ)^k≠0 by positivity) e
    apply Int.not_even_iff_odd.mpr t
    rw [v]
    exact even_iff_two_dvd.mpr (dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _)
  exact le_antisymm (le_of_not_gt (r l h)) (le_of_not_gt (r h l))

theorem unit_top (p : IsCoprime u v) (a : Even v) : Odd u := by
  obtain ⟨x,y,t⟩ := p
  have e : Odd (x*u) := by
    rw [show x*u=1-y*v by linarith only [t]]
    exact odd_one.sub_even (a.mul_left y)
  exact (Int.odd_mul.mp e).2

theorem recover_order (f : IsCoprime u v) (h : 0 < i)
    (a : Odd j) (b : Odd k) (e : 2^i*k*u=j*v) : orderTwo i v := by
  have l : IsCoprime (2:ℤ) j := Int.prime_two.coprime_iff_not_dvd.mpr
    (Int.two_dvd_ne_zero.mpr (Int.odd_iff.mp a))
  have w : (2:ℤ)^i ∣ v :=
    l.pow_left.dvd_of_dvd_mul_left (by rw [← e,mul_assoc];exact dvd_mul_right _ _)
  have q := unit_top f (even_iff_two_dvd.mpr ((dvd_pow_self _ h.ne').trans w))
  obtain ⟨m,rfl⟩ := w
  rw [mul_assoc,mul_left_comm j] at e
  have y := mul_left_cancel₀ (show (2:ℤ)^i≠0 by positivity) e
  refine ⟨m,?_,rfl⟩
  have z := b.mul q
  rw [y] at z
  exact (Int.odd_mul.mp z).2

end
end A366724.Redwood
#print axioms A366724.Redwood.orderTwo.even
#print axioms A366724.Redwood.orderTwo.unique
#print axioms A366724.Redwood.unit_top
#print axioms A366724.Redwood.recover_order
end

/- RedwoodTwice -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem Pole.same (h : Pole i R) (a : Pole o R) : i=o :=
  h.exact_den.unique a.exact_den

theorem Pole.neg (h : Pole i R) : Pole i (-R) := by
  refine ⟨neg_ne_zero.mpr h.nz,h.pos,?_⟩
  rw [coord_neg]
  exact h.exact_den

theorem of_presentation (p : R≠0) (h : 0 < i) (a : Odd j) (b : Odd k)
    (e : (2:ℚ)^i*k*(coord R)=j) : Pole i R := by
  refine ⟨p,h,recover_order (prim _) h a b ?_⟩
  have t := congrArg (fun x : ℚ ↦ x*(coord R).den) e
  rw [mul_assoc,Rat.mul_den_eq_num] at t
  exact_mod_cast t

theorem Pole.twice (g : 480<d) (h : Pole i R) : Pole (i+2) (R+R) := by
  have n : R+R≠0 := fun t ↦ h.nz (real_no_two g t)
  obtain ⟨P,x,_,v⟩ := recover g h.nz
  obtain ⟨I,y,_,w⟩ := recover g n
  have e := twice_base g h.nz x y
  have a : orderTwo i P.v := by rw [v];exact h.exact_den
  have b := a.even h.pos
  have u := unit_top P.cop b
  have even_pow (k : ℕ) (q : k≠0) : Even (P.v^k) :=
    even_iff_two_dvd.mpr (dvd_pow (even_iff_two_dvd.mp b) q)
  have f : Odd (F d P.u P.v) := by
    unfold F
    exact (u.pow.add_even ((even_pow _ (by decide)).mul_left _)).add_even ((even_pow _ (by decide)).mul_left _)
  have k : Odd (N d P.u P.v) := by
    unfold N
    exact (u.pow.sub_even ((even_pow _ (by decide)).mul_left _)).pow.sub_even ((even_pow _ (by decide)).mul_left _)
  obtain ⟨z,t,l⟩ := a
  refine ⟨n,by omega,?_⟩
  rw [← w]
  apply recover_order I.cop (by omega) k (f.mul t)
  unfold Double at e
  rw [l] at e ⊢
  rw [pow_add]
  linear_combination e

end
end A366724.Redwood
#print axioms A366724.Redwood.Pole.same
#print axioms A366724.Redwood.Pole.neg
#print axioms A366724.Redwood.of_presentation
#print axioms A366724.Redwood.Pole.twice
end

/- RedwoodBalance -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem balance (p : 0 < i) (f : IsCoprime u v) (a : Odd j) (b : Odd k)
    (e : (2^i)^2*j*u^2-2*2^i*m*u*v+k*v^2=0) : orderTwo i v := by
  have g : (2:ℤ)^i ∣ k*v-2^i*m*u := by
    apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    exact ⟨(m^2-j*k)*u^2,by linear_combination k*e⟩
  have l : IsCoprime (2:ℤ) k := Int.prime_two.coprime_iff_not_dvd.mpr
    (Int.two_dvd_ne_zero.mpr (Int.odd_iff.mp b))
  have t : (2:ℤ)^i∣v := by
    apply l.pow_left.dvd_of_dvd_mul_left
    rw [← sub_add_cancel (k*v) (2^i*m*u)]
    exact dvd_add g (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  have q := unit_top f (even_iff_two_dvd.mpr ((dvd_pow_self _ p.ne').trans t))
  obtain ⟨w,rfl⟩ := t
  have x : j*u^2=2*m*u*w-k*w^2 := by
    apply mul_left_cancel₀ (show ((2:ℤ)^i)^2≠0 by positivity)
    linear_combination e
  have d := a.mul (q.pow (n:=2))
  rw [x] at d
  refine ⟨w,?_,rfl⟩
  apply Int.not_even_iff_odd.mp
  intro z
  apply Int.not_even_iff_odd.mpr d
  rw [sq w]
  exact (((even_two.mul_right m).mul_right u).mul_right w).sub ((z.mul_right w).mul_left k)

theorem coefficients (a : orderTwo i P.v) (b : orderTwo o I.v)
    (p : 0 < i) (f : i < o) :
    Odd (Yarrow.top P I) ∧
    (∃ j : ℤ, Odd j ∧ bot P I=(2^i)^2*j) ∧ (∃ m : ℤ, mid P I=2*2^i*m) := by
  have r := a.even p
  have s := b.even (p.trans f)
  have t := unit_top P.cop r
  have y := unit_top I.cop s
  obtain ⟨u,h,x⟩ := a
  obtain ⟨v,l,w⟩ := b
  have k : I.v=2^i*(2^(o-i)*v) := by rw [w,← mul_assoc,← pow_add,show i+(o-i)=o by omega]
  have j : Even ((2:ℤ)^(o-i)*v) :=
    even_iff_two_dvd.mpr (dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _)
  refine ⟨?_,⟨(P.u*(2^(o-i)*v)-I.u*u)^2,((j.mul_left _).sub_odd (y.mul h)).pow,?_⟩,?_⟩
  · unfold Yarrow.top
    exact ((t.mul y).sub_even ((r.mul_left _).mul_right _)).pow.sub_even
      ((((r.mul_left _).mul_right _).mul_right _))
  · unfold bot
    rw [k,x]
    ring
  unfold mid
  refine ⟨(P.u*(2^(o-i)*v)+I.u*u)*(P.u*I.u+Hinge.a d*P.v*I.v)+2*Hinge.b d*P.v*u*I.v^2,?_⟩
  rw [k,x]
  ring

end
end A366724.Redwood
#print axioms A366724.Redwood.balance
#print axioms A366724.Redwood.coefficients
end

/- RedwoodAdd -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem Pole.add (g : 480<d) (a : Pole i R) (b : Pole o S) (f : i < o) : Pole i (R+S) := by
  have h : coord R≠coord S := by
    intro m
    have t := a.exact_den
    rw [m] at t
    exact f.ne (t.unique b.exact_den)
  obtain ⟨x,y,u,rfl⟩ := real_affine g a.nz
  obtain ⟨z,t,l,rfl⟩ := real_affine g b.nz
  change x≠z at h
  have q := real_different_X g u l h
  obtain ⟨P,e,_,v₁⟩ := recover g a.nz
  obtain ⟨I,j,_,k₁⟩ := recover g b.nz
  obtain ⟨K,m,_,h₂⟩ := recover g q
  change P.X=x at e
  change I.X=z at j
  rw [real_addition g u l h] at m
  have w : bot P I*K.u^2 - mid P I*K.u*K.v+Yarrow.top P I*K.v^2=0 :=
    quadratic (y:=y) (t:=t) (by rwa [e,j]) (by rwa [e]) (by rwa [j]) (by rwa [e,j])
  obtain ⟨r,⟨v,y₀,c⟩,⟨k,k₀⟩⟩ := coefficients (P:=P) (I:=I)
    (by rw [v₁];exact a.exact_den) (by rw [k₁];exact b.exact_den) a.pos f
  rw [c,k₀] at w
  refine ⟨q,a.pos,?_⟩
  rw [← h₂]
  exact balance a.pos K.cop y₀ r w

theorem Pole.mult (g : 480<d) (a : Pole i R) (n : ℕ) (f : 0<n) :
    ∃ o : ℕ, i ≤ o ∧ Pole o (n • R) ∧ (Odd n → i=o) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases s : n=1
    · subst n;rw [one_smul];exact ⟨i,le_rfl,a,fun _ ↦ rfl⟩
    let k := n/2
    obtain ⟨j,b,t,_⟩ := ih k (by unfold k;omega) (by unfold k;omega)
    have w := t.twice g
    rcases show n=k+k ∨ n=k+k+1 by unfold k;omega with h|h
    · rw [h,add_smul]
      exact ⟨j+2,by omega,w,by rintro ⟨v,y⟩;omega⟩
    rw [h,add_smul,add_smul,one_smul,add_comm]
    exact ⟨i,le_rfl,a.add g w (by omega),fun _ ↦ rfl⟩

theorem Pole.odd_multiple (g : 480<d) (a : Pole i R) (h : Odd n) : Pole i (n • R) := by
  have o : Odd n.natAbs := by
    rw [Nat.odd_iff]
    rw [Int.odd_iff] at h
    omega
  have p : 0<n.natAbs := by rw [Nat.odd_iff] at o;omega
  obtain ⟨j,_,b,e⟩ := a.mult g _ p
  rw [← e o] at b
  rcases le_or_gt 0 n with l|l
  · rwa [← natCast_zsmul,Int.natAbs_of_nonneg l] at b
  have t := b.neg
  rw [← natCast_zsmul,← neg_zsmul,show -(n.natAbs:ℤ)=n by omega] at t
  exact t

end
end A366724.Redwood
#print axioms A366724.Redwood.Pole.add
#print axioms A366724.Redwood.Pole.mult
#print axioms A366724.Redwood.Pole.odd_multiple
end

/- RedwoodSeven -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem check32 : ∀ d : ZMod 32, 8*d=16 → ∀ v : ZMod 32, 16*v=16 →
    ∀ u : ZMod 32, 4*(u+v)=0 → u^3+a d*u*v^2+b d*v^3=16 := by decide +kernel

theorem sixteen {w : ℤ} (e : (w:ZMod 32)=16) : orderTwo 4 w := by
  have t : 32∣w-16 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 32).mp
    (by rw [Int.cast_sub,Int.cast_ofNat,e,sub_self])
  obtain ⟨k,v⟩ := t
  exact ⟨2*k+1,⟨k,rfl⟩,by omega⟩

theorem height_mod (b₀ : d%4=2) (e : Odd v) (h : 8∣u+v) : orderTwo 4 (F d u v) ∧
    orderTwo 4 (N d u v) := by
  refine ⟨sixteen ?_,sixteen (Lupin.seven_mod b₀ e h).1⟩
  have i : 8*(d:ZMod 32)=16 := by
    apply sub_eq_zero.mp
    have k := (ZMod.intCast_zmod_eq_zero_iff_dvd (8*d-16) 32).mpr
      (by change (32:ℤ)∣8*d-16;omega)
    push_cast at k;exact k
  have j : 16*(v:ZMod 32)=16 := by
    obtain ⟨k,rfl⟩ := e
    push_cast
    rw [mul_add,← mul_assoc,show (16:ZMod 32)*2=0 by decide,zero_mul,zero_add,mul_one]
  have k := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*(u+v)) 32).mpr
    (by change (32:ℤ)∣4*(u+v);omega)
  push_cast at k
  unfold F a b
  push_cast
  exact check32 _ i _ j _ k

theorem seven_order (g : 480<d) (m : d%4=2) (r : R≠0)
    (e : Seven (coord R)) : Pole 2 (R+R) := by
  have n₀ : R+R≠0 := fun y ↦ r (real_no_two g y)
  obtain ⟨u,v,n,h,x⟩ := e
  have v₁ : (v:ℚ) ≠ 0 := by
    obtain ⟨i,w⟩ := n
    exact_mod_cast (show v≠0 by omega)
  obtain ⟨P,z,i,j⟩ := recover g n₀
  have y : Yarrow.dup d P.X ((u:ℚ)/v) := by
    rw [z,← (eq_div_iff v₁).mpr x]
    obtain ⟨a,b,k,rfl⟩ := real_affine g r
    exact real_twice g k
  have k : 4*F d u v*v*P.u=N d u v*P.v := by
    have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
    apply Int.cast_injective (α:=ℚ)
    unfold Yarrow.dup Base.X rhs a b at y
    unfold F N a b
    push_cast
    field_simp at y
    linear_combination y
  obtain ⟨⟨l,a,r₁⟩,⟨w,b,r₂⟩⟩ := height_mod m n h
  refine ⟨n₀,by decide,?_⟩
  rw [← j]
  apply recover_order P.cop (by decide) b (a.mul n)
  rw [r₁,r₂] at k
  apply mul_left_cancel₀ (show (16:ℤ)≠0 by decide)
  linear_combination k

theorem four_T (g : 480<d) (m : d%4=2) (e : 9∣d) (q : T≠0) (t : coord T=tx d) :
    Pole 2 ((4:ℤ) • T) := by
  rw [show (4:ℤ)=(1+1)+(1+1) by decide,add_zsmul,add_zsmul,one_zsmul]
  exact seven_order g m (fun h ↦ q (real_no_two g h)) (Lupin.divided g m e q t)

end
end A366724.Redwood
#print axioms A366724.Redwood.check32
#print axioms A366724.Redwood.sixteen
#print axioms A366724.Redwood.height_mod
#print axioms A366724.Redwood.seven_order
#print axioms A366724.Redwood.four_T
end

/- RedwoodClip -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (node_one Seven seven_away divided)

theorem odd_coeff (g : 480<d) (b : coord R<0) (f : (15:ℤ) • R=n • T) : n%2=1 := by
  obtain ⟨k,rfl|rfl⟩ := parity n
  · apply (b.not_ge (right_side g ?_)).elim
    refine ⟨k • T-(7:ℤ) • R,?_⟩
    rw [show k • T-(7:ℤ) • R+(k • T-(7:ℤ) • R)=(k+k) • T-((7:ℤ) • R+(7:ℤ) • R) by
      rw [add_zsmul];abel,← f]
    abel
  omega

theorem four_coeff(g : 480<d) (m : d%4=2) (e : 9∣d)
    (q : T≠0) (t : coord T=tx d) (b : coord R<0)
    (f : (15:ℤ) • R=n • T) (i : coord R≠coord T)
    (h : coord (R-T)=(k:ℚ)) (z : k%8=7) : 4∣n+15 := by
  have x : R-T≠0 := sub_ne_zero.mpr (fun j ↦ i (congrArg coord j))
  have y : singular (1:ZMod 2) (R-T) := by
    refine ⟨x,?_⟩
    rw [along,h,Rat.num_intCast,Rat.den_intCast,Nat.cast_one,one_mul]
    have j := (ZMod.intCast_zmod_eq_zero_iff_dvd (k-1) 2).mpr
      (by change (2:ℤ)∣k-1;omega)
    push_cast at j
    exact sub_eq_zero.mp j
  have l : Seven (coord (R-T)) :=
    ⟨k,1,by decide,by omega,by rw [h];norm_num⟩
  have v := (node_one m).odd g y (seven_away g m l) 7
  rw [show (7:ℤ)+7+1=15 by decide,zsmul_sub,f,sub_eq_add_neg (n • T),← sub_zsmul] at v
  have w : ¬4∣n-15 := by
    rintro ⟨u,c⟩
    have p := seven_away g m (divided g m e q t)
    have j := (node_one m).mul_away g p u
    have k₀ : (4:ℤ) • T=T+T+(T+T) := by
      rw [show (4:ℤ)=1+1+(1+1) by decide,add_zsmul,add_zsmul,one_zsmul]
    rw [c,mul_comm,mul_zsmul,k₀] at v
    exact j v
  have o := odd_coeff g b f
  omega

theorem twice_pole (g : 480<d) (a : Pole i (m • R)) : Pole (i+2) ((2*m) • R) := by
  rw [mul_zsmul,two_zsmul]
  exact a.twice g

theorem clip (g : 480<d) (h : n.natAbs<31) (q : 4∣n+15) (a : Pole 2 ((4:ℤ) • T))
    (p : Pole i ((n+15) • T)) (y : i=4 ∨ 8 ≤ i) :
    n= -23 ∨ n= -7 ∨ n=9 ∨ n=17 ∨ n=25 := by
  have f : n≠ -15 := by
    intro b
    apply p.nz
    rw [b,neg_add_cancel,zero_zsmul]
  have v : Pole 6 ((16:ℤ) • T) := twice_pole g (twice_pole g a)
  have m : 8∣n+15 := by
    obtain ⟨j,t⟩ := q
    by_contra e
    have w : Odd j := by rw [Int.odd_iff];omega
    have b := a.odd_multiple g w
    rw [← mul_zsmul,mul_comm j,← t] at b
    have z := p.same b
    omega
  have k : ¬ (16∣n+15 ∧ ¬32∣n+15) := by
    rintro ⟨⟨j,t⟩,u⟩
    have w : Odd j := by rw [Int.odd_iff];omega
    have b := v.odd_multiple g w
    rw [← mul_zsmul,mul_comm j,← t] at b
    have z := p.same b
    omega
  omega

end
end A366724.Redwood
#print axioms A366724.Redwood.odd_coeff
#print axioms A366724.Redwood.four_coeff
#print axioms A366724.Redwood.twice_pole
#print axioms A366724.Redwood.clip
end

/- RedwoodKernel -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem odd_factor (h : k≠0) : ∃ i : ℕ, orderTwo i k := by
  obtain ⟨i,m,t,e⟩ := Nat.exists_eq_two_pow_mul_odd (Int.natAbs_ne_zero.mpr h)
  have y : (k.natAbs:ℤ)=2^i*m := by exact_mod_cast e
  have v : Odd (m:ℤ) := by exact_mod_cast t
  rcases le_total 0 k with z|z
  · rw [Int.natAbs_of_nonneg z] at y
    exact ⟨i,m,v,y⟩
  exact ⟨i,-(m:ℤ),v.neg,by rw [mul_neg,← y];omega⟩

theorem Pole.kernel_two (g : 480<d) (a : Pole i R) : R∈kernel 2 g := by
  intro u
  apply u.2
  apply (ZMod.natCast_eq_zero_iff _ _).mpr
  have h := even_iff_two_dvd.mp (a.exact_den.even a.pos)
  exact_mod_cast h

theorem from_kernel (g : 480<d) (v : R∈kernel 2 g) (p : R≠0) : ∃ i : ℕ, Pole i R := by
  have a : den 2 R=0 := Classical.byContradiction fun h ↦ v ⟨p,h⟩
  have t : 2∣(coord R).den := (ZMod.natCast_eq_zero_iff _ _).mp a
  obtain ⟨i,b⟩ := odd_factor (show (↑(coord R).den:ℤ)≠0 by exact_mod_cast (coord R).den_nz)
  refine ⟨i,p,?_,b⟩
  by_contra! j
  obtain ⟨k,f,e⟩ := b
  rw [show i=0 by omega,pow_zero,one_mul] at e
  rw [Int.odd_iff] at f
  omega

theorem cancel_five (g : 480<d) (r : Pole i (R+T)) (t : Pole 2 ((4:ℤ) • T))
    (h : (15:ℤ) • R=(25:ℤ) • T) : (3:ℤ) • R=(5:ℤ) • T := by
  apply sub_eq_zero.mp
  by_contra a
  have f : (3:ℤ) • R-(5:ℤ) • T∈kernel 2 g := by
    rw [show (3:ℤ) • R-(5:ℤ) • T=(3:ℤ) • (R+T)-(2:ℤ) • ((4:ℤ) • T) by abel]
    exact (kernel 2 g).sub_mem ((kernel 2 g).zsmul_mem (r.kernel_two g) _)
      ((kernel 2 g).zsmul_mem (t.kernel_two g) _)
  obtain ⟨j,b⟩ := from_kernel g f a
  apply (b.odd_multiple g (n:=5) (by decide)).nz
  rw [zsmul_sub,← mul_zsmul,← mul_zsmul]
  exact sub_eq_zero.mpr h

end
end A366724.Redwood
#print axioms A366724.Redwood.odd_factor
#print axioms A366724.Redwood.Pole.kernel_two
#print axioms A366724.Redwood.from_kernel
#print axioms A366724.Redwood.cancel_five
end

/- RedwoodGap -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

def delta (d u a : ℤ) := 9*moved d u a-(261-8*d^2)

theorem gap_odd {a c : ℤ} (y : Odd k) (l : d= -2-4*a+32*c)
    (e : u=1+2*a-16*c+4*k) : orderTwo 4 (delta d u a) := by
  have p : delta d u a=16*(8*a^2-164*a*c-18*a*k+8*a+800*c^2+144*c*k-82*c-54*k^2-9*k+2) := by
    rw [l,e]
    unfold delta moved Sable.shift Fork.Z Fork.M
    ring
  refine ⟨_,?_,p⟩
  obtain ⟨m,t⟩ := y
  exact ⟨4*a^2-82*a*c-9*a*k+4*a+400*c^2+72*c*k-41*c-27*k^2-9*m-4,
    by linear_combination -9*t⟩

def expand (a c m : ℤ) :=
  a^3*c+a^3*m-24*a^2*c^2-24*a^2*c*m+a^2*c+6*a^2*m^2+a^2*m-2*a^2+
    256*a*c^3+384*a*c^2*m-24*a*c^2+192*a*c*m^2-24*a*c*m+34*a*c+160*a*m^3+
    6*a*m^2+2*a*m+a-1024*c^4-2048*c^3*m+128*c^3-1536*c^2*m^2+192*c^2*m-
    148*c^2-512*c*m^3+96*c*m^2-20*c*m-7*c+448*m^4+80*m^3+41*m^2+m+1

set_option maxHeartbeats 1800000 in
theorem gap_even {a c : ℤ} (l : d= -2-4*a+32*c)
    (e : u=1+2*a-16*c+8*m) (f : Fork.AP a u d 1) : 64∣delta d u a := by
  have b : Even (a^2+a) := by
    rw [show a^2+a=a*(a+1) by ring]
    rcases Int.even_or_odd a with x|x
    · exact x.mul_right _
    exact (x.add_one).mul_left _
  obtain ⟨k,h⟩ := b
  have p : ap d a u-2*delta d u a=128*expand a c m+64*(a^2+a)*(m+c) := by
    rw [l,e]
    unfold ap Stone.P delta moved Sable.shift Fork.Z Fork.M expand
    ring
  have q : ap d a u=0 := by
    unfold Fork.AP at f
    unfold ap
    rw [one_mul,one_mul] at f
    exact sub_eq_zero.mpr f
  rw [q,h] at p
  exact ⟨-expand a c m-k*(m+c),by linarith only [p]⟩

theorem gap {a : ℤ} (x : d%4=2) (y : allowed d a u)
    (f : Fork.AP a u d 1) (v : delta d u a≠0) :
    ∃ i : ℕ, (i=2 ∨ 4 ≤ i) ∧ ∃ z : ℤ, Odd z ∧ delta d u a=4*(2^i*z) := by
  unfold allowed at y
  obtain ⟨c,l⟩ : ∃ c : ℤ, d= -2-4*a+32*c := ⟨(4*a+d+2)/32,by omega⟩
  obtain ⟨k,e⟩ : ∃ k : ℤ, u=1+2*a-16*c+4*k := ⟨(2*u+d)/8,by omega⟩
  rcases Int.even_or_odd k with ⟨m,t⟩|t
  · obtain ⟨q,w⟩ := gap_even l (m:=m) (u:=u) (by omega) f
    obtain ⟨i,z,r,h⟩ := odd_factor (show q≠0 by omega)
    exact ⟨i+4,.inr (by omega),z,r,by rw [w,h,pow_add];ring⟩
  obtain ⟨z,r,h⟩ := gap_odd t l e
  exact ⟨2,.inl rfl,z,r,by rw [h];ring⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.gap_odd
#print axioms A366724.Redwood.gap_even
#print axioms A366724.Redwood.gap
end

/- RedwoodPosition -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem step_sum (e : 27*z+(28*d^3-783*d)=m*(9*k-(261-8*d^2)))
    (r : 9*k-(261-8*d^2)=4*l) (f : 28*d^3-783*d=2*w) (b : l≠0) :
    9*(l:ℚ)^2*step k z (tx d) (ty d) =
      ↑((m*l-w)^2-(9*k+261-8*d^2)*l^2:ℤ) := by
  have t : (k:ℚ)-tx d=4*l/9 := by
    unfold tx
    have h := congrArg (Int.cast (R:=ℚ)) r
    push_cast at h ⊢
    linear_combination h/9
  have s : (z:ℚ)-ty d=4*(m*l-w)/27 := by
    unfold ty
    rw [r,f] at e
    rw [f]
    have h := congrArg (Int.cast (R:=ℚ)) e
    push_cast at h ⊢
    linear_combination h/27
  rw [step,t,s,tx]
  have v : (l:ℚ)≠0 := by exact_mod_cast b
  push_cast
  field_simp
  ring

theorem sum_level (p : R≠0) (g : d%4=2)
    (v : coord R=step k z (tx d) (ty d))
    (e : 27*z+(28*d^3-783*d)=m*(9*k-(261-8*d^2)))
    (y : 0 < i) (f : Odd j)
    (r : 9*k-(261-8*d^2)=4*(2^i*j)) : Pole (i*2) R := by
  let l : ℤ := 2^i*j
  have n : l≠0 := mul_ne_zero (by positivity) (by rw [Int.odd_iff] at f;omega)
  have b : Even l := even_iff_two_dvd.mpr (dvd_mul_of_dvd_left (dvd_pow_self _ y.ne') _)
  obtain ⟨q,h⟩ : ∃ q : ℤ, d=2*q ∧ Odd q := ⟨d/2,by omega,by rw [Int.odd_iff];omega⟩
  let w := q*(28*d^2-783)
  have a : Odd w := by
    apply h.2.mul
    exact ((show Even (28:ℤ) by decide).mul_right _).sub_odd (by decide)
  have t : 28*d^3-783*d=2*w := by unfold w;rw [h.1];ring
  have u := step_sum e r t n
  have y₀ : Odd ((m*l-w)^2-(9*k+261-8*d^2)*l^2) := by
    rw [sq l]
    exact ((b.mul_left m).sub_odd a).pow.sub_even ((b.mul_right l).mul_left _)
  apply of_presentation p (by omega) y₀ (show Odd (9*j^2) from (show Odd (9:ℤ) by decide).mul f.pow)
  rw [v,pow_mul]
  unfold l at u ⊢
  push_cast at u ⊢
  linear_combination u

end
end A366724.Redwood
#print axioms A366724.Redwood.step_sum
#print axioms A366724.Redwood.sum_level
end

/- RedwoodFour -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

theorem fixed_sum {a : ℤ} (g : 480<d) (s : d%4=2) (h : allowed d a u)
    (f : Fork.AP a u d 1) (p : (z:ℚ)^2=rhs (d:ℚ) (moved d u a:ℚ))
    (w : Sable.S d (Fork.M u d) (Sable.shift a u d)=d*z)
    (l : (moved d u a:ℚ)≠tx d) :
    ∃ i : ℕ, (i=4 ∨ 8 ≤ i) ∧ Pole i (real_pt g p+real_pt g (fixed_on d)) := by
  have e : delta d u a≠0 := by
    intro t
    apply l
    rw [tx,eq_div_iff (by norm_num),mul_comm]
    exact_mod_cast sub_eq_zero.mp t
  obtain ⟨i,y,j,t,r⟩ := gap s h f e
  have q : 27*z+(28*d^3-783*d)=slope3 d u a*(9*moved d u a-(261-8*d^2)) := by
    have m := tangent d u a
    rw [w] at m
    apply mul_left_cancel₀ (show d≠0 by omega)
    linear_combination m
  exact ⟨i*2,by omega,sum_level (real_different_X g p (fixed_on d) l) s
    (real_addition g p (fixed_on d) l) q (by omega) t r⟩

def allowed_n (n : ℤ) := n= -23 ∨ n= -7 ∨ n=9 ∨ n=17

theorem four_left (g : 480<d) (m : d%4=2) (e : 9∣d)
    (q : T≠0) (t : coord T=tx d) (b : coord R<0)
    (f : (15:ℤ) • R=n • T) (a : n.natAbs<31) (w : coord R≠coord T)
    (h : coord (R-T)=(k:ℚ)) (z : k%8=7) (l : 21*d^2≤k)
    (x : i=4 ∨ 8 ≤ i) (u : Pole i (R+T)) : allowed_n n := by
  have v := four_coeff g m e q t b f w h z
  have j := four_T g m e q t
  have s := u.odd_multiple g (n:=15) (by decide)
  rw [zsmul_add,f,← add_zsmul] at s
  have r := clip g a v j s x
  by_cases y : n=25
  · rw [y] at f
    have o := Lupin.across (cancel_five g u j f) (.inr rfl)
    have p : R-T≠0 := sub_ne_zero.mpr (fun k ↦ w (congrArg coord k))
    exact ((Lupin.above g (.inl m) l p h).not_ge (by rw [o];exact (Lupin.under g q t).le)).elim
  unfold allowed_n
  omega

end
end A366724.Redwood
#print axioms A366724.Redwood.fixed_sum
#print axioms A366724.Redwood.four_left
end

/- RedwoodWhole -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

structure Whole (S : (W d).Point) : Prop where
  nz : S≠0
  integer : ∃ k : ℤ, coord S=(k:ℚ)

theorem Whole.of_multiple (g : 480<d) (a : Whole (n • S)) : Whole S := by
  have p : S≠0 := by
    intro u
    apply a.nz
    rw [u,zsmul_zero]
  have x : (coord S).den=1 := by
    apply Nat.eq_one_iff_not_exists_prime_dvd.mpr
    intro q h e
    have : Fact q.Prime := ⟨h⟩
    have f : S∈kernel q g := fun t ↦ t.2 ((ZMod.natCast_eq_zero_iff _ q).mpr e)
    have m : ¬affineAt q (n • S) := (kernel q g).zsmul_mem f n
    apply m
    obtain ⟨k,b⟩ := a.integer
    refine ⟨a.nz,?_⟩
    rw [den,b,Rat.den_intCast,Nat.cast_one]
    exact one_ne_zero
  refine ⟨p,(coord S).num,?_⟩
  have u := (coord S).num_div_den
  rwa [x,Nat.cast_one,div_one,eq_comm] at u

theorem Whole.down (g : 480<d) (a : Whole (n • S)) (f : m∣n) : Whole (m • S) := by
  obtain ⟨j,t⟩ := f
  rw [t,mul_comm,mul_zsmul] at a
  exact Whole.of_multiple g a

theorem combine_point (a : IsCoprime m n) (h : m • R=n • T) :
    ∃ S : (W d).Point, T=m • S ∧ R=n • S := by
  obtain ⟨x,y,e⟩ := a
  refine ⟨x • T+y • R,?_,?_⟩
  · rw [zsmul_add,zsmul_comm _ x m,zsmul_comm _ y m,h,← mul_zsmul,← mul_zsmul,
      ← add_zsmul,e,one_zsmul]
  rw [zsmul_add,zsmul_comm _ x n,← h,zsmul_comm _ y n,← mul_zsmul,← mul_zsmul,
    ← add_zsmul,e,one_zsmul]

def marks (m n : ℤ) :=
  (m=15 ∧ (n= -23 ∨ n= -7 ∨ n=17)) ∨ (m=5 ∧ n=3)

theorem reduce_four (g : 480<d) (w : room d) (a : allowed_n n)
    (h : (15:ℤ) • R=n • T) :
    ∃ m n : ℤ, marks m n ∧ IsCoprime m n ∧ m • R=n • T := by
  rcases a with rfl|rfl|rfl|rfl
  · exact ⟨15,-23,by unfold marks;decide,Int.isCoprime_iff_gcd_eq_one.mpr (by decide),h⟩
  · exact ⟨15,-7,by unfold marks;decide,Int.isCoprime_iff_gcd_eq_one.mpr (by decide),h⟩
  · refine ⟨5,3,by unfold marks;decide,Int.isCoprime_iff_gcd_eq_one.mpr (by decide),?_⟩
    apply sub_eq_zero.mp
    apply Myrtle.Curve.no_three g w
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul]
    exact sub_eq_zero.mpr h
  exact ⟨15,17,by unfold marks;decide,Int.isCoprime_iff_gcd_eq_one.mpr (by decide),h⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.Whole.of_multiple
#print axioms A366724.Redwood.Whole.down
#print axioms A366724.Redwood.combine_point
#print axioms A366724.Redwood.reduce_four
end

/- RedwoodChain -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}

structure Track (S : (W d).Point) : Prop where
  one : Whole S
  two : Whole (S+S)
  three : Whole ((3:ℤ) • S)
  five : Whole ((5:ℤ) • S)

def Chain (R T : (W d).Point) := ∃ (S : (W d).Point) (m n : ℤ),
  marks m n ∧ T=m • S ∧ R=n • S ∧ Track S

def Pattern (d x y : ℤ) := ∃ R T : (W d).Point,
  coord T=tx d ∧ coord R=(x:ℚ) ∧ coord (R-T)=(y:ℚ) ∧ Chain R T

def FifthPoint (d : ℤ) := ∃ S : (W d).Point, Whole S ∧ coord ((5:ℤ) • S)=tx d

theorem Pattern.fifth {x y : ℤ} (h : Pattern d x y) : FifthPoint d := by
  obtain ⟨_,T,t,_,_,S,m,n,r,s,_,q⟩ := h
  rw [s] at t
  rcases r with ⟨rfl,_⟩|⟨rfl,_⟩
  · exact ⟨(3:ℤ) • S,q.three,by rw [← mul_zsmul];exact t⟩
  exact ⟨S,q.one,t⟩

theorem to_chain (g : 480<d) (w : room d) (a : allowed_n n)
    (h : (15:ℤ) • R=n • T) (r : Whole R) (t : Whole T) (s : Whole (R-T)) : Chain R T := by
  obtain ⟨m,k,p,c,j⟩ := reduce_four g w a h
  obtain ⟨S,e,f⟩ := combine_point c j
  refine ⟨S,m,k,p,e,f,?_⟩
  rw [e] at t
  rw [f] at r
  rw [f,e,sub_eq_add_neg,← sub_zsmul] at s
  have y : (2:ℤ)∣k-m ∧ (5:ℤ)∣m ∧ ((3:ℤ)∣m ∨ (3:ℤ)∣k) := by unfold marks at p;omega
  refine ⟨Whole.of_multiple g t,?_,?_,t.down g y.2.1⟩
  · rw [← two_zsmul]
    exact s.down g y.1
  exact y.2.2.elim (t.down g) (r.down g)

theorem whole_fixed (q : T≠0) (t : coord T=tx d) (e : 9∣d) : Whole T := by
  obtain ⟨s,rfl⟩ := e
  exact ⟨q,29-72*s^2,by rw [t,tx];push_cast;ring⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.Pattern.fifth
#print axioms A366724.Redwood.to_chain
#print axioms A366724.Redwood.whole_fixed
end

/- RedwoodFinal -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem left_over {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (p₀ : 0<a) (q₀ : d%4=2) (b₀ : 9∣d) (c : ¬Seventh d) :
    Twin d ∨ Pattern d (moved d u a) (chord d u a) := by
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
  by_cases r : Half (P-T)
  case neg => exact .inl ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,Nettle.free g (l.trans w) w r⟩
  by_cases j : P∈lane T
  case neg =>
    left
    refine ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,LinearIndependent.pair_iff.mpr ?_⟩
    intro m n y
    have v := Clover.outside g w j m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
    exact ⟨v.1,neg_eq_zero.mp v.2⟩
  have z₀ : P-T≠0 := sub_ne_zero.mpr (fun j ↦ l.ne (congrArg coord j))
  have v₀ : coord (P-T)=chord d u a := by
    unfold P T
    rw [sub_eq_add_neg,real_negate]
    have nt : (-ty d)^2=rhs (d:ℚ) (tx d) := by rw [neg_sq];exact fixed_on d
    exact (real_addition g p nt l.ne).trans (line g b e)
  have h₀ := integral_preimage g z₀ r v₀
  have z := gated g h₀
  have d₁ : chord d u a%8=7 := by unfold gate at z;omega
  obtain ⟨i₁,w₁,s⟩ := fixed_sum g q₀ (classify g h₀ f) f p b l.ne
  obtain ⟨j₁,u₁,f₁⟩ := small_relation g q₀ b₀ c q rfl k.le j
  have y := four_left g q₀ b₀ q rfl (l.trans w) f₁ u₁ l.ne v₀ d₁
    (Lupin.chord_size g p₀ i f) w₁ s
  exact .inr ⟨P,T,rfl,rfl,v₀,to_chain g (.inl q₀) y f₁ ⟨n,x,rfl⟩
    (whole_fixed q rfl b₀) ⟨z₀,_,v₀⟩⟩

def Needed (a u d : ℤ) := Twin d ∨ (d%4=2 ∧
  (Seventh d ∨ (9∣d ∧ Fifth d ∧ Pattern d (moved d u a) (chord d u a))))

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed a u d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  rcases Tamarack.physical f i j l e with t|⟨m,⟨_,v⟩|⟨h,v⟩⟩
  · exact .inl t
  · exact .inr ⟨m,.inl v⟩
  by_cases x : Seventh d
  · exact .inr ⟨m,.inl x⟩
  rcases left_over g i e f m h x with t|t
  · exact .inl t
  exact .inr ⟨m,.inr ⟨h,v,t⟩⟩

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed a (g*u) (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ (Seventh d ∨ (9∣d ∧ Fifth d ∧ FifthPoint d))) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|⟨r,v|⟨a,b,c⟩⟩
  · exact .inl p.two
  · exact .inr ⟨r,.inl v⟩
  exact .inr ⟨r,.inr ⟨a,b,c.fifth⟩⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.left_over
#print axioms A366724.Redwood.physical
#print axioms A366724.Redwood.all_ratios
#print axioms A366724.Redwood.integer_case
end
