import DogwoodAll

/- IronwoodLocal -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

def support (p : ℕ) (d : ℤ) := ram p d ∨ (p:ℤ)^7∣Clover.form d

theorem extract7 (x : ¬ram p d) (j : (p:ℤ)^7 ∣ total d) : (p:ℤ)^7∣Clover.form d := by
  have h : p.Prime := Fact.out
  obtain ⟨_,e⟩ := regular_p h x
  unfold total at j
  rw [mul_assoc (16*d^2)] at j
  exact e.pow_left.dvd_of_dvd_mul_left j

theorem third7 (x : ¬ram p d) (l : Local d k)
    (t : (p:ℤ)^3∣k) : (p:ℤ)^7∣Clover.form d := by
  apply extract7 x
  have u := l.2 p Fact.out ((dvd_pow_self _ (by decide : (3:ℕ)≠0)).trans t) x
  rw [show (p:ℤ)^7=p*((p:ℤ)^3)^2 by ring]
  exact (mul_dvd_mul_left _ (pow_dvd_pow_of_dvd t 2)).trans u

theorem zero7 (x : ¬ram p d) (a : branch (0:ZMod p) P) (b : branch (0:ZMod p) I)
    (h : Double I P) (w : (p:ℤ)^2 ∣ 2*P.w) : (p:ℤ)^7∣Clover.form d := by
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
  apply extract7 x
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

theorem end7 (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (e : R∈lane T) (h : Lift R P) (a : singular r (R+R))
    (w : (p:ℤ)^3∣2*P.w) : (p:ℤ)^7∣Clover.form d := by
  obtain ⟨I,i⟩ := lift g a.1
  have f := twice_base g h.nz h.x i.x
  exact third7 x (local_bound g t e h.nz h.top h.low f i.top i.low)
    (at_power f (cop_den (i.branch_at a)) w)

theorem paired7 (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (e : R∈lane T) (v : S∈lane T) (h : Lift R P) (i : Lift S I)
    (a : singular r R) (b : singular r S)
    (j : singular r (R+R)) (w : singular r (S+S))
    (c : singular r (R+S)) (f : singular r (R-S))
    (u : (p:ℤ)^2∣2*P.w) (l : (p:ℤ)^2∣2*I.w) : (p:ℤ)^7∣Clover.form d := by
  obtain ⟨U,m⟩ := lift g j.1
  have o := twice_base g h.nz h.x m.x
  by_cases z : r=0
  · subst r
    exact zero7 x (h.branch_at a) (m.branch_at j) o u
  obtain ⟨V,n⟩ := lift g w.1
  have p₁ := (second_factor o (m.branch_at j) u).trans (Int.gcd_dvd_right _ _)
  have p₂ := (second_factor (twice_base g i.nz i.x n.x) (n.branch_at w) l).trans
    (Int.gcd_dvd_right _ _)
  have k := close x z (h.branch_at a) (i.branch_at b) p₁ p₂
  have q := measure g h i a b c f k
  exact (split_five (ip p) q u l).elim (end7 g t x e h j) (end7 g t x v i w)

end
end A366724.Ironwood
#print axioms A366724.Ironwood.extract7
#print axioms A366724.Ironwood.third7
#print axioms A366724.Ironwood.zero7
#print axioms A366724.Ironwood.end7
#print axioms A366724.Ironwood.paired7
end

/- IronwoodObserve -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem together7 (g : 480<d) (t : coord T=tx d) (e : R∈lane T)
    (a : ¬ram p d) (c : Node d r) (m : singular r ((3:ℤ) • R))
    (b : singular r ((5:ℤ) • R)) : (p:ℤ)^7∣Clover.form d := by
  have y := fixed_away c a t
  have r₁ : singular r R := Classical.byContradiction (fun x ↦ c.mul_away g x 3 m)
  have r₃ : singular r (R+R+R) := by rwa [show R+R+R=(3:ℤ) • R by abel]
  have r₅ : singular r (R+R+R+(R+R)) := by rwa [show R+R+R+(R+R)=(5:ℤ) • R by abel]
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
    · exact paired7 g t a e₃ e j h r₃ r₁ r₆ r₂ s₃₁ f₃₁ u v
    exact paired7 g t a e₂ e i h r₂ r₁ r₄ r₂ r₃ f₂₁ u v
  exact paired7 g t a e₃ e₂ j i r₃ r₂ r₆ r₄ r₅ f₃₂
    ((depth g j h r₃ r₁ s₃₁ f₃₁).resolve_right v)
    ((depth g i h r₂ r₁ r₃ f₂₁).resolve_right v)



theorem triangle7 (g : 480<d) (t : coord T=tx d) (a : ¬ram p d)
    (e : R∈lane T) (c : Node d r) (z : singular r ((15:ℤ) • R)) : (p:ℤ)^7∣Clover.form d := by
  apply together7 g t e a c
  · apply Classical.byContradiction
    intro m
    apply c.mul_away g m 5
    rw [← mul_zsmul]
    exact z
  apply Classical.byContradiction
  intro m
  apply c.mul_away g m 3
  rw [← mul_zsmul]
  exact z

omit [Fact p.Prime] in
theorem observed (g : 480<d)
    (x : Actual d k) (q : p.Prime) (l : (p:ℤ)∣k) : support p d := by
  obtain ⟨T,R,P,t,⟨Y,v,n,rfl⟩,b,e,f,_,rfl⟩ := x
  by_cases a : ram p d
  · exact .inl a
  have : Fact p.Prime := ⟨q⟩
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr l
  obtain ⟨i,j⟩ := common P (nonzero a).1 z
  obtain ⟨root,c,w⟩ := make_node P i j
  rw [e,f,Int.cast_natCast] at w
  right
  apply triangle7 g t a v c
  exact Classical.byContradiction (fun u ↦ c.away g (c.mul_away g (fixed_away c a t) n) u ⟨b,w⟩)

theorem shared {x y : ℤ} (g : 480<d) (t : coord ((15:ℤ) • R)=tx d)
    (c : Track R)
    (u : coord ((3:ℤ) • R)=(x:ℚ)) (v : coord ((5:ℤ) • R)=(y:ℚ))
    (e : N5 d x=Dogwood.E d x^2*(z-x)) (b : N3 d y=Dogwood.B d y^2*(z-y))
    (f : (p:ℤ)∣Dogwood.E d x) (h : (p:ℤ)∣Dogwood.B d y) : support p d := by
  by_cases a : ram p d
  · exact .inl a
  have r := five_node a e f
  have j := three_node a b h
  have l := gives (p:=p) c.five.nz v
  rw [← same_root a r j] at l
  have e₀ : R∈lane ((15:ℤ) • R) := ⟨15,1,by decide,by rw [one_zsmul]⟩
  exact .inr (together7 g t e₀ a r (gives c.three.nz u) l)

end
end A366724.Ironwood
#print axioms A366724.Ironwood.together7
#print axioms A366724.Ironwood.triangle7
#print axioms A366724.Ironwood.observed
#print axioms A366724.Ironwood.shared
end

/- IronwoodCertificate -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

structure Certificate (d x y z : ℤ) : Prop where
  fixed : 9*z=261-8*d^2
  three : N3 d y=Dogwood.B d y^2*(z-y)
  five : N5 d x=Dogwood.E d x^2*(z-x)
  pos3 : 0<rhs d y
  pos5 : 0<rhs d x
  nonzero3 : Dogwood.B d y≠0
  nonzero5 : Dogwood.E d x≠0
  dv3 : Dogwood.B d y∣Dogwood.Z d
  dv5 : Dogwood.E d x∣Dogwood.Z d^3
  common : ∀ p : ℕ, p.Prime → (p:ℤ)∣Dogwood.E d x → (p:ℤ)∣Dogwood.B d y → support p d

def Includes (d M : ℤ) :=
  ∀ p n : ℕ, p.Prime → support p d → (p:ℤ)^n∣Clover.form d → (p:ℤ)^n∣M

theorem prod_global {M : ℤ} (g : 480<d) (c : Certificate d x y z) (e : Includes d M) :
    Dogwood.E d x * Dogwood.B d y^3 ∣ Dogwood.Z d^3*(64*d^2*M)^3 := by
  by_cases f : Clover.form d=0
  · have : Dogwood.Z d=0 := by rw [show Dogwood.Z d=64*d^2*Clover.form d by unfold Dogwood.Z total Clover.form;ring,f,mul_zero]
    rw [this,zero_pow (by decide),zero_mul]
    exact dvd_zero _
  have v : 0<d := by omega
  have a : 64*d^2≠0 := by positivity
  have j : Dogwood.Z d=64*d^2*Clover.form d := by unfold Dogwood.Z total Clover.form;ring
  apply by_order (mul_ne_zero c.nonzero5 (pow_ne_zero 3 c.nonzero3))
  intro p hp n t
  have l := Dogwood.eval p c.nonzero5
  have r := eval p c.nonzero3
  have w := l.mul (r.pow 3)
  have u := t.unique w
  rw [u,pow_add]
  by_cases b : (p:ℤ)∣Dogwood.E d x
  case neg =>
    have y : (Dogwood.E d x).natAbs.factorization p=0 := (of_unit (a:=0)
      (show Dogwood.E d x=(p:ℤ)^0*Dogwood.E d x by simp) b).unique l |>.symm
    rw [y,pow_zero,one_mul]
    exact dvd_mul_of_dvd_left ((r.pow 3).low.trans (pow_dvd_pow_of_dvd c.dv3 3)) _
  by_cases h : (p:ℤ)∣Dogwood.B d y
  case neg =>
    have y₀ : (Dogwood.B d y).natAbs.factorization p=0 := (of_unit (a:=0)
      (show Dogwood.B d y=(p:ℤ)^0*Dogwood.B d y by simp) h).unique r |>.symm
    rw [y₀,zero_mul,pow_zero,mul_one]
    exact dvd_mul_of_dvd_left (l.low.trans c.dv5) _
  apply mul_dvd_mul (l.low.trans c.dv5)
  rw [pow_mul]
  apply pow_dvd_pow_of_dvd
  have q := eval p f
  have s := eval p a
  have i := r.low.trans c.dv3
  rw [j] at i
  have m := (s.mul q).le i
  exact (pow_dvd_pow _ m).trans (Dogwood.times s.low (e p _ hp.out (c.common p hp.out b h) q.low))

theorem bounded_certificate (g : 480<d) (h : room d) (c : Fifteenth d) :
    ∃ x y z : ℤ, Certificate d x y z ∧ 2*|x| ≤ 3*d^2 ∧ 2*|y| ≤ 3*d^2 := by
  obtain ⟨S,s,t,k,_⟩ := c
  obtain ⟨x,u⟩ := s.three.integer
  obtain ⟨y,v⟩ := s.five.integer
  obtain ⟨z,e⟩ := k.integer
  have f : 9*z=261-8*d^2 := by
    have a := e.symm.trans t
    rw [tx,eq_div_iff (by norm_num),mul_comm] at a
    exact_mod_cast a
  have y₀ : coord ((3:ℤ) • ((5:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  have x₀ : coord ((5:ℤ) • ((3:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  obtain ⟨b,l,r⟩ := three_integral g h s.five.nz v y₀
  have n : (5:ℤ) • ((3:ℤ) • S)≠0 := by rw [← mul_zsmul];exact k.nz
  obtain ⟨i,j,w⟩ := five_integral g h s.three.nz u n x₀
  have z₀ : (z:ℚ)≤(d:ℚ)^2 := by
    exact_mod_cast (show z≤d^2 by linarith only [f,pow_le_pow_left₀ (by decide) g.le 2])
  refine ⟨x,y,z,⟨f,b,i,pos_rhs g s.five.nz v,pos_rhs g s.three.nz u,l,j,r,w,?_⟩,
    small g s.three.nz u (fun q ↦ z₀.not_gt (x₀ ▸ fifth_right g h s.three.nz n q)),
    small g s.five.nz v (fun q ↦ z₀.not_gt (y₀ ▸ shift_right g h s.five.nz q))⟩
  intro p q
  have : Fact p.Prime := ⟨q⟩
  exact shared g t s u v i b

theorem bound_global {M : ℤ} (g : 480<d) (h : room d)
    (c : Fifteenth d) (s : 0<M) (w : Includes d M) :
    d^2≤16384*M := by
  obtain ⟨x,y,z,t,b,e⟩ := bounded_certificate g h c
  obtain ⟨_,zp,zb⟩ := Z_bound g
  have l : 0<d := by omega
  have r := prod_global g t w
  have u : -Dogwood.E d x*Dogwood.B d y^3 ∣ Dogwood.Z d^3*(64*d^2*M)^3 := by rwa [neg_mul,neg_dvd]
  have v := Int.le_of_dvd (by positivity) u
  have a := mul_le_mul (E_bound g b) (pow_le_pow_left₀ (by positivity) (B_bound g e) 3)
    (by positivity) ((show 0≤8*d^24 by positivity).trans (E_bound g b))
  have n := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ zp.le zb 3)
    (show 0≤(64*d^2*M)^3 by positivity)
  have k := a.trans (v.trans n)
  apply (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 3≠0)).mp
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<64*d^42 by positivity)
  linarith only [k]

end
end A366724.Ironwood
#print axioms A366724.Ironwood.prod_global
#print axioms A366724.Ironwood.bounded_certificate
#print axioms A366724.Ironwood.bound_global
end

/- IronwoodCases -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem small_image (g : 480<d) (e : d%4=2) (s : 9∣d) (c : Budget d H)
    (q : T≠0) (t : coord T=tx d) (b : ht R≤3*d^2) (l : R∈lane T) :
    ∃ n : ℤ, n.natAbs<31 ∧ (15:ℤ) • R=n • T := by
  obtain ⟨z,f⟩ := Lupin.section_growth g q t s e
  have h : 2*ht T<39*d^2 := by linarith only [z,pow_le_pow_left₀ (by decide) g.le 2]
  obtain ⟨n,p⟩ := times_fifteen g t c (base_mem T) q h l
  exact ⟨n,range_n g t c z f b p,p⟩

theorem when_nine {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (p₀ : 0<a) (q₀ : d%4=2) (b₀ : 9∣d) (c : Budget d H) :
    Twin d ∨ Occurs a u d := by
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
  obtain ⟨j₁,u₁,f₁⟩ := small_image g q₀ b₀ c q rfl k.le j
  have y := four_left g q₀ b₀ q rfl (l.trans w) f₁ u₁ l.ne v₀ d₁
    (Lupin.chord_size g p₀ i f) w₁ s
  have notpair := Chestnut.deny g q₀ b₀ (classify g h₀ f) q rfl z₀ v₀ d₁ s f₁
  have which : j₁= -7 ∨ j₁=17 := by
    rcases y with t|t|t|t
    · exact (notpair (.inl t)).elim
    · exact .inl t
    · exact (notpair (.inr t)).elim
    exact .inr t
  exact .inr ⟨g,_,p,b,v₀,either_way g f₁ which ⟨n,x,rfl⟩
    (whole_fixed q rfl b₀) ⟨z₀,_,v₀⟩⟩


theorem when_coprime {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (q₀ : d%4=2) (b₀ : ¬3∣d) (u₀ : Budget d H) : Twin d := by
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
  have s : P∉lane T := by
    intro y
    have i : 2*ht T < 39*d^2 := by linarith only [h,pow_le_pow_left₀ (by decide) g.le 2]
    obtain ⟨m,t⟩ := times_fifteen g rfl u₀ (base_mem T) q i y
    exact Cypress.reject g b₀ n (u:=x) rfl (T:=T) rfl m t
  apply LinearIndependent.pair_iff.mpr
  intro m n y
  have h := Clover.outside g w s m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
  exact ⟨h.1,neg_eq_zero.mp h.2⟩

end
end A366724.Ironwood
#print axioms A366724.Ironwood.small_image
#print axioms A366724.Ironwood.when_nine
#print axioms A366724.Ironwood.when_coprime
end

/- IronwoodMass -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem heavy {M : ℤ} (g : 480<d) (l : 0<M) (w : Includes d M) (t : Cypress.high d) :
    d^10 < (2048*M)^3 := by
  obtain ⟨k,j,a,e,h⟩ := Cypress.take_weight g t
  have y : k^2≠0 := by
    intro v
    have f := h.divides
    rw [v,zero_dvd_iff] at f
    exact (Z_bound g).1.ne' f
  have r : k^2∣M := by
    apply by_order y
    intro p hp n q
    by_cases s : n=0
    · rw [s,pow_zero];exact one_dvd _
    have b := (ip p).dvd_of_dvd_pow ((dvd_pow_self _ s).trans q.low)
    exact w p n hp.out (observed g a hp.out (b.trans e)) (q.low.trans h.divides)
  exact h.size.trans_le (pow_le_pow_left₀ (by positivity)
    (mul_le_mul_of_nonneg_left (Int.le_of_dvd l r) (by decide)) 3)

theorem mass_rule {a M : ℤ} (g : 480<d) (x : d%4=2)
    (f : 0<a) (i : 0<u) (e : Fork.AP a u d 1) (t : ¬Twin d) (v : 3∣d → 9∣d)
    (s : 0<M) (w : Includes d M) : d^2≤16384*M ∧ (¬3∣d → d^10 < (2048*M)^3) := by
  by_cases h : Cypress.high d
  · have p := heavy g s w h
    refine ⟨?_,fun _ ↦ p⟩
    have a₀ : 0<d := by omega
    have j : (d^2)^3≤(2048*M)^3 := by
      rw [← pow_mul]
      exact (pow_le_pow_right₀ (by omega) (by decide)).trans p.le
    have y := (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 3≠0)).mp j
    omega
  obtain ⟨H,c⟩ := Cypress.int_thin_of_not_deep g h
  have j : 3∣d := Classical.byContradiction (fun b ↦ t (when_coprime g i e x b c))
  obtain p|p := when_nine g i e f x (v j) c
  · exact (t p).elim
  exact ⟨bound_global g (.inl x) p.image s w,fun m ↦ (m j).elim⟩

end
end A366724.Ironwood
#print axioms A366724.Ironwood.heavy
#print axioms A366724.Ironwood.mass_rule
end

/- IronwoodFactors -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {N L p m a n : ℕ}

def radical (N : ℕ) := ∏ p ∈ N.primeFactors, p
def selected (L p a : ℕ) := if p∣L ∨ 7≤a then p^a else 1
def body (L N : ℕ) := ∏ p ∈ N.primeFactors, selected L p (N.factorization p)
def wild (N : ℕ) := ∏ p ∈ N.primeFactors, if 7≤N.factorization p then p^(N.factorization p) else 1
def root7 (N : ℕ) := ∏ p ∈ N.primeFactors, p^(N.factorization p/7)
def special (L N : ℕ) := ∏ p ∈ N.primeFactors, if p∣L then p else 1

theorem factor (y : N≠0) : (∏ p ∈ N.primeFactors, p^(N.factorization p))=N := by
  have e := Nat.prod_factorization_pow_eq_self y
  rwa [Finsupp.prod,Nat.support_factorization] at e

theorem body_dvd (y : N≠0) : body L N∣N := by
  apply dvd_trans _ (dvd_of_eq (factor y))
  unfold body
  apply Finset.prod_dvd_prod_of_dvd
  intro i _
  simp only [selected]
  split
  · exact dvd_rfl
  exact one_dvd _

theorem special_dvd (v : L≠0) : special L N∣L := by
  unfold special
  rw [← Finset.prod_filter (fun p : ℕ ↦ p∣L) (fun p ↦ p)]
  refine (Finset.prod_dvd_prod_of_subset _ _ _ ?_).trans (Nat.prod_primeFactors_dvd L)
  intro p h
  obtain ⟨u,x⟩ := Finset.mem_filter.mp h
  exact Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors u,x,v⟩

theorem root7_dvd (y : N≠0) : root7 N^7∣N := by
  apply dvd_trans _ (dvd_of_eq (factor y))
  unfold root7
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  rw [← pow_mul]
  exact pow_dvd_pow _ (by omega)

theorem root7_prime (h : p.Prime) (y : N≠0) (z : p^7∣N) : p∣root7 N := by
  have x : p∈N.primeFactors := Nat.mem_primeFactors.mpr
    ⟨h,(dvd_pow_self _ (by decide : (7:ℕ)≠0)).trans z,y⟩
  have i := (h.pow_dvd_iff_le_factorization y).mp z
  apply dvd_trans _ (Finset.dvd_prod_of_mem _ x)
  exact dvd_pow_self _ (by omega)

end
end A366724.Ironwood
#print axioms A366724.Ironwood.factor
#print axioms A366724.Ironwood.body_dvd
#print axioms A366724.Ironwood.special_dvd
#print axioms A366724.Ironwood.root7_dvd
#print axioms A366724.Ironwood.root7_prime
end

/- IronwoodRadical -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {N L p m a n : ℕ}

theorem powers_dvd (N : ℕ) : wild N ∣ root7 N^13 := by
  unfold root7 wild
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  split
  · rw [← pow_mul]
    exact pow_dvd_pow _ (by omega)
  exact one_dvd _

theorem limited (v : L≠0) : body L N ∣ L^6*wild N := by
  apply dvd_trans _ (mul_dvd_mul_right (pow_dvd_pow_of_dvd (special_dvd (N:=N) v) 6) _)
  unfold body wild special
  rw [← Finset.prod_pow,← Finset.prod_mul_distrib]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  by_cases y : 7≤N.factorization p
  · rw [selected,if_pos (Or.inr y),if_pos y]
    exact dvd_mul_left _ _
  by_cases x : p∣L
  · rw [selected,if_pos (Or.inl x),if_pos x,if_neg y,mul_one]
    exact pow_dvd_pow _ (by omega)
  rw [selected,if_neg (not_or.mpr ⟨x,y⟩)]
  exact one_dvd _

theorem prime_index {u : ℕ} (g : 1≤u) :
    p^7 * selected L p u^6 ∣ (if p∣L then p else 1)^6 * (p^u)^7 := by
  by_cases x : p∣L
  · rw [selected,if_pos (Or.inl x),if_pos x,← pow_mul,← pow_mul,← pow_add,← pow_add]
    exact pow_dvd_pow _ (by omega)
  rw [selected,if_neg x,one_pow,one_mul,← pow_mul]
  by_cases y : 7≤u
  · rw [if_pos (Or.inr y),← pow_mul,← pow_add]
    exact pow_dvd_pow _ (by omega)
  rw [if_neg (not_or.mpr ⟨x,y⟩),one_pow,mul_one]
  exact pow_dvd_pow _ (by omega)

theorem radical_rule (v : L≠0) (y : N≠0) :
    radical N^7*body L N^6∣L^6*N^7 := by
  apply dvd_trans _ (mul_dvd_mul (pow_dvd_pow_of_dvd (special_dvd (N:=N) v) 6)
    (pow_dvd_pow_of_dvd (dvd_of_eq (factor y)) 7))
  unfold radical body special
  simp only [← Finset.prod_pow,← Finset.prod_mul_distrib]
  apply Finset.prod_dvd_prod_of_dvd
  intro p h
  obtain ⟨f,s,_⟩ := Nat.mem_primeFactors.mp h
  exact prime_index ((f.pow_dvd_iff_le_factorization y).mp (by rwa [pow_one]))

end
end A366724.Ironwood
#print axioms A366724.Ironwood.powers_dvd
#print axioms A366724.Ironwood.limited
#print axioms A366724.Ironwood.prime_index
#print axioms A366724.Ironwood.radical_rule
end

/- IronwoodOutside -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {d a u v g : ℤ} {p n : ℕ}

def size (d : ℤ) := (Clover.form d).natAbs
def outside (d : ℤ) := cap d * (Dogwood.extra d).natAbs

theorem size_pos (g : 480<d) : 0<size d := Int.natAbs_pos.mpr (Z_bound g).1.ne'

theorem outside_pos (d : ℤ) : 0<outside d := by
  unfold outside
  apply Nat.mul_pos
  · unfold cap;split_ifs <;> decide
  exact Int.natAbs_pos.mpr (by have x := (extra_info d).1;omega)

theorem marked (e : d%4=2) (q : p.Prime) (r : ram p d)
    (k : (p:ℤ)∣Clover.form d) : p∣outside d := by
  by_cases y : p=2
  · subst p
    exact (odd_product e k).elim
  by_cases z : p=3
  · subst p
    have b : 3∣d := by
      by_contra h
      have c : (d:ZMod 3) ≠ 0 := mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp h
      have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr k
      unfold Clover.form Hinge.Q Hinge.G at a
      push_cast at a
      exact (show ∀ d : ZMod 3, d≠0 → Hinge.Q d*Hinge.G d≠0 by decide) _ c a
    exact dvd_mul_of_dvd_left (cap3 b) _
  have m : 5≤p := by
    by_contra! i
    interval_cases p <;> first | omega | revert q;decide
  rcases Dogwood.options r q m k with ⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩|⟨rfl,b⟩
  · exact dvd_mul_of_dvd_left (cap29 b) _
  · exact dvd_mul_of_dvd_left (cap5 b) _
  · exact dvd_mul_of_dvd_left (cap659 b) _
  · exact dvd_mul_of_dvd_left (cap331553 b) _
  unfold outside Dogwood.extra
  rw [if_pos b]
  exact dvd_mul_of_dvd_right (by decide) _

theorem captures_full (g : 480<d) (e : d%4=2) : Includes d (body (outside d) (size d)) := by
  intro p n q r f
  by_cases a : n=0
  · rw [a,pow_zero];exact one_dvd _
  have y := (size_pos g).ne'
  have j : p^n∣size d := by
    rw [← Nat.cast_pow,Int.natCast_dvd] at f
    exact f
  have p₀ : p∣size d := (dvd_pow_self _ a).trans j
  have b := (q.pow_dvd_iff_le_factorization y).mp j
  have l : p∈(size d).primeFactors := Nat.mem_primeFactors.mpr ⟨q,p₀,y⟩
  have t : p∣outside d ∨ 7≤(size d).factorization p := by
    rcases r with r|r
    · exact .inl (marked e q r (Int.natCast_dvd.mpr p₀))
    rw [← Nat.cast_pow,Int.natCast_dvd] at r
    exact .inr ((q.pow_dvd_iff_le_factorization y).mp r)
  rw [← Nat.cast_pow,Int.natCast_dvd_natCast]
  unfold body
  apply dvd_trans _ (Finset.dvd_prod_of_mem _ l)
  rw [selected,if_pos t]
  exact pow_dvd_pow _ b

end
end A366724.Ironwood
#print axioms A366724.Ironwood.size_pos
#print axioms A366724.Ironwood.outside_pos
#print axioms A366724.Ironwood.marked
#print axioms A366724.Ironwood.captures_full
end

/- IronwoodStrong -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {d a u v g : ℤ} {p n : ℕ}

structure Necessary (d : ℤ) : Prop where
  parity : d%4=2
  triple : 3∣d → 9∣d
  factor7 : 2≤root7 (size d)
  divisor7 : root7 (size d)^7 ∣ size d
  large : d^2 ≤ 16384*(body (outside d) (size d):ℤ)
  sharper : ¬3∣d → d^10 < (2048*(body (outside d) (size d):ℤ))^3
  cover : body (outside d) (size d) ∣ outside d^6 * wild (size d)
  supported : wild (size d) ∣ root7 (size d)^13
  small_radical : d^12*(radical (size d):ℤ)^7 ≤
    (16384*(outside d:ℤ))^6*(size d:ℤ)^7
  smaller_radical : ¬3∣d → d^20*(radical (size d):ℤ)^7 <
    (2048*(outside d:ℤ))^6*(size d:ℤ)^7

theorem radical_bounds {M W F r : ℤ} (w : 0<W) (v : 0<F) (z : 0 < r)
    (a : d^2≤16384*M) (b : ¬3∣d → d^10<(2048*M)^3)
    (f : r^7*M^6∣W^6*F^7) :
    d^12*r^7 ≤ (16384*W)^6*F^7 ∧ (¬3∣d → d^20*r^7 < (2048*W)^6*F^7) := by
  have e := Int.le_of_dvd (by positivity) f
  constructor
  · have h := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) a 6)
      (show 0≤ r^7 by positivity)
    linarith only [h,e]
  intro y
  have h := mul_lt_mul_of_pos_right (pow_lt_pow_left₀ (b y)
    (show 0≤d^10 by positivity) (show (2:ℕ)≠0 by decide)) (show 0 < r^7 by positivity)
  linarith only [h,e]

theorem strong (g : 480<d) (h : 0<a) (i : 0<u) (e : Fork.AP a u d 1)
    (x : d%4=2) (k : 3∣d → 9∣d) (y : Seventh d) (t : ¬Twin d) : Necessary d := by
  have l := size_pos g
  have v := outside_pos d
  have m : 0 < body (outside d) (size d) := Nat.pos_of_dvd_of_pos (body_dvd l.ne') l
  have r : 0 < radical (size d) := Nat.pos_of_dvd_of_pos (Nat.prod_primeFactors_dvd _) l
  obtain ⟨b,c⟩ := mass_rule g x h i e t k (by exact_mod_cast m) (captures_full g x)
  have s := radical_bounds (W:=(outside d:ℤ)) (F:=(size d:ℤ)) (r:=(radical (size d):ℤ))
    (by exact_mod_cast v) (by exact_mod_cast l) (by exact_mod_cast r) b c
    (by exact_mod_cast radical_rule v.ne' l.ne')
  refine ⟨x,k,?_,root7_dvd l.ne',b,c,limited v.ne',powers_dvd _,s.1,s.2⟩
  obtain ⟨p,q,o,j⟩ := y
  rw [← Nat.cast_pow,Int.natCast_dvd] at j
  have a₀ := root7_prime q l.ne' j
  have u₀ := Nat.pos_of_dvd_of_pos (root7_dvd l.ne') l
  have p₀ : 0 < root7 (size d) := Nat.pos_of_ne_zero (fun w ↦
    (by rw [w,zero_pow (by decide)] at u₀;exact (lt_irrefl _ u₀)))
  have := Nat.le_of_dvd p₀ a₀
  omega

end
end A366724.Ironwood
#print axioms A366724.Ironwood.radical_bounds
#print axioms A366724.Ironwood.strong
end

/- IronwoodFinal -/
section
namespace A366724.Ironwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {d a u v g : ℤ} {p n : ℕ}

def Needed (d : ℤ) := Twin d ∨ Necessary d

theorem physical (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  by_cases t : Twin d
  · exact .inl t
  obtain ⟨x,k,s⟩ := (show Twin d ∨ _ from Dogwood.physical f i j l e).resolve_left t
  exact .inr (strong g f i e x k s t)

theorem all_ratios (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ Necessary d := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|w
  · exact .inl p.two
  exact .inr w

end
end A366724.Ironwood
#print axioms A366724.Ironwood.physical
#print axioms A366724.Ironwood.all_ratios
#print axioms A366724.Ironwood.integer_case
end


