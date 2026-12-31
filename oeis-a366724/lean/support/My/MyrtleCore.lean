import VelvetAll

/- MyrtleDen -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem cast_v {v : ℤ} : (v:ZMod v.natAbs)=0 :=
  (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (Int.natAbs_dvd.mpr dvd_rfl)

theorem v_dvd (h : (u:ZMod v.natAbs)=0) : v∣u :=
  Int.natAbs_dvd.mp ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h)

theorem mod_v (d u v : ℤ) :
    (↑(F d u v):ZMod v.natAbs)=u^3 ∧
    (↑(L d u v):ZMod v.natAbs)=3*u^2 ∧
    (↑(psi d u v):ZMod v.natAbs)= -3*u^4 := by
  rw [psi_sq]
  unfold F L
  push_cast
  rw [cast_v]
  constructor
  · ring
  constructor <;> ring

theorem unit_den (c : IsCoprime u v) (p : 0<v) (e : psi d u v=0) : v=1 := by
  have i := (mod_v d u v).2.2
  rw [e,Int.cast_zero] at i
  have q : v∣3 := by
    apply c.symm.pow_right.dvd_of_dvd_mul_right (z:=u^4)
    apply v_dvd
    push_cast
    linear_combination i
  have a : v = 1 ∨ v = 3 := by
    have t : v.natAbs ∣ 3 := Int.natAbs_dvd_natAbs.mpr q
    rcases (show Nat.Prime 3 by decide).eq_one_or_self_of_dvd _ t with x|x <;> omega
  refine a.resolve_right (fun x ↦ ?_)
  have j := (at_three (d:=d) c (show 3∣v by omega)).2.1
  exact j (by rw [e];exact dvd_zero _)

def test256 (i : ℕ) := !decide (room i) ||
  tests (fun x ↦ decide (psi i x 1 % 256 ≠ 0)) 256

def word (n : ℕ) (x : ℤ) := (x%n).toNat

theorem word_eq (n : ℕ) (i : 0<n) (x : ℤ) : (word n x:ℤ) = x%n := by
  unfold word
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))

theorem word_lt (n : ℕ) (i : 0<n) (x : ℤ) : word n x<n := by
  have y := word_eq n i x
  have t := Int.emod_lt_of_pos x (show (0:ℤ)<n by omega)
  omega

theorem room256 (h : room d) : room (word 256 d) := by
  rw [word_eq _ (by decide)]
  unfold room at *
  omega

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.cast_v
#print axioms A366724.Myrtle.Curve.mod_v
#print axioms A366724.Myrtle.Curve.unit_den
#print axioms A366724.Myrtle.Curve.room256
end

/- MyrtleTorsion -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

set_option maxRecDepth 12000 in
set_option maxHeartbeats 24000000 in
theorem checked256 : tests test256 256=true := by decide +kernel

theorem psi_ne (h : room d) (u : ℤ) : psi d u 1 ≠ 0 := by
  have t := tests_sound checked256 _ (word_lt 256 (by decide) d)
  simp only [test256,room256 h,decide_true,Bool.not_true,Bool.false_or] at t
  have z := tests_sound t _ (word_lt 256 (by decide) u)
  intro e
  apply of_decide_eq_true z
  rw [← Int.dvd_iff_emod_eq_zero]
  change (↑(256:ℕ):ℤ) ∣ _
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  have g := congrArg (Int.cast (R:=ZMod 256)) e
  have cast256 (x : ℤ) : (↑(word 256 x:ℤ):ZMod 256)=(x:ZMod 256) := by
    rw [word_eq _ (by decide)]
    exact ZMod.intCast_mod x 256
  unfold psi N F a b at g ⊢
  simp only [Int.cast_mul,Int.cast_pow,Int.cast_sub,Int.cast_add,Int.cast_neg,Int.cast_zero,
    cast256] at g ⊢
  exact g

theorem different (h : 480<d) (r : room d) (q : R≠0) : coord (R+R) ≠ coord R := by
  intro e
  obtain ⟨P,t,_,_⟩ := recover h q
  have w := twice_base h q t (t.trans e.symm)
  have z : psi d P.u P.v=0 := by
    apply mul_right_cancel₀ P.vp.ne'
    unfold Double at w
    unfold psi
    linear_combination -w
  rw [unit_den P.cop P.vp z] at z
  exact psi_ne r P.u z

theorem no_three (h : 480<d) (r : room d) (e : (3:ℤ) • R=0) : R=0 := by
  by_contra q
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul] at e
  have y := eq_neg_of_add_eq_zero_left e
  exact different h r q ((congrArg coord y).trans (coord_neg _))

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.checked256
#print axioms A366724.Myrtle.Curve.psi_ne
#print axioms A366724.Myrtle.Curve.different
#print axioms A366724.Myrtle.Curve.no_three
end

/- MyrtleEquation -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def eqn (d u v k : ℤ) :=
  (v*k-u)*psi d u v^2 = 8*F d u v*(L d u v*psi d u v+8*F d u v^2)

def third (d u k : ℤ) := (u-k)*psi d u 1^2+8*F d u 1*(L d u 1*psi d u 1+8*F d u 1^2)

theorem integral (h : eqn d u v k) (p : 0<v) (c : IsCoprime u v) :
    v=1 ∧ third d u k=0 := by
  unfold eqn at h
  have m := congrArg (Int.cast (R:=ZMod v.natAbs)) h
  push_cast at m
  obtain ⟨i,j,r⟩ := mod_v d u v
  rw [i,j,r,cast_v] at m
  have t : v∣u^9 := by
    apply v_dvd
    push_cast
    linear_combination -m
  have f : IsUnit v := c.symm.pow_right.isUnit_of_dvd t
  have e : v=1 := by rcases Int.isUnit_iff.mp f with s|s <;> omega
  rw [e] at h
  refine ⟨e,?_⟩
  unfold third
  linear_combination -h

theorem first (x : third (3*d) u k=0) : 3∣u-29 := by
  have z := congrArg (Int.cast (R:=ZMod 3)) x
  have t : (↑(L (3*d) u 1):ZMod 3)=0 := by
    unfold L a
    push_cast
    rw [show (3:ZMod 3)=0 by decide]
    ring_nf
    decide
  have y : (↑(psi (3*d) u 1):ZMod 3)=0 := by
    rw [psi_sq]
    push_cast
    rw [t,show (12:ZMod 3)=0 by decide,zero_mul,zero_mul]
    decide
  unfold third at z
  push_cast at z
  rw [y,sq,zero_mul,mul_zero,mul_zero,zero_add,zero_add] at z
  have r : (↑(F (3*d) u 1):ZMod 3)=0 := by
    exact (show ∀ q : ZMod 3, 8*q*(8*q^2)=0 → q=0 by decide) _ z
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
  push_cast
  unfold F a b at r
  push_cast at r
  rw [show (3:ZMod 3)=0 by decide] at r
  ring_nf at r
  exact (show ∀ x : ZMod 3, 48778-x*2523+x^3=0 → x-29=0 by decide) _ r

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.integral
#print axioms A366724.Myrtle.Curve.first
end

/- MyrtleLift -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def rest (t z : ℤ) :=
    839808*t^18+2834352*t^16*z^1-27060480*t^16+322486272*t^15
    +559872*t^14*z^2-91329120*t^14*z^1+287743104*t^14+458348544*t^13*z^1
    -6869753856*t^13-629856*t^12*z^3-25707456*t^12*z^2+1086121224*t^12*z^1
    +24822561312*t^12-17915904*t^11*z^2-9267913728*t^11*z^1+44132235264*t^11
    +77760*t^10*z^4+14620176*t^10*z^3+416355552*t^10*z^2+5463748872*t^10*z^1
    -239691681832*t^10-28615680*t^9*z^3-572479488*t^9*z^2+63435244032*t^9*z^1
    -27152793600*t^9+29160*t^8*z^5+100224*t^8*z^4-105663240*t^8*z^3
    -3078827664*t^8*z^2-98799102661*t^8*z^1+773446329629*t^8+2985984*t^7*z^4
    +409715712*t^7*z^3+8339705856*t^7*z^2-102538242816*t^7*z^1-1449979168256*t^7
    -5184*t^6*z^6-670248*t^6*z^5-16389408*t^6*z^4-400459892*t^6*z^3
    +4515261720*t^6*z^2+426328078419*t^6*z^1+7323786964192*t^6+981504*t^5*z^5
    +19777536*t^5*z^4-1247209728*t^5*z^3-85493859840*t^5*z^2-1739580484608*t^5*z^1
    -1159720323072*t^5+648*t^4*z^7+54288*t^4*z^6+3668442*t^4*z^5
    +108603448*t^4*z^4+6874523621*t^4*z^3+90603150240*t^4*z^2+2768315872880*t^4*z^1
    +276480*t^3*z^6+7416576*t^3*z^5+58129920*t^3*z^4-18616200192*t^3*z^3
    -359913203712*t^3*z^2+72*t^2*z^8+348*t^2*z^7-74008*t^2*z^6
    +24591816*t^2*z^5+1249698624*t^2*z^4+12080420032*t^2*z^3+20736*t^1*z^7
    +400896*t^1*z^6+3*z^9

set_option maxHeartbeats 6400000 in
theorem expand_three (t z : ℤ) :
    third (3*t) (29+3*z) (29-8*t^2)=
      2187*(t^8-t^6*z+t^4*z^3+3*rest t z) := by
  unfold third psi N F L a b rest
  ring

theorem divisor9 (h : third (3*k) u (29-8*k^2)=0) : 9∣3*k := by
  obtain ⟨z,i⟩ := first h
  rw [show u=29+3*z by omega,expand_three] at h
  have p := (mul_eq_zero.mp h).resolve_left (by decide)
  have w := congrArg (Int.cast (R:=ZMod 3)) p
  push_cast at w
  rw [show (3:ZMod 3)=0 by decide,zero_mul,add_zero] at w
  have g : (k:ZMod 3)=0 :=
    (show ∀ x y : ZMod 3, x^8-x^6*y+x^4*y^3=0 → x=0 by decide) _ _ w
  have e : 3∣k := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp g
  omega

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.expand_three
#print axioms A366724.Myrtle.Curve.divisor9
end

/- MyrtleThird -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Third (d : ℤ) := ∃ R : (W d).Point, R ≠ 0 ∧ coord ((3:ℤ) • R)=tx d

def Exceptional (d : ℤ) := 9∣d ∧ Third d ∧
  ∃ x y : ℤ, rhs d x = y^2 ∧ third d x (29-8*(d/3)^2)=0

theorem three (h : 480<d) (g : room d) (q : R≠0) :
    let x := coord R
    let y := coord (R+R)
    (y-x)^2*(coord ((3:ℤ) • R)-x) =
      4*rhs (d:ℚ) x+2*(3*x^2+a (d:ℚ))*(y-x) ∧
    (y-x)^4*(coord ((3:ℤ) • R)-x)^2=16*rhs (d:ℚ) y*rhs (d:ℚ) x := by
  have w : R+R≠0 := fun e ↦ q (real_no_two h e)
  obtain ⟨u,v⟩ := trace_id h w q (different h g q)
  rw [add_sub_cancel_right] at u v
  dsimp only
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul]
  refine ⟨?_,v⟩
  unfold Yarrow.trace at u
  unfold rhs
  linear_combination u

theorem exceptional (h : 480<d) (r : room d) (t : Third d) : Exceptional d := by
  obtain ⟨R,q,e⟩ := t
  have j : 3∣d := Classical.byContradiction (fun f ↦ Velvet.no_preimage h f q e)
  obtain ⟨z,rfl⟩ := j
  obtain ⟨P,s,_,_⟩ := recover h q
  obtain ⟨I,j,_,_⟩ := recover h (show R+R≠0 from fun r ↦ q (real_no_two h r))
  have w := (three h r q).1
  rw [e,← s,← j] at w
  have v := trace_mul (twice_base h q s j) w
  have k : eqn (3*z) P.u P.v (29-8*z^2) := by
    unfold eqn
    apply Int.cast_injective (α:=ℚ)
    rw [show tx (3*z)=↑(29-8*z^2:ℤ) by unfold tx;push_cast;ring] at v
    push_cast at v ⊢
    exact v
  obtain ⟨n,x⟩ := integral k P.vp P.cop
  refine ⟨divisor9 x,⟨R,q,e⟩,P.u,P.w,?_,?_⟩
  · have t := P.eqn
    rw [n] at t
    simpa only [F,rhs,one_pow,mul_one] using t
  rwa [Int.mul_ediv_cancel_left _ (by decide : (3:ℤ)≠0)]

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.three
#print axioms A366724.Myrtle.Curve.exceptional
end

/- MyrtleCancel -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem no_trip (h : 480<d) (g : ¬Third d) (t : coord T=tx d)
    (e : (3:ℤ) • R=T) : False := by
  by_cases w : R=0
  · rw [w,zsmul_zero] at e
    have i : coord T<0 := by
      rw [t,tx,div_lt_iff₀ (by norm_num),zero_mul]
      exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) h.le 2])
    rw [← e] at i
    exact (lt_irrefl 0 i)
  exact g ⟨R,w,(congrArg coord e).trans t⟩

theorem cancel3 (h : 480<d) (g : ¬Third d) (r₀ : room d) (t : coord T=tx d)
    (m n : ℤ) (w : m≠0) (b : m • R=n • T) :
    ∃ i j : ℤ, IsCoprime 3 i ∧ i • R=j • T := by
  have p : Prime (3:ℤ) := by norm_num
  suffices y : ∀ k : ℕ, ∀ a b : ℤ, a.natAbs≤k → a≠0 → a • R=b • T →
      ∃ i j : ℤ, IsCoprime 3 i ∧ i • R=j • T from y _ m n le_rfl w b
  intro l
  induction l with
  | zero => intro a b u e _;omega
  | succ l ih =>
    intro a b v u r
    by_cases f : 3∣a
    case neg => exact ⟨a,b,p.coprime_iff_not_dvd.mpr f,r⟩
    obtain ⟨k,rfl⟩ := f
    rw [mul_zsmul] at r
    have y : 3∣b := by
      by_contra a
      obtain ⟨i,j,z⟩ := p.coprime_iff_not_dvd.mpr a
      apply no_trip h g t (R:=i • T+j • (k • R))
      rw [zsmul_add,zsmul_comm _ i 3,zsmul_comm (k • R) j 3,r,
          ← mul_zsmul,← mul_zsmul,← add_zsmul,z,one_zsmul]
    obtain ⟨q,rfl⟩ := y
    rw [mul_zsmul] at r
    obtain ⟨i,j,x,y⟩ := ih k q (by omega) (by omega)
      (sub_eq_zero.mp (no_three h r₀ (by rw [zsmul_sub,r,sub_self])))
    exact ⟨i,j,x,y⟩

theorem must_triple [Fact p.Prime] (h : 480<d) (g : ¬Third d) (r₀ : room d) (t : coord T=tx d)
    (a : Node d r) (b : ¬singular r T) (e : R ∈ lane T)
    (c : singular r R) : singular r ((3:ℤ) • R) := by
  obtain ⟨m,n,⟨i,f⟩,o⟩ := e
  obtain ⟨u,v,⟨x,y,z⟩,w⟩ := cancel3 h g r₀ t m n (by omega) o
  by_contra l
  have j := a.mul_away h b v
  rw [← w] at j
  have k := a.away h (a.mul_away h l x) (a.mul_away h j y)
  rw [← mul_zsmul,← mul_zsmul,← add_zsmul,z,one_zsmul] at k
  exact k c

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.no_trip
#print axioms A366724.Myrtle.Curve.cancel3
#print axioms A366724.Myrtle.Curve.must_triple
end

/- MyrtleLocal -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem prod_triple (h : 480<d) (g : room d) (q : R≠0)
    (e : P.X=coord R) (f : I.X=coord (R+R)) (l : J₀.X=coord ((3:ℤ) • R)) :
    (I.u*P.v-P.u*I.v)^4*(J₀.u*P.v-P.u*J₀.v)^2 =
      (2*P.w*(2*I.w))^2*P.v^3*I.v*J₀.v^2 := by
  have k := (three h g q).2
  rw [← l,← e,← f] at k
  have a : P.X*P.v=P.u := div_mul_cancel₀ _ (by exact_mod_cast P.vp.ne')
  have b : I.X*I.v=I.u := div_mul_cancel₀ _ (by exact_mod_cast I.vp.ne')
  have c : J₀.X*J₀.v=J₀.u := div_mul_cancel₀ _ (by exact_mod_cast J₀.vp.ne')
  have u : rhs (d:ℚ) P.X*(P.v:ℚ)^3=(P.w:ℚ)^2 := by
    rw [Base.X,homogeneous (u:=P.u) d P.vp,P.eqn,Int.cast_pow]
  have v : rhs (d:ℚ) I.X*(I.v:ℚ)^3=(I.w:ℚ)^2 := by
    rw [Base.X,homogeneous (u:=I.u) d I.vp,I.eqn,Int.cast_pow]
  apply Int.cast_injective (α:=ℚ)
  push_cast
  rw [← a,← b,← c,mul_pow (2*↑P.w:ℚ),mul_pow (2:ℚ) (↑P.w),
    mul_pow (2:ℚ) (↑I.w),← u,← v]
  linear_combination (P.v:ℚ)^6*I.v^4*J₀.v^2*k

theorem split_square [Fact p.Prime] (h : 480<d) (g : room d) (q : R≠0)
    (e : P.X=coord R) (f : I.X=coord (R+R)) (l : J₀.X=coord ((3:ℤ) • R))
    (a : (P.u:ZMod p)=r*P.v) (b : (I.u:ZMod p)=r*I.v)
    (c : (J₀.u:ZMod p)=r*J₀.v) :
    (p:ℤ)^2∣2*P.w ∨ (p:ℤ)^2∣2*I.w := by
  have z := prod_triple h g q e f l
  have v : (p:ℤ)^6 ∣ (2*P.w*(2*I.w))^2*P.v^3*I.v*J₀.v^2 := by
    rw [← z,show (p:ℤ)^6=(p:ℤ)^4*(p:ℤ)^2 by ring]
    exact mul_dvd_mul (pow_dvd_pow_of_dvd (det_dvd b a) 4)
      (pow_dvd_pow_of_dvd (det_dvd c a) 2)
  have k := (cop_den a).pow_left.pow_right.dvd_of_dvd_mul_right
    ((cop_den b).pow_left.dvd_of_dvd_mul_right
      ((cop_den c).pow_left.pow_right.dvd_of_dvd_mul_right v))
  apply split_cube (Int.prime_iff_natAbs_prime.mpr (by rw [Int.natAbs_natCast];exact Fact.out))
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  rw [← pow_mul]
  exact k

theorem force (h : 480<d) (g : ¬Third d) (h₀ : room d) (t : coord T=tx d) (v : R∈lane T)
    (b : R≠0) (e : P.u=(coord R).num) (f : P.v=(coord R).den) (x : P.X=coord R)
    (q : p.Prime) (l : (p:ℤ)∣overlap P) (a : ¬ram p d) : Fifth d := by
  have : Fact p.Prime := ⟨q⟩
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr l
  obtain ⟨s,u⟩ := common P (nonzero a).1 z
  obtain ⟨root,c,w⟩ := make_node P s u
  have r₀ : singular root R := by
    refine ⟨b,?_⟩
    rw [e,f,Int.cast_natCast] at w
    exact w
  have y := fixed_away c a t
  have r₁ := must_double h c y v r₀
  have r₂ := must_triple h g h₀ t c y v r₀
  have k₀ := (lane T).add_mem v v
  have r₃ := must_double h c y k₀ r₁
  obtain ⟨I,m,i,j⟩ := recover h r₁.1
  obtain ⟨J₀,m₁,i₁,j₁⟩ := recover h r₂.1
  obtain ⟨J₂,m₂,i₂,j₂⟩ := recover h r₃.1
  have k : (I.u:ZMod p)=root*I.v := by rw [i,j,Int.cast_natCast];exact r₁.2
  have d₁ : (J₀.u:ZMod p)=root*J₀.v := by rw [i₁,j₁,Int.cast_natCast];exact r₂.2
  have d₂ : (J₂.u:ZMod p)=root*J₂.v := by rw [i₂,j₂,Int.cast_natCast];exact r₃.2
  have o := twice_base h b x m
  have n := twice_base h r₁.1 m m₂
  rcases split_square h h₀ b x m m₁ w k d₁ with l|l
  · exact fifth q a (local_bound h t v b e f o i j) (second_factor o k l)
  exact fifth q a (local_bound h t k₀ r₁.1 i j n i₂ j₂) (second_factor n d₂ l)


theorem special (g : 480<d) (h : ¬Third d) (u : room d) (s : ¬Fifth d)
    (x : Relevant d k) (q : p.Prime) (l : (p:ℤ)∣k) : ram p d := by
  obtain ⟨T,R,P,t,m,n,b,c,v,rfl⟩ := x
  exact Classical.byContradiction (fun a ↦ s (force g h u t m n b c v q l a))

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.prod_triple
#print axioms A366724.Myrtle.Curve.split_square
#print axioms A366724.Myrtle.Curve.force
#print axioms A366724.Myrtle.Curve.special
end

/- MyrtlePowers -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem powers (g : 480<d) (w : ¬Third d) (y : room d) (x : ¬Fifth d) (h : Relevant d j)
    (u : k∣j) (f : Weight d k) : k.natAbs ∣ 8*(mass d).natAbs^2 := by
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro p n q z
  by_cases m : n=0
  · rw [m,pow_zero];exact one_dvd _
  have a : (p:ℤ) ∣ k := Int.natCast_dvd.mpr
    (by simpa using Nat.pow_dvd_of_le_of_pow_dvd (show 1≤n by omega) z)
  by_cases e : p=2
  · subst p
    have l : n≤3 := by
      by_contra! t
      exact (two_test f).1 (Int.natCast_dvd.mpr (Nat.pow_dvd_of_le_of_pow_dvd t z))
    exact dvd_mul_of_dvd_left (show 2^n∣8 from pow_dvd_pow 2 l) _
  by_cases i : p=3
  · subst p
    have v : n≤1 := by
      by_contra! t
      exact (three_test f).1 (Int.natCast_dvd.mpr (Nat.pow_dvd_of_le_of_pow_dvd t z))
    have h₃ := (three_test f).2 a
    have b : (3:ℤ) ∣ mass d := by
      unfold mass part
      rw [sub_zero,if_pos h₃]
      repeat' apply dvd_mul_of_dvd_left
      exact dvd_rfl
    have c : 3∣(mass d).natAbs := Int.natCast_dvd.mp b
    rw [show n=1 by omega,pow_one]
    exact dvd_mul_of_dvd_right (dvd_pow c (by decide)) _
  have l : 5≤p := by
    by_contra! t
    interval_cases p <;> first | omega | revert q;decide
  have v : n≤2 := by
    by_contra! t
    have i : (p:ℤ)^3∣k := by
      rw [← Nat.cast_pow,Int.natCast_dvd]
      exact Nat.pow_dvd_of_le_of_pow_dvd t z
    have e₀ := (pow_dvd_pow_of_dvd i 2).trans f.divides
    rw [← pow_mul] at e₀
    exact x ⟨p,q,l,(pow_dvd_pow (p:ℤ) (show 5≤3*2 by decide)).trans e₀⟩
  have b : p∣cap d := by
    rcases options f (special g w y x h q (a.trans u)) q l a with
      ⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩
    · exact cap29 b
    · exact cap5 b
    · exact cap659 b
    exact cap331553 b
  exact dvd_mul_of_dvd_right ((pow_dvd_pow p v).trans (pow_dvd_pow_of_dvd (into_mass q l b) 2)) _

theorem control (g : 480<d) (w : ¬Third d) (y : room d) (x : ¬Fifth d) (h : Relevant d j)
    (u : k∣j) (f : Weight d k) :
    d^10 < (2048*magnitude (mass d) d)^3 := by
  have z := powers g w y x h u f
  have a : k^2 ∣ limit (mass d) := by
    have i := Int.natCast_dvd_natCast.mpr z
    rw [Nat.cast_mul,Nat.cast_pow,Int.natAbs_sq,Nat.cast_ofNat] at i
    rw [show limit (mass d)=(8*mass d^2)^2 by unfold limit;ring]
    exact (Int.pow_dvd_pow_iff (n:=2) (by decide)).mpr
      ((Int.natAbs_dvd.mp i))
  have i : k^2∣magnitude (mass d) d := by
    unfold magnitude
    rw [← Int.natAbs_sq,← Nat.cast_pow,Int.natCast_dvd_natCast]
    exact Int.dvd_gcd (by rw [Nat.cast_pow,Int.natAbs_sq];exact f.divides) (by rwa [Nat.cast_pow,Int.natAbs_sq])
  have e : 0 < magnitude (mass d) d := by
    unfold magnitude
    exact_mod_cast Int.gcd_pos_of_ne_zero_right _ (by unfold limit;have := mass_pos d;positivity)
  exact f.size.trans_le (pow_le_pow_left₀ (by positivity)
    (mul_le_mul_of_nonneg_left (Int.le_of_dvd e i) (by decide)) 3)

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.powers
#print axioms A366724.Myrtle.Curve.control
end

/- MyrtleGap -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem no519 {a : ℤ} (p : 0<a) (q : 0<u)
    (f : Fork.AP a u d 1) (h : 1000000 < 2*u+d) : d ≠ 519 := by
  rintro rfl
  have e : 499000 ≤ u := by omega
  have l : 249000000000 ≤ Fork.M u 519 := by
    unfold Fork.M
    nlinarith only [e]
  have t := Sable.equation f
  have y : 100*519^2 ≤ Fork.M u 519 := by omega
  have r := Sable.rise (by decide) y (Sable.small p q (by decide)) t
  have k := Sable.size (by decide) y r t
  have g := Sable.pos_index (by decide) y r t
  have m : 1 ≤ Sable.index 519 (Sable.shift a u 519) := by omega
  linarith only [k,mul_le_mul l m (by decide) (by omega)]

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.no519
end

/- MyrtleIndex -/
section
namespace A366724.Myrtle.Curve
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def count (m : ℤ) : ℕ :=
  if m=3 then 0 else
  if m=15 then 27 else
  if m=87 then 78 else
  if m=435 then 115 else
  if m=1977 then 156 else
  if m=9885 then 215 else
  if m=57333 then 307 else
  if m=286665 then 423 else
  if m=994659 then 543 else
  if m=4973295 then 749 else
  if m=28845111 then 1065 else
  if m=144225555 then 1469 else
  if m=655480281 then 1988 else
  if m=3277401405 then 2744 else
  if m=19008928149 then 3900 else
  if m=95044640745 then 5381 else
  0

def keep (m : ℤ) (i : ℕ) :=
  let x := Velvet.option m i
  decide (x=519) || decide (x=1071) || !decide (room x) ||
    decide ((2048*magnitude m x)^3 ≤ x^10)

def passes (m : ℤ) :=
  decide ((2048*limit m)^3 ≤ (Velvet.option m (count m))^10) &&
    tests (keep m) (count m)

theorem outside (h : 480<d) (g : 0<m) (e : m∣d-offset)
    (s : d≠519) (q : d≠1071) (r : room d) (p : passes m=true) :
    (2048*magnitude m d)^3 ≤ d^10 := by
  rw [passes,Bool.and_eq_true,decide_eq_true_eq] at p
  obtain ⟨i,b⟩ := interval h g e
  rcases lt_or_ge i (count m) with z|z
  · have t := tests_sound p.2 _ z
    simpa only [keep,← b,s,q,decide_false,Bool.false_or,r,decide_true,Bool.not_true,
      decide_eq_true_eq] using t
  have a : 0 ≤ Velvet.option m (count m) := by
    unfold Velvet.option floorAt
    have := Int.emod_nonneg (offset-481) g.ne'
    linarith [mul_nonneg g.le (show (0:ℤ) ≤ count m by positivity)]
  have y : Velvet.option m (count m) ≤ d := by
    rw [b]
    unfold Velvet.option
    exact add_le_add_right (mul_le_mul_of_nonneg_left (by exact_mod_cast z) g.le) _
  have l : magnitude m d ≤ limit m :=
    Int.le_of_dvd (by unfold limit;positivity) (Int.gcd_dvd_right _ _)
  exact le_trans (pow_le_pow_left₀ (by unfold magnitude;positivity)
    (mul_le_mul_of_nonneg_left l (by decide : (0:ℤ)≤2048)) 3)
    (p.1.trans (pow_le_pow_left₀ a y 10))

end
end A366724.Myrtle.Curve
#print axioms A366724.Myrtle.Curve.outside
end


