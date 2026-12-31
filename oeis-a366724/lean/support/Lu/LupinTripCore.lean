import MyrtleAll
import AlderCore
import FennelCore

/- LupinTriples -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def triples (T : (W d).Point) : AddSubgroup (W d).Point where
  carrier := {R | ∃ S ∈ lane T, R=(3:ℤ) • S}
  zero_mem' := ⟨0,(lane T).zero_mem,by rw [zsmul_zero]⟩
  add_mem' := by
    rintro _ _ ⟨P,p,rfl⟩ ⟨Q,q,rfl⟩
    exact ⟨P+Q,(lane T).add_mem p q,(zsmul_add _ _ _).symm⟩
  neg_mem' := by
    rintro _ ⟨P,p,rfl⟩
    exact ⟨-P,(lane T).neg_mem p,(zsmul_neg _ _).symm⟩

theorem times (p : R∈lane T) : (3:ℤ) • R ∈ triples T := ⟨R,p,rfl⟩
theorem contained (p : R ∈ triples T) : R ∈ lane T := by
  obtain ⟨S,s,rfl⟩ := p
  exact (lane T).zsmul_mem s _

theorem base_mem (g : 480<d) (s : T ≠ 0) (t : coord T=tx d)
    (u : Myrtle.Curve.Third d) : T ∈ triples T := by
  obtain ⟨R,_,x⟩ := u
  have n : (3:ℤ) • R ≠ 0 := by
    intro y
    rw [y] at x
    have f : tx d < 0 := by
      rw [tx,div_lt_iff₀ (by norm_num),zero_mul]
      exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) g.le 2])
    rw [← x] at f
    exact (lt_irrefl 0 f)
  rcases Clover.same g n s (x.trans t.symm) with h|h
  · exact ⟨R,⟨3,1,by decide,by rw [one_zsmul,h]⟩,h.symm⟩
  exact ⟨-R,⟨3,1,by decide,by rw [zsmul_neg,h,one_zsmul,neg_neg]⟩,
    by rw [zsmul_neg,h,neg_neg]⟩

end
end A366724.Lupin
#print axioms A366724.Lupin.times
#print axioms A366724.Lupin.contained
#print axioms A366724.Lupin.base_mem
end

/- LupinLocal -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem third_bad [Fact p.Prime] (h : 480<d) (h₀ : room d) (t : coord T=tx d)
    (v : R ∈ lane T) (q : p.Prime) (a : ¬ram p d) (c : Node d r)
    (r₂ : singular r ((3:ℤ) • R)) : Fifth d := by
  have y := fixed_away c a t
  have r₀ : singular r R :=
    Classical.byContradiction (fun s ↦ c.mul_away h s 3 r₂)
  obtain ⟨P,x,e,f⟩ := recover h r₀.1
  have w : (P.u:ZMod p)=r*P.v := by rw [e,f,Int.cast_natCast];exact r₀.2
  have r₁ := must_double h c y v r₀
  have k₀ := (lane T).add_mem v v
  have r₃ := must_double h c y k₀ r₁
  obtain ⟨I,m,i,j⟩ := recover h r₁.1
  obtain ⟨J₀,m₁,i₁,j₁⟩ := recover h r₂.1
  obtain ⟨J₂,m₂,i₂,j₂⟩ := recover h r₃.1
  have k : (I.u:ZMod p)=r*I.v := by rw [i,j,Int.cast_natCast];exact r₁.2
  have d₁ : (J₀.u:ZMod p)=r*J₀.v := by rw [i₁,j₁,Int.cast_natCast];exact r₂.2
  have d₂ : (J₂.u:ZMod p)=r*J₂.v := by rw [i₂,j₂,Int.cast_natCast];exact r₃.2
  have o := twice_base h r₀.1 x m
  have n := twice_base h r₁.1 m m₂
  rcases Myrtle.Curve.split_square h h₀ r₀.1 x m m₁ w k d₁ with l|l
  · exact fifth q a (local_bound h t v r₀.1 e f o i j) (second_factor o k l)
  exact fifth q a (local_bound h t k₀ r₁.1 i j n i₂ j₂) (second_factor n d₂ l)


def Actual (d k : ℤ) := ∃ T R : (W d).Point, ∃ P : Base d,
    coord T=tx d ∧ R ∈ triples T ∧ R≠0 ∧ P.u=(coord R).num ∧
    P.v=(coord R).den ∧ P.X=coord R ∧ k=overlap P

theorem actual_relevant (x : Actual d k) : Relevant d k := by
  obtain ⟨T,R,P,t,m,n,q,w,v,rfl⟩ := x
  exact ⟨T,R,P,t,contained m,n,q,w,v,rfl⟩

theorem special (g : 480<d) (u : room d) (s : ¬Fifth d)
    (x : Actual d k) (q : p.Prime) (l : (p:ℤ)∣k) : ram p d := by
  obtain ⟨T,R,P,t,⟨Y,v,rfl⟩,b,e,f,_,rfl⟩ := x
  by_contra a
  have : Fact p.Prime := ⟨q⟩
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr l
  obtain ⟨i,j⟩ := common P (nonzero a).1 z
  obtain ⟨root,c,w⟩ := make_node P i j
  rw [e,f,Int.cast_natCast] at w
  exact s (third_bad g u t v q a c ⟨b,w⟩)

end
end A366724.Lupin
#print axioms A366724.Lupin.third_bad
#print axioms A366724.Lupin.actual_relevant
#print axioms A366724.Lupin.special
end

/- LupinBudget -/
section
namespace A366724.Lupin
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

theorem powers (g : 480<d) (y : room d) (x : ¬Fifth d) (h : Actual d j)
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
    rcases options f (special g y x h q (a.trans u)) q l a with
      ⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩
    · exact cap29 b
    · exact cap5 b
    · exact cap659 b
    exact cap331553 b
  exact dvd_mul_of_dvd_right ((pow_dvd_pow p v).trans (pow_dvd_pow_of_dvd (into_mass q l b) 2)) _

theorem control (g : 480<d) (y : room d) (x : ¬Fifth d) (h : Actual d j)
    (u : k∣j) (f : Weight d k) :
    d^10 < (2048*magnitude (mass d) d)^3 := by
  have z := powers g y x h u f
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
end A366724.Lupin
#print axioms A366724.Lupin.int_thin_of_not_deep
#print axioms A366724.Lupin.take_weight
#print axioms A366724.Lupin.powers
#print axioms A366724.Lupin.control
end

/- LupinCost -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem budget {a : ℤ} (h : 480<d) (y : room d) (p : ¬Fifth d)
    (f : 0<a) (i : 0<u) (l : 1000000<2*u+d) (e : Fork.AP a u d 1) :
    ∃ H, Budget d H := by
  apply int_thin_of_not_deep h
  intro m
  obtain ⟨k,n,g,b,t⟩ := take_weight h m
  apply (control h y p g b t).not_ge
  by_cases w : 3∣d
  · exact Myrtle.Curve.outside h (mass_pos d) (Clover.residue d)
      (Myrtle.Curve.no519 f i e l) (no1071 f i e l) y (Myrtle.Curve.checked d w)
  exact global_bound h (mass_pos d) (Clover.residue d) w y (certificate d w)

end
end A366724.Lupin
#print axioms A366724.Lupin.budget
end

/- LupinHeight -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

/- The height proof from Clover is restricted to the actual common divisors here. -/
theorem tr_doubled (g : 480<d) (t : coord T=tx d) (c : Budget d H) (v : R ∈ triples T) :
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

theorem tr_pair_height (g : 480<d) (t : coord T=tx d) (c : Budget d H) (r : R ∈ triples T) (s : S ∈ triples T) :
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
      exact (tr_doubled g t c r).2
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact (tr_doubled g t c s).2
  exact Clover.unequal g p q e

end
end A366724.Lupin
#print axioms A366724.Lupin.tr_doubled
#print axioms A366724.Lupin.tr_pair_height
end

/- LupinValues -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {H d x y w a b : ℤ}

theorem tr_improve (c : Budget d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*y) : 13*x ≤ y := by
  apply le_of_mul_le_mul_left _ (show 0<H by linarith [c.pos])
  have i := pow_le_pow_left₀ (by positivity) e 3
  linarith only [mul_le_mul_of_nonneg_right i v.le,
    mul_le_mul_of_nonneg_right c.top v.le,t,show 0≤d^6*x by positivity]

theorem tr_fourth_twice (c : Budget d H) (e : 4*x^4 ≤ H*y) (f : 4*y^4 ≤ H*b) :
    1024*x^16 ≤ H^5*b := by
  have h : 0<H := by linarith [c.pos]
  linarith only [pow_le_pow_left₀ (by positivity) e 4,
    mul_le_mul_of_nonneg_left f (show 0 ≤ H^4 by positivity)]

theorem tr_product_bound (c : Budget d H) (v : 0<x) (e : 3*d^2≤2*x)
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
end A366724.Lupin
#print axioms A366724.Lupin.tr_improve
#print axioms A366724.Lupin.tr_fourth_twice
#print axioms A366724.Lupin.tr_product_bound
end

/- LupinIterate -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem tr_intermediate (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (s : S ∈ triples T) (v : ht R ≤ ht S) : 4*ht R^4 ≤ H*ht (S+S) :=
  (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Clover.hpos g R).le v 4)
    (by decide : (0:ℤ)≤4)).trans (tr_doubled g t c s).1

theorem tr_odd_step (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (p : R≠0) (r : R ∈ triples T) (s : S ∈ triples T)
    (v : ht R ≤ ht S) (w : ht R ≤ ht (S+R))
    (h : 4*ht R^4 ≤ H*ht S ∨ 4*ht R^4 ≤ H*ht (S+R)) :
    13*ht R ≤ ht (S+S+R) := by
  have j := tr_pair_height g t c ((triples T).add_mem ((triples T).add_mem s s) r) r
  rw [show S+S+R+R=S+R+(S+R) by abel,add_sub_cancel_right] at j
  have z := (triples T).add_mem s r
  rcases h with h|h
  · exact tr_product_bound c (Clover.hpos g R) (Clover.least g p) (tr_intermediate g t c z w)
      (tr_fourth_twice c h (tr_doubled g t c s).1) j (Clover.hpos g _)
  rw [mul_comm (ht _) (ht _)] at j
  exact tr_product_bound c (Clover.hpos g R) (Clover.least g p) (tr_intermediate g t c s v)
    (tr_fourth_twice c h (tr_doubled g t c z).1) j (Clover.hpos g _)

theorem tr_multiple (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (p : R≠0) (r : R ∈ triples T) (n : ℕ) (a : 0<n) :
    ht R ≤ ht (n • R) ∧ (2≤n → 13*ht R ≤ ht (n • R)) ∧
      (n%2=0 → 4*ht R^4 ≤ H*ht (n • R)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases e : n=1
    · rw [e,one_smul]
      exact ⟨le_rfl,by omega,by omega⟩
    let k := n/2
    obtain ⟨b,_,i⟩ := ih k (by unfold k;omega) (by unfold k;omega)
    have z := (triples T).nsmul_mem r k
    have x := Clover.hpos g R
    rcases (show n=k+k ∨ n=k+k+1 by unfold k;omega) with v|v
    · rw [v,add_smul]
      have j := tr_intermediate g t c z b
      have y := tr_improve c x (Clover.least g p) j
      exact ⟨by omega,fun _ ↦ y,fun _ ↦ j⟩
    obtain ⟨o,_,j⟩ := ih (k+1) (by omega) (by omega)
    rw [add_smul,one_smul] at o j
    have f := tr_odd_step g t c p r z b o (by
      by_cases l : k%2=0
      · exact .inl (i l)
      exact .inr (j (by omega)))
    rw [v,add_smul,one_smul,add_smul]
    exact ⟨by omega,fun _ ↦ f,by omega⟩

end
end A366724.Lupin
#print axioms A366724.Lupin.tr_odd_step
#print axioms A366724.Lupin.tr_multiple
end

/- LupinLinear -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem tr_no_torsion (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : R ∈ triples T) (p : R≠0) {n : ℤ} (z : n • R=0) : n=0 := by
  by_contra w
  have h := (tr_multiple g t c p r n.natAbs (Int.natAbs_pos.mpr w)).1
  rw [← abs_height,z,hzero] at h
  linarith only [Clover.least g p,pow_le_pow_left₀ (by decide) g.le 2,h]

theorem tr_primitive (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (s : S ∈ triples T) (p : R≠0) (h : 2*ht R < 39*d^2) {n : ℤ}
    (z : n • S=R) : coord R=coord S := by
  have q : S≠0 := by intro v;rw [v,zsmul_zero] at z;exact p z.symm
  have y : n≠0 := by intro v;rw [v,zero_zsmul] at z;exact p z.symm
  have u := (tr_multiple g t c q s n.natAbs (Int.natAbs_pos.mpr y)).2.1
  rw [← abs_height,z] at u
  have v : n=1 ∨ n= -1 := by
    by_contra k
    linarith only [h,u (by omega),Clover.least g q]
  rcases v with v|v
  · rw [v,one_zsmul] at z;rw [← z]
  rw [v,neg_zsmul,one_zsmul] at z
  rw [← z,coord_neg]

end
end A366724.Lupin
#print axioms A366724.Lupin.tr_no_torsion
#print axioms A366724.Lupin.tr_primitive
end

/- LupinGenerator -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem generator (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (a : S ∈ triples T) (z : T ∈ triples T) (q : T≠0) (k : 2*ht T<39*d^2)
    (w : m≠0) (v : m • S=n • T) : ∃ i : ℤ, S=i • T := by
  have d₀ := Int.gcd_pos_of_ne_zero_left n w
  obtain ⟨i,j,f,u,s⟩ := Int.exists_gcd_one d₀
  have d₁ : (m.gcd n:ℤ) • (i • S-j • T)=0 := by
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul,mul_comm _ i,mul_comm _ j,← u,← s,v,sub_self]
  have mem := (triples T).sub_mem ((triples T).zsmul_mem a i) ((triples T).zsmul_mem z j)
  have b : i • S=j • T := sub_eq_zero.mp (by
    by_contra r
    exact (Nat.cast_ne_zero.mpr d₀.ne') (tr_no_torsion g t c mem r d₁))
  obtain ⟨x,y,h⟩ := Int.isCoprime_iff_gcd_eq_one.mpr f
  let P := x • T+y • S
  have r : P ∈ triples T := (triples T).add_mem
    ((triples T).zsmul_mem z x) ((triples T).zsmul_mem a y)
  have e : i • P=T := by
    unfold P
    rw [zsmul_add,zsmul_comm _ x i,zsmul_comm _ y i,b,← mul_zsmul,← mul_zsmul,
      ← add_zsmul,h,one_zsmul]
  have l : j • P=S := by
    unfold P
    rw [zsmul_add,zsmul_comm _ x j,← b,zsmul_comm _ y j,← mul_zsmul,← mul_zsmul,
      ← add_zsmul,h,one_zsmul]
  have p : P≠0 := by intro y;rw [y,zsmul_zero] at e;exact q e.symm
  rcases Clover.same g q p (tr_primitive g t c r q k e) with h|h
  · exact ⟨j,by rw [h,l]⟩
  exact ⟨-j,by rw [h,neg_zsmul,zsmul_neg,neg_neg,l]⟩

theorem times_three (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (z : T ∈ triples T) (q : T≠0) (k : 2*ht T<39*d^2)
    (a : R ∈ lane T) : ∃ i : ℤ, (3:ℤ) • R=i • T := by
  obtain ⟨m,n,⟨x,f⟩,y⟩ := (show ∃ m n : ℤ, Odd m ∧ m • R=n • T from a)
  apply generator g t c (times a) z q k (m:=m) (n:=3*n) (by omega)
  rw [zsmul_comm _ 3 m,y,mul_zsmul]

end
end A366724.Lupin
#print axioms A366724.Lupin.generator
#print axioms A366724.Lupin.times_three
end
