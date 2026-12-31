import CloverAll

/- VelvetPsi -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def psi (d u v : ℤ) := N d u v-4*F d u v*u

theorem psi_sq (d u v : ℤ) : psi d u v = L d u v^2 - 12*F d u v*u := by
  rw [psi,derivative];ring


theorem unit_three (g : ¬(3:ℤ) ∣ d) (v₀ : ¬ (3:ℤ) ∣ v) :
    ¬ (3:ℤ) ∣ psi d u v := by
  intro e
  have i : (d:ZMod 3)≠0 := mt (ZMod.intCast_zmod_eq_zero_iff_dvd d 3).mp g
  have j : (v:ZMod 3)≠0 := mt (ZMod.intCast_zmod_eq_zero_iff_dvd v 3).mp v₀
  rw [psi_sq] at e
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd (L d u v^2-12*F d u v*u) 3).mpr e
  unfold L at t
  push_cast at t
  have k : (↑(a d):ZMod 3) ≠ 0 := by
    unfold a;push_cast
    exact (show ∀ x : ZMod 3, x≠0 → a x ≠ 0 by decide) d i
  rw [show (3:ZMod 3)=0 by decide,zero_mul,zero_add,show (12:ZMod 3)=0 by decide,
    zero_mul,zero_mul,sub_zero] at t
  exact (show ∀ x y : ZMod 3, y≠0 → x≠0 → (x*y^2)^2=0 → False by decide) _ _ j k t

theorem at_three (c : IsCoprime u v) (e : (3:ℤ)∣v) :
    3∣psi d u v ∧ ¬9∣psi d u v ∧ ¬3∣F d u v := by
  have n : ¬ (3:ℤ)∣u := fun t ↦ (by decide : ¬ IsUnit (3:ℤ)) (c.isUnit_of_dvd' t e)
  have l : 3∣L d u v := by
    unfold L
    exact dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_right (dvd_pow e (by decide)) _)
  have f : ¬3∣F d u v := by
    intro t
    have r := (ZMod.intCast_zmod_eq_zero_iff_dvd (F d u v) 3).mpr t
    unfold F at r;push_cast at r
    rw [(ZMod.intCast_zmod_eq_zero_iff_dvd v 3).mpr e] at r
    have y : (u:ZMod 3)^3=0 := by simpa using r
    exact n ((ZMod.intCast_zmod_eq_zero_iff_dvd u 3).mp
      ((show ∀ x : ZMod 3, x^3=0 → x=0 by decide) _ y))
  rw [psi_sq]
  refine ⟨dvd_sub (dvd_pow l (by decide)) ?_,?_,f⟩
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide) _) _
  intro x
  have t : 9 ∣ 12*F d u v*u :=
    (dvd_sub_right (show 9∣L d u v^2 from pow_dvd_pow_of_dvd l 2)).mp x
  have z : 3 ∣ 4*F d u v*u := by
    have h : 9 ∣ 3*(4*F d u v*u) := by convert t using 1;ring
    omega
  have w : Prime (3:ℤ) := by norm_num
  exact f ((w.dvd_mul.mp ((w.dvd_mul.mp z).resolve_right n)).resolve_left (by decide))

end
end A366724.Velvet
#print axioms A366724.Velvet.psi_sq
#print axioms A366724.Velvet.unit_three
#print axioms A366724.Velvet.at_three
end

/- VelvetTrace -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem distinct (h : 480<d) (g : ¬3∣d) (q : R≠0) : coord (R+R) ≠ coord R := by
  intro e
  obtain ⟨P,t,_,_⟩ := recover h q
  have w := twice_base h q t (t.trans e.symm)
  have z : psi d P.u P.v=0 := by
    apply mul_right_cancel₀ P.vp.ne'
    unfold Double at w
    unfold psi
    linear_combination -w
  by_cases i : (3:ℤ)∣P.v
  · exact (at_three (d:=d) P.cop i).2.1 (z.symm ▸ dvd_zero _)
  exact unit_three (u:=P.u) g i (z.symm ▸ dvd_zero _)

theorem no_three (h : 480<d) (g : ¬3∣d) (e : (3:ℤ) • R=0) : R=0 := by
  by_contra q
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul] at e
  have y := eq_neg_of_add_eq_zero_left e
  exact distinct h g q ((congrArg coord y).trans (coord_neg _))

theorem trace_id (h : 480<d) (r : R≠0) (s : S≠0) (e : coord R≠coord S) :
    (coord R-coord S)^2*(coord (R+S)+coord (R-S))=2*Yarrow.trace d (coord R) (coord S) ∧
    (coord R-coord S)^4*(coord (R+S)-coord (R-S))^2=
       16*rhs (d:ℚ) (coord R)*rhs (d:ℚ) (coord S) := by
  obtain ⟨x,y,p,rfl⟩ := real_affine h r
  obtain ⟨z,t,q,rfl⟩ := real_affine h s
  change x≠z at e
  rw [sub_eq_add_neg (real_pt h p) (real_pt h q),real_negate,real_addition h p q e,
    real_addition h p (show (-t)^2=rhs (d:ℚ) z by rw [neg_sq,q]) e]
  refine ⟨(double_sign p q e).2,?_⟩
  change (x-z)^4*(step x y z t-step x y z (-t))^2=16*rhs (d:ℚ) x*rhs (d:ℚ) z
  have a := expand p q e
  have b := expand p (show (-t)^2=rhs (d:ℚ) z by rw [neg_sq,q]) e
  have c : (x-z)^2*(step x y z t-step x y z (-t))= -4*y*t := by linear_combination a-b
  rw [show (4:ℕ)=2*2 by rfl,pow_mul,← mul_pow,c,← p,← q]
  ring

end
end A366724.Velvet
#print axioms A366724.Velvet.distinct
#print axioms A366724.Velvet.no_three
#print axioms A366724.Velvet.trace_id
end

/- VelvetTriple -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem triple (h : 480<d) (g : ¬3∣d) (q : R≠0) :
    let x := coord R
    let y := coord (R+R)
    (y-x)^2*(coord ((3:ℤ) • R)-x) =
      4*rhs (d:ℚ) x+2*(3*x^2+a (d:ℚ))*(y-x) ∧
    (y-x)^4*(coord ((3:ℤ) • R)-x)^2=16*rhs (d:ℚ) y*rhs (d:ℚ) x := by
  have w : R+R≠0 := fun e ↦ q (real_no_two h e)
  obtain ⟨u,v⟩ := trace_id h w q (distinct h g q)
  rw [add_sub_cancel_right] at u v
  dsimp only
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul]
  refine ⟨?_,v⟩
  unfold Yarrow.trace at u
  unfold rhs
  linear_combination u

theorem diff (w : Double I P) :
    4*(F d P.u P.v:ℚ)*P.v*(I.X-P.X)=psi d P.u P.v := by
  have i : I.X*I.v=I.u := div_mul_cancel₀ _ (by exact_mod_cast I.vp.ne')
  have j : P.X*P.v=P.u := div_mul_cancel₀ _ (by exact_mod_cast P.vp.ne')
  unfold Double at w
  have e := congrArg (Int.cast (R:=ℚ)) w
  simp only [Int.cast_mul,Int.cast_ofNat] at e
  rw [← i] at e
  have t : 4*(F d P.u P.v:ℚ)*P.v*I.X=N d P.u P.v := by
    apply mul_right_cancel₀ (show (I.v:ℚ)≠0 by exact_mod_cast I.vp.ne')
    linear_combination e
  unfold psi
  rw [Int.cast_sub,Int.cast_mul,Int.cast_mul,Int.cast_ofNat]
  linear_combination t-4*(F d P.u P.v:ℚ)*j

theorem trace_mul (w : Double I P)
    (t : (I.X-P.X)^2*(x-P.X)=4*rhs (d:ℚ) P.X+2*(3*P.X^2+a (d:ℚ))*(I.X-P.X)) :
    ((P.v:ℚ)*x-P.u)*(psi d P.u P.v:ℚ)^2=
      8*(F d P.u P.v:ℚ)*((L d P.u P.v:ℚ)*psi d P.u P.v+8*(F d P.u P.v:ℚ)^2) := by
  have i : P.X*P.v=P.u := div_mul_cancel₀ _ (by exact_mod_cast P.vp.ne')
  have e : (3*P.X^2+a (d:ℚ))*(P.v:ℚ)^2=(L d P.u P.v:ℤ) := by
    unfold L a
    push_cast
    rw [← i]
    ring
  have u : rhs (d:ℚ) P.X*(P.v:ℚ)^3=(F d P.u P.v:ℤ) := homogeneous _ P.vp
  rw [← diff w,← i,← e,← u]
  linear_combination 16*(rhs (d:ℚ) P.X)^2*P.v^9*t

end
end A366724.Velvet
#print axioms A366724.Velvet.triple
#print axioms A366724.Velvet.diff
#print axioms A366724.Velvet.trace_mul
end

/- VelvetDivision -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem denominators (g : ¬3∣d) (c : IsCoprime u v) :
    (v*(261-8*d^2)-9*u)*psi d u v^2 ≠
      9*(8*F d u v*(L d u v*psi d u v+8*F d u v^2)) := by
  intro e
  have h : Prime (3:ℤ) := by norm_num
  by_cases i : (3:ℤ)∣v
  · obtain ⟨r,_,s⟩ := at_three (d:=d) c i
    have b : 3∣v*(261-8*d^2)-9*u :=
      dvd_sub (dvd_mul_of_dvd_left i _) (dvd_mul_of_dvd_left (by decide) _)
    have y : 27∣(v*(261-8*d^2)-9*u)*psi d u v^2 :=
      mul_dvd_mul b (pow_dvd_pow_of_dvd r 2)
    rw [e] at y
    have z : 3∣8*F d u v*(L d u v*psi d u v+8*F d u v^2) := by omega
    have n : ¬3∣8*F d u v :=
      fun a ↦ s ((h.dvd_mul.mp a).resolve_left (by decide))
    have f := (dvd_add_right (dvd_mul_of_dvd_right r (L d u v))).mp
      ((h.dvd_mul.mp z).resolve_left n)
    exact s (h.dvd_of_dvd_pow ((h.dvd_mul.mp f).resolve_left (by decide)))
  have k := unit_three (u:=u) g i
  have z : 3∣(v*(261-8*d^2)-9*u)*psi d u v^2 := by
    rw [e];exact dvd_mul_of_dvd_left (by decide) _
  have a := (h.dvd_mul.mp z).resolve_right (fun l ↦ k (h.dvd_of_dvd_pow l))
  have t : 3∣v*(261-8*d^2) := by omega
  have f := (h.dvd_mul.mp t).resolve_left i
  have w : 3∣8*d^2 := by omega
  exact g (h.dvd_of_dvd_pow ((h.dvd_mul.mp w).resolve_left (by decide)))

theorem no_preimage (h : 480<d) (g : ¬3∣d) (q : R≠0) :
    coord ((3:ℤ) • R) ≠ tx d := by
  intro e
  obtain ⟨P,s,_,_⟩ := recover h q
  obtain ⟨I,j,_,_⟩ := recover h (show R+R≠0 from fun r ↦ q (real_no_two h r))
  have w := (triple h g q).1
  rw [e,← s,← j] at w
  have v := trace_mul (twice_base h q s j) w
  apply denominators g P.cop
  apply Int.cast_injective (α:=ℚ)
  unfold tx at v
  push_cast at v ⊢
  linear_combination 9*v

end
end A366724.Velvet
#print axioms A366724.Velvet.denominators
#print axioms A366724.Velvet.no_preimage
end

/- VelvetCancel -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem no_trip (h : 480<d) (g : ¬3∣d) (t : coord T=tx d)
    (e : (3:ℤ) • R=T) : False := by
  by_cases w : R=0
  · rw [w,zsmul_zero] at e
    have i : coord T<0 := by
      rw [t,tx,div_lt_iff₀ (by norm_num),zero_mul]
      exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) h.le 2])
    rw [← e] at i
    exact (lt_irrefl 0 i)
  exact no_preimage h g w ((congrArg coord e).trans t)

theorem cancel3 (h : 480<d) (g : ¬3∣d) (t : coord T=tx d)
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
      (sub_eq_zero.mp (no_three h g (by rw [zsmul_sub,r,sub_self])))
    exact ⟨i,j,x,y⟩

theorem must_triple [Fact p.Prime] (h : 480<d) (g : ¬3∣d) (t : coord T=tx d)
    (a : Node d r) (b : ¬singular r T) (e : R ∈ lane T)
    (c : singular r R) : singular r ((3:ℤ) • R) := by
  obtain ⟨m,n,⟨i,f⟩,o⟩ := e
  obtain ⟨u,v,⟨x,y,z⟩,w⟩ := cancel3 h g t m n (by omega) o
  by_contra l
  have j := a.mul_away h b v
  rw [← w] at j
  have k := a.away h (a.mul_away h l x) (a.mul_away h j y)
  rw [← mul_zsmul,← mul_zsmul,← add_zsmul,z,one_zsmul] at k
  exact k c

end
end A366724.Velvet
#print axioms A366724.Velvet.no_trip
#print axioms A366724.Velvet.cancel3
#print axioms A366724.Velvet.must_triple
end

/- VelvetProduct -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem prod_triple (h : 480<d) (g : ¬3∣d) (q : R≠0)
    (e : P.X=coord R) (f : I.X=coord (R+R)) (l : J₀.X=coord ((3:ℤ) • R)) :
    (I.u*P.v-P.u*I.v)^4*(J₀.u*P.v-P.u*J₀.v)^2 =
      (2*P.w*(2*I.w))^2*P.v^3*I.v*J₀.v^2 := by
  have k := (triple h g q).2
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

theorem det_dvd {P I : Base d} (a : (I.u:ZMod p)=r*I.v) (b : (P.u:ZMod p)=r*P.v) :
    (p:ℤ) ∣ I.u*P.v-P.u*I.v := by
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
  push_cast
  rw [a,b]
  ring

end
end A366724.Velvet
#print axioms A366724.Velvet.prod_triple
#print axioms A366724.Velvet.det_dvd
end

/- VelvetSquare -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem cop_den (f : (P.u:ZMod p)=r*P.v) : IsCoprime (p:ℤ) P.v := by
  have z : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr
    (by rw [Int.natAbs_natCast];exact Fact.out)
  exact z.coprime_iff_not_dvd.mpr
    (mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (coord_nonzero P.cop f))

omit [Fact p.Prime] in
theorem split_cube {a b q : ℤ} (g : Prime q) (e : q^3 ∣ a*b) :
    q^2∣a ∨ q^2∣b := by
  by_cases t : q∣a
  case neg =>
    have d := g.coprime_iff_not_dvd.mpr t
    exact .inr ((pow_dvd_pow _ (by decide : 2≤3)).trans (d.pow_left.dvd_of_dvd_mul_left e))
  obtain ⟨i,rfl⟩ := t
  rw [show q^3=q*q^2 by ring,mul_assoc] at e
  have v := Int.dvd_of_mul_dvd_mul_left g.ne_zero e
  by_cases l : q∣i
  · left
    rw [sq]
    exact mul_dvd_mul_left _ l
  exact .inr ((g.coprime_iff_not_dvd.mpr l).pow_left.dvd_of_dvd_mul_left v)

theorem split_square (h : 480<d) (g : ¬3∣d) (q : R≠0)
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

theorem double_derivative (a : Double I P) :
    (L d P.u P.v)^2*I.v = (2*P.w)^2*(P.v*I.u+2*P.u*I.v) := by
  rw [derivative,show (2*P.w)^2=4*F d P.u P.v by rw [P.eqn];ring]
  unfold Double at a
  linear_combination -a

theorem second_factor (a : Double I P) (b : (I.u:ZMod p)=r*I.v)
    (w : (p:ℤ)^2∣2*P.w) : (p:ℤ)^2∣overlap P := by
  have l : (p:ℤ)^2∣L d P.u P.v := by
    apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    apply (cop_den b).pow_left.pow_left.dvd_of_dvd_mul_right
    rw [double_derivative a]
    exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd w _) _
  unfold overlap
  rw [← Nat.cast_pow,Int.natCast_dvd_natCast]
  exact Int.dvd_gcd (by rwa [Nat.cast_pow]) (by rwa [Nat.cast_pow])

end
end A366724.Velvet
#print axioms A366724.Velvet.cop_den
#print axioms A366724.Velvet.split_cube
#print axioms A366724.Velvet.split_square
#print axioms A366724.Velvet.double_derivative
#print axioms A366724.Velvet.second_factor
end

/- VelvetFifth -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Fifth (d : ℤ) := ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^5 ∣ Clover.form d

theorem regular_p (q : p.Prime) (z : ¬ram p d) :
    5≤p ∧ IsCoprime (p:ℤ) (16*d^2) := by
  have a : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr (by rwa [Int.natAbs_natCast])
  have c : IsCoprime (p:ℤ) (6*d) :=
    a.coprime_iff_not_dvd.mpr (fun t ↦ z (.inl t))
  have h : IsCoprime (p:ℤ) 2 := c.of_isCoprime_of_dvd_right
    (dvd_mul_of_dvd_left (by decide) _)
  refine ⟨?_,(h.pow_right (n:=4)).mul_right
    ((c.of_isCoprime_of_dvd_right (dvd_mul_left d 6)).pow_right (n:=2))⟩
  have v : ¬p ∣ 6 := by
    intro e
    exact z (.inl (dvd_mul_of_dvd_left (show (p:ℤ)∣6 by exact_mod_cast e) _))
  by_contra! t
  interval_cases p <;> first | omega | revert q;decide

theorem fifth (q : p.Prime) (z : ¬ram p d) (w : Local d k)
    (f : (p:ℤ)^2 ∣ k) : Fifth d := by
  obtain ⟨a,e⟩ := regular_p q z
  refine ⟨p,q,a,e.pow_left.dvd_of_dvd_mul_left ?_⟩
  have b := w.2 p q ((dvd_pow_self _ (by decide : 2≠0)).trans f) z
  unfold total at b
  rw [mul_assoc (16*d^2)] at b
  refine dvd_trans ?_ b
  rw [show (p:ℤ)^5=p*((p:ℤ)^2)^2 by ring]
  exact mul_dvd_mul_left _ (pow_dvd_pow_of_dvd f _)

theorem force (h : 480<d) (g : ¬3∣d) (t : coord T=tx d) (v : R∈lane T)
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
  have r₂ := must_triple h g t c y v r₀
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
  rcases split_square h g b x m m₁ w k d₁ with l|l
  · exact fifth q a (local_bound h t v b e f o i j) (second_factor o k l)
  exact fifth q a (local_bound h t k₀ r₁.1 i j n i₂ j₂) (second_factor n d₂ l)

end
end A366724.Velvet
#print axioms A366724.Velvet.regular_p
#print axioms A366724.Velvet.fifth
#print axioms A366724.Velvet.force
end
