import VelvetCore

/- VelvetRelevant -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def Relevant (d k : ℤ) := ∃ T R : (W d).Point, ∃ P : Base d,
    coord T=tx d ∧ R ∈ lane T ∧ R≠0 ∧ P.u=(coord R).num ∧
    P.v=(coord R).den ∧ P.X=coord R ∧ k=overlap P

theorem Relevant.original (g : 480<d) (x : Relevant d k) : Local d k := by
  obtain ⟨T,R,P,t,m,n,q,w,v,rfl⟩ := x
  obtain ⟨I,i,f,b⟩ := recover g (show R+R≠0 from fun z ↦ n (real_no_two g z))
  exact local_bound g t m n q w (twice_base g n v i) f b

theorem Relevant.special (g : 480<d) (h : ¬3∣d) (s : ¬Fifth d)
    (x : Relevant d k) (q : p.Prime) (l : (p:ℤ)∣k) : ram p d := by
  obtain ⟨T,R,P,t,m,n,b,c,v,rfl⟩ := x
  exact Classical.byContradiction (fun a ↦ s (force g h t m n b c v q l a))

structure Control (d B : ℤ) : Prop where
  pos : 4≤B
  top : B≤d^6
  cube : B^3 ≤ d^16
  small : ∀ k : ℤ, Relevant d k → 128*k^2 ≤ B

end
end A366724.Velvet
#print axioms A366724.Velvet.Relevant.original
#print axioms A366724.Velvet.Relevant.special
end

/- VelvetHeight -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

/- The height proof from Clover is restricted to the actual common divisors here. -/
theorem int_doubled (g : 480<d) (t : coord T=tx d) (c : Control d H) (v : R ∈ lane T) :
    4*(ht R)^4 ≤ H*ht (R+R) ∧ ht (R+R) ≤ (30*ht R*ht R)^2 := by
  by_cases p : R=0
  · rw [p,add_zero,hzero]
    constructor
    · linarith only [c.pos]
    decide
  have n : R+R≠0 := fun e ↦ p (real_no_two g e)
  obtain ⟨P,u,i,j⟩ := recover g p
  obtain ⟨I,y,_,_⟩ := recover g n
  have x := twice_base g p u y
  have z := c.small (overlap P) ⟨T,R,P,t,v,p,i,j,u,rfl⟩
  rw [num_eq n y,num_eq p u]
  exact Clover.doubles g z x

theorem int_pair_height (g : 480<d) (t : coord T=tx d) (c : Control d H) (r : R ∈ lane T) (s : S ∈ lane T) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  by_cases p : R=0
  · rw [p,zero_add,zero_sub,hneg,hzero]
    nlinarith only [sq_nonneg (ht S)]
  by_cases q : S=0
  · rw [q,add_zero,sub_zero,hzero]
    nlinarith only [sq_nonneg (ht R)]
  by_cases e : coord R=coord S
  · rcases Clover.same g p q e with rfl|rfl
    · rw [sub_self,hzero,mul_one]
      exact (int_doubled g t c r).2
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact (int_doubled g t c s).2
  exact Clover.unequal g p q e

end
end A366724.Velvet
#print axioms A366724.Velvet.int_doubled
#print axioms A366724.Velvet.int_pair_height
end

/- VelvetValues -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

variable {H d x y w a b : ℤ}

theorem int_improve (c : Control d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*y) : 13*x ≤ y := by
  apply le_of_mul_le_mul_left _ (show 0<H by linarith [c.pos])
  have i := pow_le_pow_left₀ (by positivity) e 3
  linarith only [mul_le_mul_of_nonneg_right i v.le,
    mul_le_mul_of_nonneg_right c.top v.le,t,show 0≤d^6*x by positivity]

theorem int_fourth_twice (c : Control d H) (e : 4*x^4 ≤ H*y) (f : 4*y^4 ≤ H*b) :
    1024*x^16 ≤ H^5*b := by
  have h : 0<H := by linarith [c.pos]
  linarith only [pow_le_pow_left₀ (by positivity) e 4,
    mul_le_mul_of_nonneg_left f (show 0 ≤ H^4 by positivity)]

theorem int_product_bound (c : Control d H) (v : 0<x) (e : 3*d^2≤2*x)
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
end A366724.Velvet
#print axioms A366724.Velvet.int_improve
#print axioms A366724.Velvet.int_fourth_twice
#print axioms A366724.Velvet.int_product_bound
end

/- VelvetIterate -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem int_intermediate (g : 480<d) (t : coord T=tx d) (c : Control d H)
    (s : S ∈ lane T) (v : ht R ≤ ht S) : 4*ht R^4 ≤ H*ht (S+S) :=
  (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Clover.hpos g R).le v 4)
    (by decide : (0:ℤ)≤4)).trans (int_doubled g t c s).1

theorem int_odd_step (g : 480<d) (t : coord T=tx d) (c : Control d H)
    (p : R≠0) (r : R ∈ lane T) (s : S ∈ lane T)
    (v : ht R ≤ ht S) (w : ht R ≤ ht (S+R))
    (h : 4*ht R^4 ≤ H*ht S ∨ 4*ht R^4 ≤ H*ht (S+R)) :
    13*ht R ≤ ht (S+S+R) := by
  have j := int_pair_height g t c ((lane T).add_mem ((lane T).add_mem s s) r) r
  rw [show S+S+R+R=S+R+(S+R) by abel,add_sub_cancel_right] at j
  have z := (lane T).add_mem s r
  rcases h with h|h
  · exact int_product_bound c (Clover.hpos g R) (Clover.least g p) (int_intermediate g t c z w)
      (int_fourth_twice c h (int_doubled g t c s).1) j (Clover.hpos g _)
  rw [mul_comm (ht _) (ht _)] at j
  exact int_product_bound c (Clover.hpos g R) (Clover.least g p) (int_intermediate g t c s v)
    (int_fourth_twice c h (int_doubled g t c z).1) j (Clover.hpos g _)

theorem int_multiple (g : 480<d) (t : coord T=tx d) (c : Control d H)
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
    have x := Clover.hpos g R
    rcases (show n=k+k ∨ n=k+k+1 by unfold k;omega) with v|v
    · rw [v,add_smul]
      have j := int_intermediate g t c z b
      have y := int_improve c x (Clover.least g p) j
      exact ⟨by omega,fun _ ↦ y,fun _ ↦ j⟩
    obtain ⟨o,_,j⟩ := ih (k+1) (by omega) (by omega)
    rw [add_smul,one_smul] at o j
    have f := int_odd_step g t c p r z b o (by
      by_cases l : k%2=0
      · exact .inl (i l)
      exact .inr (j (by omega)))
    rw [v,add_smul,one_smul,add_smul]
    exact ⟨by omega,fun _ ↦ f,by omega⟩

end
end A366724.Velvet
#print axioms A366724.Velvet.int_odd_step
#print axioms A366724.Velvet.int_multiple
end

/- VelvetLinear -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem int_no_torsion (g : 480<d) (t : coord T=tx d) (c : Control d H)
    (r : R ∈ lane T) (p : R≠0) {n : ℤ} (z : n • R=0) : n=0 := by
  by_contra w
  have h := (int_multiple g t c p r n.natAbs (Int.natAbs_pos.mpr w)).1
  rw [← abs_height,z,hzero] at h
  linarith only [Clover.least g p,pow_le_pow_left₀ (by decide) g.le 2,h]

theorem int_primitive (g : 480<d) (t : coord T=tx d) (c : Control d H)
    (s : S ∈ lane T) (p : R≠0) (h : 2*ht R < 39*d^2) {n : ℤ}
    (z : n • S=R) : coord R=coord S := by
  have q : S≠0 := by intro v;rw [v,zsmul_zero] at z;exact p z.symm
  have y : n≠0 := by intro v;rw [v,zero_zsmul] at z;exact p z.symm
  have u := (int_multiple g t c q s n.natAbs (Int.natAbs_pos.mpr y)).2.1
  rw [← abs_height,z] at u
  have v : n=1 ∨ n= -1 := by
    by_contra k
    linarith only [h,u (by omega),Clover.least g q]
  rcases v with v|v
  · rw [v,one_zsmul] at z;rw [← z]
  rw [v,neg_zsmul,one_zsmul] at z
  rw [← z,coord_neg]

theorem int_relation (g : 480<d) (t : coord T=tx d) (c : Control d H) (y : coord T<0)
    (p : R≠0) (q : T≠0) (h : 2*ht R<39*d^2) (k : 2*ht T<39*d^2)
    (e : coord R≠coord T) {m n : ℤ} (v : m • R=n • T) : m=0 ∧ n=0 := by
  by_cases a : R ∈ lane T
  case neg => exact outside g y a m n v
  have z := start T
  by_cases w : m=0
  · rw [w,zero_zsmul] at v
    exact ⟨w,int_no_torsion g t c z q v.symm⟩
  have d₀ := Int.gcd_pos_of_ne_zero_left n w
  obtain ⟨i,j,f,u,s⟩ := Int.exists_gcd_one d₀
  have d₁ : (m.gcd n:ℤ) • (i • R-j • T)=0 := by
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul,mul_comm _ i,mul_comm _ j,← u,← s,v,sub_self]
  have mem := (lane T).sub_mem ((lane T).zsmul_mem a i) ((lane T).zsmul_mem z j)
  have b : i • R=j • T := sub_eq_zero.mp (by
    by_contra r
    exact (Nat.cast_ne_zero.mpr d₀.ne') (int_no_torsion g t c mem r d₁))
  obtain ⟨P,l,r⟩ := common_source (Int.isCoprime_iff_gcd_eq_one.mpr f) b
  have o : P ∈ lane T := by
    obtain ⟨d,rfl|rfl⟩ := parity i
    · rw [add_zsmul] at r
      exact (y.not_ge (right_side g ⟨d • P,r.symm⟩)).elim
    exact ⟨d+d+1,1,⟨d,by ring⟩,by rw [one_zsmul,r]⟩
  exact (e ((int_primitive g t c o p h l).trans (int_primitive g t c o q k r).symm)).elim

theorem int_free_pair (g : 480<d) (t : coord T=tx d) (c : Control d H) (y : coord T<0)
    (p : R≠0) (q : T≠0) (h : 2*ht R<39*d^2) (k : 2*ht T<39*d^2)
    (e : coord R≠coord T) : LinearIndependent ℤ ![R,T] := by
  apply LinearIndependent.pair_iff.mpr
  intro i j v
  have u := int_relation g t c y p q h k e (m:=i) (n:= -j) (by
    rw [neg_zsmul]
    exact eq_neg_of_add_eq_zero_left v)
  exact ⟨u.1,neg_eq_zero.mp u.2⟩

end
end A366724.Velvet
#print axioms A366724.Velvet.int_primitive
#print axioms A366724.Velvet.int_relation
#print axioms A366724.Velvet.int_free_pair
end

/- VelvetNecessary -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def int_Deep (d : ℤ) := ∃ k : ℤ, Relevant d k ∧ d^16 < (128*k^2)^3

theorem int_thin_of_not_deep (g : 480<d) (h : ¬int_Deep d) : ∃ H, Control d H := by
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

theorem int_alternative {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1) :
    Twin d ∨ int_Deep d := by
  by_cases r : int_Deep d
  · exact .inr r
  obtain ⟨H,c⟩ := int_thin_of_not_deep g r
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
  apply int_free_pair g (T:=T) rfl c w n q _ _ l.ne
  · linarith only [k,pow_le_pow_left₀ (by decide) g.le 2]
  linarith only [h,pow_le_pow_left₀ (by decide) g.le 2]

end
end A366724.Velvet
#print axioms A366724.Velvet.int_thin_of_not_deep
#print axioms A366724.Velvet.int_alternative
end

/- VelvetRemove -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

/- Keep the point giving the common divisor when removing the factors of the gap. -/
theorem reduction (h : 480<d) (t : int_Deep d) : ∃ j k : ℤ, Relevant d k ∧ j∣k ∧ Weight d j := by
  obtain ⟨k,r,l⟩ := t
  obtain ⟨w,y⟩ := r.original h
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

theorem options (f : Weight d k) (a : ram p d)
    (q : p.Prime) (h : 5≤p) (t : (p:ℤ)∣k) :
    (p=29 ∧ 29∣d) ∨ (p=5 ∧ 5∣d-4) ∨ (p=659 ∧ 659∣d-412) ∨ (p=331553 ∧ 331553∣d-219727) := by
  rcases a with e | ⟨b,z⟩
  · have b : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr (by rwa [Int.natAbs_natCast])
    have v : ¬(p:ℤ)∣6 := by
      intro g
      rcases b.dvd_mul.mp (show (p:ℤ)∣2*3 from g) with a|a <;>
        have y := Int.le_of_dvd (by decide) a <;> omega
    have j := (b.dvd_mul.mp e).resolve_left v
    have i := divides_d q h j ((pow_dvd_pow_of_dvd t 2).trans f.divides)
    subst p
    exact .inl ⟨rfl,j⟩
  rcases bad_prime q h b with rfl | rfl | rfl
  · exact .inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩)
  · exact .inr (.inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩))
  exact .inr (.inr (.inr ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩))

end
end A366724.Velvet
#print axioms A366724.Velvet.reduction
#print axioms A366724.Velvet.options
end

/- VelvetPowers -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem into_mass (q : p.Prime) (h : 5≤p) (t : p∣cap d) :
    p∣(mass d).natAbs := by
  have z : p∣8*(mass d).natAbs := by
    have v : (cap d:ℤ)=(if d%2=1 then 8 else 1)*mass d := by
      unfold cap mass part
      simp only [sub_zero,apply_ite (Nat.cast (R:=ℤ)),Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one]
      ring
    have y := Int.natCast_dvd_natCast.mpr t
    apply Int.natCast_dvd_natCast.mp
    rw [Nat.cast_mul,Int.natAbs_of_nonneg (mass_pos d).le,Nat.cast_ofNat]
    rw [v] at y
    split at y
    · exact y
    rw [one_mul] at y
    exact dvd_mul_of_dvd_right y _
  apply (q.dvd_mul.mp z).resolve_left
  intro e
  have f := q.dvd_of_dvd_pow (show p∣2^3 from e)
  have t := Nat.le_of_dvd (by decide) f
  omega

theorem powers (g : 480<d) (w : ¬3∣d) (x : ¬Fifth d) (h : Relevant d j)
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
    exact (w ((three_test f).2 a)).elim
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
    rcases options f (h.special g w x q (a.trans u)) q l a with
      ⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩
    · exact cap29 b
    · exact cap5 b
    · exact cap659 b
    exact cap331553 b
  exact dvd_mul_of_dvd_right ((pow_dvd_pow p v).trans (pow_dvd_pow_of_dvd (into_mass q l b) 2)) _

def limit (m : ℤ) := 64*m^4
def magnitude (m d : ℤ) : ℤ := Int.gcd (Clover.form d) (limit m)

theorem control (g : 480<d) (w : ¬3∣d) (x : ¬Fifth d) (h : Relevant d j)
    (u : k∣j) (f : Weight d k) :
    d^10 < (2048*magnitude (mass d) d)^3 := by
  have z := powers g w x h u f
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
end A366724.Velvet
#print axioms A366724.Velvet.into_mass
#print axioms A366724.Velvet.powers
#print axioms A366724.Velvet.control
end

/- VelvetTest -/
section
namespace A366724.Velvet
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def length (m : ℤ) : ℕ :=
  if m=1 then 0 else
  if m=5 then 0 else
  if m=29 then 51 else
  if m=145 then 89 else
  if m=659 then 124 else
  if m=3295 then 173 else
  if m=19111 then 247 else
  if m=95555 then 340 else
  if m=331553 then 436 else
  if m=1657765 then 601 else
  if m=9615037 then 855 else
  if m=48075185 then 1179 else
  if m=218493427 then 1596 else
  if m=1092467135 then 2202 else
  if m=6336309383 then 3131 else
  if m=31681546915 then 4319 else
  0

def tests (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | i+1 => f i && tests f i

theorem tests_sound {f : ℕ → Bool} {k : ℕ} (v : tests f k=true)
    (i : ℕ) (h : i<k) : f i=true := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [tests,Bool.and_eq_true] at v
    rcases Nat.lt_succ_iff.mp h |>.eq_or_lt with g|g
    · exact g.symm ▸ v.1
    exact ih v.2 g

def option (m : ℤ) (i : ℕ) := floorAt m + m*i
def test (m : ℤ) (i : ℕ) :=
  let x := option m i
  decide (3∣x) || !decide (room x) || decide ((2048*magnitude m x)^3 ≤ x^10)
def checked (m : ℤ) :=
  decide ((2048*limit m)^3 ≤ (option m (length m))^10) &&
    tests (test m) (length m)

end
end A366724.Velvet
#print axioms A366724.Velvet.tests_sound
end
