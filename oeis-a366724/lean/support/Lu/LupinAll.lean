import LupinRangeCore

/- LupinSeven -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Seven (x : ℚ) := ∃ u v : ℤ, Odd v ∧ 8∣u+v ∧ x*v=u

theorem divided (h : 480<d) (m : d%4=2) (e : 9∣d)
    (q : T≠0) (t : coord T=tx d) : Seven (coord (T+T)) := by
  obtain ⟨j,rfl⟩ := e
  obtain ⟨l,rfl⟩ : ∃ l : ℤ, j=2*l := ⟨j/2,by omega⟩
  have odd_l : Odd l := by rw [Int.odd_iff];omega
  let v := A (2*l)
  let u := 1080*l^3-87*l-864
  have i : Odd v := by
    refine ⟨168*l^2-15,?_⟩
    unfold v A;ring
  have w : Odd u := by
    obtain ⟨p,h⟩ := odd_l
    exact ⟨540*l^3-87*p-476,by unfold u;linear_combination -87*h⟩
  have y : ∀ x : ℤ, Odd x → (x:ZMod 8)^2=1 := by
    rintro x ⟨k,rfl⟩
    push_cast
    exact (show ∀ k : ZMod 8, (2*k+1)^2=1 by decide) k
  let x := 29-72*(2*l)^2
  refine ⟨u^2-2*x*v^2,v^2,i.pow,?_,?_⟩
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 8).mp
    unfold x
    push_cast
    rw [y _ i,y _ w,show (72:ZMod 8)=0 by decide,zero_mul]
    decide
  have z := slope_num h (section_two h q t)
  rw [show B (2*l)=2*u by unfold B u;ring,Int.cast_mul,Int.cast_ofNat] at z
  unfold x v
  push_cast at z ⊢
  linear_combination z/4

theorem coeff_table : ∀ d : ZMod 32, 8*d=16 → ∀ v : ZMod 32, 16*v=16 →
    ∀ u : ZMod 32, 4*(u+v)=0 →
      (u^2-a d*v^2)^2-8*b d*u*v^3=16 ∧
      4*(u^3+a d*u*v^2+b d*v^3)=0 := by decide +kernel

theorem seven_mod (b₀ : d%4=2) (e : Odd v) (h : 8∣u+v) :
    (↑(N d u v):ZMod 32)=16 ∧ (↑(4*F d u v:ℤ):ZMod 32)=0 := by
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
  have w := coeff_table _ i _ j _ k
  unfold N F a b
  push_cast
  exact w

end
end A366724.Lupin
#print axioms A366724.Lupin.divided
#print axioms A366724.Lupin.coeff_table
#print axioms A366724.Lupin.seven_mod
end

/- LupinAway -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem node_one (m : d%4=2) : Node d (1:ZMod 2) := by
  have i : (d:ZMod 2)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    (by change (2:ℤ)∣d;omega)
  constructor <;> simp only [Hinge.a,Hinge.b] <;> push_cast <;> rw [i] <;> decide

theorem seven_away (g : 480<d) (m : d%4=2)
    (e : Seven (coord R)) : ¬singular (1:ZMod 2) (R+R) := by
  intro f
  obtain ⟨u,v,n,h,x⟩ := e
  have r : R ≠ 0 := by intro y;apply f.1;rw [y,zero_add]
  have v₁ : (v:ℚ) ≠ 0 := by
    obtain ⟨i,w⟩ := n
    exact_mod_cast (show v≠0 by omega)
  obtain ⟨P,z,i,j⟩ := recover g f.1
  have t : (P.u:ZMod 2)=1*P.v := by rw [i,j,Int.cast_natCast];exact f.2
  have a₀ := coord_nonzero P.cop t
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
  obtain ⟨b,c⟩ := seven_mod m n h
  have w := congrArg (Int.cast (R:=ZMod 32)) k
  rw [Int.cast_mul,Int.cast_mul _ v,Int.cast_mul _ P.v,b,c,zero_mul,zero_mul] at w
  have l := (ZMod.intCast_zmod_eq_zero_iff_dvd (16*P.v) 32).mp
    (by push_cast;exact w.symm)
  change (32:ℤ)∣16*P.v at l
  exact a₀ ((ZMod.intCast_zmod_eq_zero_iff_dvd P.v 2).mpr (by change (2:ℤ)∣P.v;omega))

end
end A366724.Lupin
#print axioms A366724.Lupin.node_one
#print axioms A366724.Lupin.seven_away
end

/- LupinSmall -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem odd_coeff (g : 480<d) (b : coord R<0) (f : (3:ℤ) • R=n • T) : n%2=1 := by
  obtain ⟨k,rfl|rfl⟩ := parity n
  · apply (b.not_ge (right_side g ?_)).elim
    rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul,add_zsmul] at f
    refine ⟨k • T-R,?_⟩
    rw [show k • T-R+(k • T-R)=(k • T+k • T)-(R+R) by abel,← f]
    abel
  omega

theorem coeff (g : 480<d) (m : d%4=2) (e : 9∣d)
    (q : T≠0) (t : coord T=tx d) (b : coord R<0)
    (f : (3:ℤ) • R=n • T) (a : n.natAbs<7) (i : coord R≠coord T)
    (h : coord (R-T)=(k:ℚ)) (z : k%8=7) : n=1 ∨ n=5 := by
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
  have v := (node_one m).odd g y (seven_away g m l) 1
  rw [show (1:ℤ)+1+1=3 by decide,zsmul_sub,f,sub_eq_add_neg (n • T),← sub_zsmul] at v
  have w : ¬4∣n-3 := by
    rintro ⟨u,c⟩
    have p := seven_away g m (divided g m e q t)
    have j := (node_one m).mul_away g p u
    have k₀ : (4:ℤ) • T=T+T+(T+T) := by
      rw [show (4:ℤ)=1+1+(1+1) by decide,add_zsmul,add_zsmul,one_zsmul]
    rw [c,mul_comm,mul_zsmul,k₀] at v
    exact j v
  have l₀ : n ≠ -3 := by
    intro j
    rw [j,neg_zsmul] at f
    have s : R+T=0 := Myrtle.Curve.no_three g (Or.inl m) (by rw [zsmul_add,f,neg_add_cancel])
    apply i
    rw [eq_neg_of_add_eq_zero_left s,coord_neg]
  have o := odd_coeff g b f
  omega

theorem across (e : (3:ℤ) • R=n • T) (z : n=1 ∨ n=5) :
    coord ((3:ℤ) • (R-T))=coord (T+T) := by
  rw [zsmul_sub,e,sub_eq_add_neg (n • T),← sub_zsmul]
  rcases z with rfl|rfl
  · rw [show (1:ℤ)-3= -(1+1) by decide,neg_zsmul,add_zsmul,one_zsmul,coord_neg]
  rw [show (5:ℤ)-3=1+1 by decide,add_zsmul,one_zsmul]

end
end A366724.Lupin
#print axioms A366724.Lupin.odd_coeff
#print axioms A366724.Lupin.coeff
#print axioms A366724.Lupin.across
end

/- LupinArch -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem chord_size {a : ℤ} (g : 480<d) (l : 0<a) (p : 0<u)
    (f : Fork.AP a u d 1) : 21*d^2 ≤ chord d u a := by
  have e := Fennel.edge l p (show 0<d by omega) (by decide) f
  have t : 0<d := by omega
  unfold chord
  linarith only [mul_lt_mul_of_pos_right e t, g, sq_nonneg d,
    show 0 ≤ 36*a^2+38*a*d+72*a*u+36*a+42*u^2+36*u by positivity]

set_option maxHeartbeats 7600000 in
set_option maxRecDepth 13000 in
theorem third_positive (g : 480<d) (s : 21*d^2 ≤ k) :
    0 < Myrtle.Curve.third d k (2*d^2) := by
  obtain ⟨w,e,rfl⟩ := exists_nonneg_add_of_le s
  obtain ⟨v,h,rfl⟩ := exists_nonneg_add_of_le g.le
  unfold Myrtle.Curve.third psi L F N a b
  ring_nf
  positivity

theorem under (g : 480<d) (q : T≠0) (t : coord T=tx d) :
    coord (T+T)<2*(d:ℚ)^2 := by
  have i := Sorrel.slope g (section_two g q t)
  have w : Sorrel.mark d < 36*(28*d^2-783)^2*(2*d^2-29) := by
    obtain ⟨v,h,rfl⟩ := exists_nonneg_add_of_le g.le
    unfold Sorrel.mark
    apply sub_pos.mp
    ring_nf
    positivity
  have f : 0 < 28*d^2-783 := by linarith [pow_le_pow_left₀ (by decide) g.le 2]
  have y := mul_pos (by decide : (0:ℤ)<36) (sq_pos_of_pos f)
  have z : (Sorrel.mark d:ℚ) < (↑(36*(28*d^2-783)^2:ℤ):ℚ)*(2*(d:ℚ)^2-29) := by
    exact_mod_cast w
  rw [← i] at z
  have r := lt_of_mul_lt_mul_left z (by exact_mod_cast y.le)
  linarith only [r]

end
end A366724.Lupin
#print axioms A366724.Lupin.chord_size
#print axioms A366724.Lupin.third_positive
#print axioms A366724.Lupin.under
end

/- LupinBarrier -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem above (g : 480<d) (r : room d) (h : 21*d^2 ≤ k)
    (n : S≠0) (q : coord S=(k:ℚ)) : 2*(d:ℚ)^2 < coord ((3:ℤ) • S) := by
  obtain ⟨P,x,u,v⟩ := recover g n
  obtain ⟨I,j,_,_⟩ := recover g (show S+S≠0 from fun e ↦ n (real_no_two g e))
  have w := (Myrtle.Curve.three g r n).1
  rw [← x,← j] at w
  have i := trace_mul (twice_base g n x j) w
  rw [q,Rat.num_intCast] at u
  rw [q,Rat.den_intCast,Nat.cast_one] at v
  rw [u,v,Int.cast_one,one_mul] at i
  have y : (0:ℚ) < (Myrtle.Curve.third d k (2*d^2):ℚ) := by
    exact_mod_cast third_positive g h
  unfold Myrtle.Curve.third at y
  push_cast at y
  by_contra! e
  linarith only [i,y,mul_le_mul_of_nonneg_right e (sq_nonneg (psi d k 1:ℚ))]

theorem barrier (g : 480<d) (m : d%4=2) (e : 9∣d) (q : T≠0)
    (t : coord T=tx d) (b : coord R<0) (i : coord R≠coord T)
    (x : ht R≤3*d^2) (c : Budget d H) (u : T∈triples T)
    (v : coord (R-T)=(k:ℚ)) (z : k%8=7) (y : 21*d^2 ≤ k) : R∉lane T := by
  intro w
  obtain ⟨l,r⟩ := section_growth g q t e m
  have h : R≠0 := by intro j;rw [j] at b;exact lt_irrefl 0 b
  have j : R-T≠0 := sub_ne_zero.mpr (fun a ↦ i (congrArg coord a))
  obtain ⟨n,f⟩ := times_three g t c u q (by
    linarith only [l,pow_le_pow_left₀ (by decide) g.le 2]) w
  have x₀ := short g t c u l r (.inl m) h x f
  have a := across f (coeff g m e q t b f x₀ i v z)
  exact (above g (.inl m) y j v).not_ge (by rw [a];exact (under g q t).le)

end
end A366724.Lupin
#print axioms A366724.Lupin.above
#print axioms A366724.Lupin.barrier
end

/- LupinFinal -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem left_over {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (p₀ : 0<a) (q₀ : d%4=2) (b₀ : 9∣d) (l₀ : 1000000<2*u+d)
    (e₀ : Myrtle.Curve.Third d) (c : ¬Fifth d) : Twin d := by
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
  by_cases r : Half (P-T)
  case neg => exact Nettle.free g (l.trans w) w r
  have z₀ : P-T≠0 := sub_ne_zero.mpr (fun j ↦ l.ne (congrArg coord j))
  have v₀ : coord (P-T)=chord d u a := by
    unfold P T
    rw [sub_eq_add_neg,real_negate]
    have nt : (-ty d)^2=rhs (d:ℚ) (tx d) := by rw [neg_sq];exact fixed_on d
    exact (real_addition g p nt l.ne).trans (line g b e)
  obtain ⟨H,budget₀⟩ := budget g (.inl q₀) c p₀ i l₀ f
  have c₀ := base_mem g q rfl e₀
  have z := gated g (integral_preimage g z₀ r v₀)
  have d₁ : chord d u a%8=7 := by unfold gate at z;omega
  have s := barrier g q₀ b₀ q rfl (l.trans w) l.ne k.le budget₀ c₀ v₀ d₁
    (chord_size g p₀ i f)
  apply LinearIndependent.pair_iff.mpr
  intro m n y
  have h := Clover.outside g w s m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
  exact ⟨h.1,neg_eq_zero.mp h.2⟩

def Needed (d : ℤ) := Twin d ∨ (d%4=2 ∧ Fifth d)

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  by_cases h : d%4=2
  case neg => exact .inl (Alder.physical g i e h)
  by_cases p : Fifth d
  · exact .inr ⟨h,p⟩
  rcases Myrtle.Curve.physical f i j l e with t|t|⟨x,y,_⟩
  · exact .inl t
  · exact (p t).elim
  exact .inl (left_over g i e f h x l y p)

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^5∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w
  · exact .inl p.two
  exact .inr w

end
end A366724.Lupin
#print axioms A366724.Lupin.left_over
#print axioms A366724.Lupin.physical
#print axioms A366724.Lupin.all_ratios
#print axioms A366724.Lupin.integer_case
end


