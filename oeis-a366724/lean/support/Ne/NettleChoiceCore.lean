import NettleFree

/- NettleSplit -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem slope_square (p : 480<d) {i j : ℤ} (h : rhs d i=j^2)
    (f : (i^2-a d)^2-8*b d*i=4*j^2*k) :
    ∃ l : ℤ, l^2=k+2*i := by
  have v : j≠0 := by
    intro e
    apply integral p i
    rw [h,e];norm_num
  have q : (3*i^2+a d)^2=(2*j)^2*(k+2*i) := by
    unfold rhs at h
    linear_combination f+8*i*h
  have g : 2*j ∣ 3*i^2+a d := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp ⟨_,q⟩
  obtain ⟨l,e⟩ := g
  rw [e,mul_pow] at q
  exact ⟨l,mul_left_cancel₀ (pow_ne_zero 2 (mul_ne_zero (by decide) v)) q⟩

theorem shift_square {j : ℤ} (h : rhs d (y+29)=j^2)
    (f : ((y+29)^2-a d)^2-8*b d*(y+29)=4*j^2*k) :
    j^2=y^2*(y+87)+d*C d*y-d^2*B d ∧
    4*j^2*(k-29)=(y^2-d*C d)^2+4*d^2*B d*(2*y+87) := by
  unfold rhs a b at h
  unfold a b at f
  unfold B C
  constructor
  · linear_combination -h
  linear_combination -f+116*h

theorem split {j g : ℤ} (p : 0<g) (e : d=g*v)
    (h : rhs d (g*u+29)=j^2)
    (f : ((g*u+29)^2-a d)^2-8*b d*(g*u+29)=4*j^2*k) :
    ∃ r s : ℤ, r^2=u^2*(g*u+87)+v*C d*u-v^2*B d ∧
      2*s=g*u^2-v*C d ∧ r^2*(k-29)=s^2+v^2*B d*(2*g*u+87) := by
  obtain ⟨t,b⟩ := shift_square h f
  have a : j^2=g^2*(u^2*(g*u+87)+v*C d*u-v^2*B d) := by
    rw [e] at t ⊢
    linear_combination t
  obtain ⟨r,rfl⟩ := (Int.pow_dvd_pow_iff (a:=g) (b:=j) (n:=2) (by decide)).mp ⟨_,a⟩
  rw [mul_pow] at a
  have w : (g*u^2-v*C d)^2=2^2*(r^2*(k-29)-v^2*B d*(2*g*u+87)) := by
    apply mul_left_cancel₀ (pow_ne_zero 2 p.ne')
    rw [e] at b ⊢
    linear_combination -b
  obtain ⟨s,i⟩ := (Int.pow_dvd_pow_iff (a:=2) (b:=g*u^2-v*C d) (n:=2)
    (by decide)).mp ⟨_,w⟩
  rw [i] at w
  refine ⟨r,s,mul_left_cancel₀ (pow_ne_zero 2 p.ne') a,i.symm,?_⟩
  linarith only [w]

end
end A366724.Nettle
#print axioms A366724.Nettle.slope_square
#print axioms A366724.Nettle.shift_square
#print axioms A366724.Nettle.split
end

/- NettleFour -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

abbrev R4 := ZMod 4

theorem low4 : ∀ i j l k : R4,
    (i^2- -2523)^2-8*48778*i=4*j^2*k →
    l^2=k+2*i → 2*k=2 → k=3 ∧ 2*(i-29)=0 := by decide +kernel

set_option maxHeartbeats 1500000 in
theorem no4 : ∀ g u v r s : R4, g*v=0 → 2*(g*u)=0 →
    (2*u≠0 ∨ 2*v≠0) →
    r^2=u^2*(g*u+87)+v*(-1728)*u-v^2*(-841) →
    2*s=g*u^2-v*(-1728) →
    r^2*(3-29)=s^2+v^2*(-841)*(2*g*u+87) → False := by decide +kernel

theorem cp4 (z : IsCoprime u v) : 2*(u:R4)≠0 ∨ 2*(v:R4)≠0 := by
  obtain ⟨i,j,h⟩ := z
  have a := congrArg (Int.cast (R:=R4)) h
  push_cast at a
  by_contra! t
  apply (show (2:R4)≠0 by decide)
  linear_combination -2*a+(i:R4)*t.1+(j:R4)*t.2

theorem four_exclude (p : 480<d) (h : 4∣d) {k : ℤ} (o : Odd k) : ¬Preimage d k := by
  rintro ⟨i,j,t,f⟩
  obtain ⟨l,m⟩ := slope_square p t f
  have z : (d:R4)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd d 4).mpr (by exact_mod_cast h)
  have w : (k:R4)=3 ∧ 2*((i:R4)-29)=0 := by
    have a := congrArg (Int.cast (R:=R4)) f
    have b := congrArg (Int.cast (R:=R4)) m
    unfold Hinge.a Hinge.b at a
    push_cast at a b
    simp only [z,zero_pow (by decide : 4≠0),zero_pow (by decide : 3≠0),zero_pow (by decide : 2≠0),
      mul_zero,zero_add,sub_zero,zero_sub] at a
    apply low4 _ (j:R4) (l:R4) _ a b
    obtain ⟨r,m⟩ := o
    rw [m];push_cast
    exact (show ∀ x : R4, 2*(2*x+1)=2 by decide) _
  obtain ⟨v,u,c,e,s⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left (i-29) (by omega : d≠0))
  let g : ℤ := Int.gcd d (i-29)
  have gp : 0<g := by unfold g;exact_mod_cast Int.gcd_pos_of_ne_zero_left (i-29) (by omega : d≠0)
  have b : i=g*u+29 := by rw [mul_comm];exact sub_eq_iff_eq_add.mp s
  have a : d=g*v := e.trans (mul_comm _ _)
  rw [b] at t f
  obtain ⟨r,x,n,y,o⟩ := split gp a t f
  have m₁ := congrArg (Int.cast (R:=R4)) a
  have m₂ := congrArg (Int.cast (R:=R4)) b
  push_cast at m₁ m₂
  have m₃ := w.2
  rw [m₂,add_sub_cancel_right] at m₃
  apply no4 g u v r x (m₁.symm.trans z) m₃ (cp4 ((Int.isCoprime_iff_gcd_eq_one.mpr c).symm))
  · have A := congrArg (Int.cast (R:=R4)) n
    unfold B C at A
    push_cast at A
    simpa only [z,zero_pow (by decide : 3≠0),mul_zero,zero_add,zero_sub] using A
  · have A := congrArg (Int.cast (R:=R4)) y
    unfold C at A
    push_cast at A
    simpa only [z,zero_pow (by decide : 3≠0),mul_zero,zero_add,zero_sub] using A
  have A := congrArg (Int.cast (R:=R4)) o
  unfold B at A
  push_cast at A
  simpa only [z,mul_zero,zero_sub,w.1] using A

end
end A366724.Nettle
#print axioms A366724.Nettle.low4
#print axioms A366724.Nettle.no4
#print axioms A366724.Nettle.cp4
#print axioms A366724.Nettle.four_exclude
end

/- NettleQuartet -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem chord_odd (a u : ℤ) (h : 2∣d) : Odd (chord d u a) := by
  obtain ⟨k,rfl⟩ := h
  refine ⟨18*a^2+38*a*k+36*a*u+18*a+24*k^2+44*k*u+19*k+21*u^2+18*u-25,?_⟩
  unfold chord;ring

theorem chord_even (a u : ℤ) (h : Odd d) : Even (chord d u a) := by
  obtain ⟨k,rfl⟩ := h
  refine ⟨18*a^2+19*a*(2*k+1)+36*a*u+18*a+6*(2*k+1)^2+22*(2*k+1)*u+
    19*k+21*u^2+18*u-15,?_⟩
  unfold chord;ring

theorem four_independent {a : ℤ} (p : 480<d) (h : 4∣d) (i : 0<u)
    (f : Fork.AP a u d 1) : Yarrow.Twin d := by
  rcases based p i f with z|⟨_,w⟩
  · exact z
  exact (four_exclude p h (chord_odd a u (dvd_trans (by decide) h)) w).elim

end
end A366724.Nettle
#print axioms A366724.Nettle.chord_odd
#print axioms A366724.Nettle.chord_even
#print axioms A366724.Nettle.four_independent
end

/- NettleOddTable -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

abbrev R16 := ZMod 16
abbrev R128 := ZMod 128

theorem mod16 : ∀ d i : R16, 8*d=8 →
    4*((i^2-a d)^2-8*b d*i)=0 → rhs d i=0 := by decide +kernel

theorem residue16 {i j : ℤ} (z : Odd d) (h : rhs d i=j^2)
    (f : (i^2-a d)^2-8*b d*i=4*j^2*k) : 4 ∣ j := by
  have w : 8*(d:R16)=8 := by
    obtain ⟨m,rfl⟩ := z
    push_cast
    exact (show ∀ y : R16, 8*(2*y+1)=8 by decide) _
  have t : 4*(((i:R16)^2-a (d:R16))^2-8*b (d:R16)*i)=0 := by
    have v := congrArg (Int.cast (R:=R16)) f
    unfold a b at v ⊢
    push_cast at v
    rw [v,←mul_assoc,←mul_assoc,show (4:R16)*4=0 by decide,zero_mul,zero_mul]
  have e : (j:R16)^2=0 := by
    have u := congrArg (Int.cast (R:=R16)) h
    have y := mod16 _ _ w t
    unfold rhs a b at u y;push_cast at u
    exact u.symm.trans y
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  have i := (ZMod.intCast_zmod_eq_zero_iff_dvd (j^2) 16).mp (by rw [Int.cast_pow];exact e)
  exact i

theorem sq128 : ∀ j : R128, (4*j)^2=0 ∨ (4*j)^2=16 ∨ (4*j)^2=64 := by decide +kernel

def oddCase (d i : R128) := rhs d i=16 ∧ 2*(b d*i)=0 ∧
   (((4*d=4*7 ∨ 4*d=4*25) ∧ 4*(i^2-a d)=0) ∨
    ((4*d=4*15 ∨ 4*d=4*17) ∧ 4*(i^2-a d)=4*16))

instance (d i : R128) : Decidable (oddCase d i) := by unfold oddCase;infer_instance

set_option maxHeartbeats 4800000 in
set_option maxRecDepth 4096 in
theorem odd_table : ∀ d : R128, 64*d=64 → ∀ i : R128, (i^2-a d)^2-8*b d*i=0 →
    (rhs d i=0 ∨ rhs d i=16 ∨ rhs d i=64) → oddCase d i := by decide +kernel

end
end A366724.Nettle
#print axioms A366724.Nettle.mod16
#print axioms A366724.Nettle.residue16
#print axioms A366724.Nettle.sq128
#print axioms A366724.Nettle.odd_table
end

/- NettleOdd -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem down (r : ℤ) (h : 4*(d:R128)=4*r) (p : 0≤r) (q : r<32) :
    d%32=r := by
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*d-4*r) 128).mp (by
    push_cast;rw [h,sub_self])
  change (128:ℤ) ∣ 4*d-4*r at z
  omega

theorem squeeze8 {i y z : ℤ} (h : (i:R128)=16) (j : 2*(y:R128)=0)
    {r : ℤ} (n : 4*(z:R128)=4*r) (t : z^2-8*y=4*i*k)
    {a : ℤ} (l : r^2=64*a) (p : 0≤a) (q : a<8) : k%8=a := by
  have b := (ZMod.intCast_zmod_eq_zero_iff_dvd (i-16) 128).mp
    (by push_cast;rw [h,sub_self])
  have c := (ZMod.intCast_zmod_eq_zero_iff_dvd (2*y) 128).mp (by push_cast;exact j)
  have d := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*z-4*r) 128).mp (by push_cast;rw [n,sub_self])
  change (128:ℤ) ∣ i-16 at b
  change (128:ℤ) ∣ 2*y at c
  change (128:ℤ) ∣ 4*z-4*r at d
  obtain ⟨u,e⟩ := b
  obtain ⟨v,f⟩ := c
  obtain ⟨w,g⟩ := d
  have m : z=r+32*w := by omega
  have o : 8 ∣ r := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp ⟨a,l⟩
  obtain ⟨s,rfl⟩ := o
  have x : k-a=8*(w*s+2*w^2-v-u*k) := by
    rw [m] at t
    linarith only [t,l,f,congrArg (fun a : ℤ ↦ a*k) e]
  have y : 8 ∣ k-a := ⟨_,x⟩
  omega

theorem odd_filter (p : Odd d) (q : Even k) (f : Preimage d k) :
    ((d%32=7 ∨ d%32=25) ∧ k%8=0) ∨ ((d%32=15 ∨ d%32=17) ∧ k%8=4) := by
  obtain ⟨i,j,h,y⟩ := f
  obtain ⟨r,e⟩ := residue16 p h y
  have v : 64*(d:R128)=64 := by
    obtain ⟨l,rfl⟩ := p
    push_cast
    exact (show ∀ x : R128, 64*(2*x+1)=64 by decide +kernel) _
  have t : ((i:R128)^2-a (d:R128))^2-8*b (d:R128)*i=0 := by
    obtain ⟨w,rfl⟩ := q
    rw [e] at y
    have z := congrArg (Int.cast (R:=R128)) y
    unfold a b at z ⊢
    push_cast at z
    rw [z,show 4*(4*(r:R128))^2*(w+w)=128*r^2*w by ring,
        show (128:R128)=0 by decide,zero_mul,zero_mul]
  have aa : rhs (d:R128) i=(4*(r:R128))^2 := by
    rw [e] at h
    have z := congrArg (Int.cast (R:=R128)) h
    unfold rhs Hinge.a b at z ⊢
    push_cast at z
    exact z
  have hh := sq128 (r:R128)
  rw [← aa] at hh
  obtain ⟨a₁,b₁,t⟩ := odd_table _ v _ t hh
  have i₁ : ((j^2:ℤ):R128)=16 := by rw [Int.cast_pow,e,Int.cast_mul,Int.cast_ofNat,← aa];exact a₁
  have i₂ : 2*((b d*i:ℤ):R128)=0 := by unfold b at b₁ ⊢;push_cast;exact b₁
  rw [mul_assoc 8 (b d)] at y
  rcases t with ⟨z,w⟩|⟨z,w⟩
  · left
    refine ⟨?_,squeeze8 i₁ i₂ (r:=0) (z:=i^2-a d) ?_ y (by decide) (by decide) (by decide)⟩
    · rcases z with z|z
      · left;exact down 7 (by simpa only [Int.cast_ofNat] using z) (by decide) (by decide)
      right;exact down 25 (by simpa only [Int.cast_ofNat] using z) (by decide) (by decide)
    unfold a at w ⊢;push_cast;simpa only [mul_zero] using w
  right
  refine ⟨?_,squeeze8 i₁ i₂ (r:=16) (z:=i^2-a d) ?_ y (by decide) (by decide) (by decide)⟩
  · rcases z with z|z
    · left;exact down 15 (by simpa only [Int.cast_ofNat] using z) (by decide) (by decide)
    right;exact down 17 (by simpa only [Int.cast_ofNat] using z) (by decide) (by decide)
  unfold a at w ⊢;push_cast;exact w

end
end A366724.Nettle
#print axioms A366724.Nettle.down
#print axioms A366724.Nettle.squeeze8
#print axioms A366724.Nettle.odd_filter
end

/- NettleEven -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

abbrev R32 := ZMod 32

set_option maxHeartbeats 1200000 in
theorem even_table : ∀ d : R32, 8*d=16 → ∀ i k : R32, 16*k=16 →
    (i^2-a d)^2-8*b d*i=4*rhs d i*k → 8*i=8 := by decide +kernel

theorem even_filter (p : 480<d) (e : d%4=2) (q : Odd k) (f : Preimage d k) :
    k%8=7 := by
  obtain ⟨i,j,h,y⟩ := f
  obtain ⟨l,v⟩ := slope_square p h y
  have d₁ : 8*(d:R32)=16 := by
    have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (8*d-16) 32).mpr
      (by change (32:ℤ)∣8*d-16;omega)
    push_cast at z
    exact sub_eq_zero.mp z
  have k₁ : 16*(k:R32)=16 := by
    obtain ⟨t,rfl⟩ := q
    push_cast
    exact (show ∀ x : R32, 16*(2*x+1)=16 by decide) _
  have i₁ : 8*(i:R32)=8 := by
    apply even_table _ d₁ _ _ k₁
    rw [← h] at y
    have z := congrArg (Int.cast (R:=R32)) y
    unfold rhs a b at z ⊢
    push_cast at z
    exact z
  have r : 4*((l:R32)^2)=4 := (show ∀ n : R32,
      16*n^2=16 → 4*n^2=4 by decide) _ (by
    have z := congrArg (Int.cast (R:=R32)) v
    push_cast at z
    rw [z,mul_add,←mul_assoc 16,show (16:R32)*2=0 by decide,zero_mul,add_zero,k₁])
  have w : 4*(k:R32)=4*7 := by
    have z := congrArg (Int.cast (R:=R32)) v
    push_cast at z
    rw [z,mul_add,←mul_assoc 4,show (4:R32)*2=8 by decide,i₁] at r
    exact (show ∀ n : R32, 4*n+8=4 → 4*n=4*7 by decide) _ r
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*k-4*7) 32).mp
    (by push_cast;rw [w];decide)
  change (32:ℤ) ∣ 4*k-4*7 at z
  omega

end
end A366724.Nettle
#print axioms A366724.Nettle.even_table
#print axioms A366724.Nettle.even_filter
end

/- NettleTable -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

def gate (d k : ℤ) := (d%4=2 ∧ k%8=7) ∨
  ((d%32=7 ∨ d%32=25) ∧ k%8=0) ∨ ((d%32=15 ∨ d%32=17) ∧ k%8=4)

def allowed (d a u : ℤ) :=
  (d%4=2 ∧ (4*a+d+2)%32=0 ∧ (2*u+d)%8=0) ∨
  (d%32=7 ∧ ((a%8=3 ∧ u%4=1) ∨ (a%8=4 ∧ u%4=0))) ∨
  (d%32=15 ∧ ((a%8=2 ∧ u%4=2) ∨ (a%8=5 ∧ u%4=3))) ∨
  (d%32=17 ∧ ((a%8=2 ∧ u%4=1) ∨ (a%8=5 ∧ u%4=2))) ∨
  (d%32=25 ∧ ((a%8=3 ∧ u%4=0) ∨ (a%8=4 ∧ u%4=3)))

instance (d k : ℤ) : Decidable (gate d k) := by unfold gate;infer_instance
instance (d a u : ℤ) : Decidable (allowed d a u) := by unfold allowed;infer_instance

def ap (d a u : ℤ) := Stone.P a+Stone.P (a+(u+d)+u)-2*Stone.P (a+(u+d))

theorem gated (p : 480<d) {a : ℤ} (h : Preimage d (chord d u a)) : gate d (chord d u a) := by
  rcases Int.even_or_odd d with w|w
  · have l : 2 ∣ d := even_iff_two_dvd.mp w
    have b := chord_odd a u l
    have e : d%4=2 := by
      by_contra z;exact four_exclude p (by omega) b h
    exact .inl ⟨e,even_filter p e b h⟩
  exact .inr (odd_filter w (chord_even a u w) h)

set_option maxHeartbeats 7500000 in
set_option maxRecDepth 8192 in
theorem allowed_table : ∀ d : Fin 32,
    (d.val%4=2 ∨ d.val=7 ∨ d.val=15 ∨ d.val=17 ∨ d.val=25) →
    ∀ a u : Fin 32, gate d.val (chord d.val u.val a.val) →
    ap d.val a.val u.val % 64=0 → allowed d.val a.val u.val := by decide +kernel

end
end A366724.Nettle
#print axioms A366724.Nettle.gated
#print axioms A366724.Nettle.allowed_table
end

/- NettleCube -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem shiftP (h : u ≡ v [ZMOD 32]) : Stone.P u ≡ Stone.P v [ZMOD 64] := by
  obtain ⟨t,rfl⟩ := Int.modEq_iff_add_fac.mp h
  apply Int.modEq_iff_dvd.mpr
  refine ⟨t*(2*u^3+3*u^2-13*u+41+16*t*(6*u^2+6*u-13)+512*t^2*(4*u+2)+16384*t^3),?_⟩
  unfold Stone.P;ring

theorem shiftV {a a' d' u' : ℤ}
    (i : a ≡ a' [ZMOD 8]) (j : d ≡ d' [ZMOD 8]) (k : u ≡ u' [ZMOD 8]) :
    chord d u a ≡ chord d' u' a' [ZMOD 8] := by
  unfold chord
  gcongr

theorem shiftAP {a a' d' u' : ℤ}
    (i : a ≡ a' [ZMOD 32]) (j : d ≡ d' [ZMOD 32]) (k : u ≡ u' [ZMOD 32]) :
    ap d a u ≡ ap d' a' u' [ZMOD 64] := by
  have w := i.add (k.add j)
  exact ((shiftP i).add (shiftP (w.add k))).sub ((shiftP w).mul_left 2)

def residue (a : ℤ) : Fin 32 := ⟨(a%32).toNat,by omega⟩

theorem size (a : ℤ) : ((residue a).val:ℤ)=a%32 := by
  unfold residue;simp only;omega

theorem shift32 (a : ℤ) : (residue a).val ≡ a [ZMOD (32:ℤ)] := by
  rw [size];unfold Int.ModEq;omega

theorem move (a u d : ℤ) (v : allowed (d%32) (a%32) (u%32)) : allowed d a u := by
  unfold allowed at v
  rw [show d%32%4=d%4 by omega,
    show (4*(a%32)+d%32+2)%32=(4*a+d+2)%32 by omega,
    show (2*(u%32)+d%32)%8=(2*u+d)%8 by omega,
    show d%32%32=d%32 by omega,show a%32%8=a%8 by omega,show u%32%4=u%4 by omega] at v
  exact v

theorem enter (d k : ℤ) (h : gate d k) :
    (residue d).val%4=2 ∨ (residue d).val=7 ∨ (residue d).val=15 ∨
    (residue d).val=17 ∨ (residue d).val=25 := by
  have := size d;unfold gate at h;omega

set_option maxHeartbeats 650000 in
theorem classify {a : ℤ} (p : 480<d) (h : Preimage d (chord d u a))
    (f : Fork.AP a u d 1) : allowed d a u := by
  have c := gated p h
  have y := shiftAP (shift32 a) (shift32 d) (shift32 u)
  have r : ap d a u=0 := by
    unfold ap
    unfold Fork.AP at f
    rw [one_mul,one_mul] at f
    exact sub_eq_zero.mpr f
  rw [r] at y
  have w := shiftV ((shift32 a).of_dvd (by decide : (8:ℤ)∣32))
    ((shift32 d).of_dvd (by decide)) ((shift32 u).of_dvd (by decide))
  have j : gate (residue d).val (chord (residue d).val (residue u).val (residue a).val) := by
    unfold gate at c ⊢
    unfold Int.ModEq at w
    rw [w,size,show d%32%4=d%4 by omega,show d%32%32=d%32 by omega]
    exact c
  have v := allowed_table (residue d) (enter d _ c)
    (residue a) (residue u) j y
  rw [size,size,size] at v
  exact move a u d v

end
end A366724.Nettle
#print axioms A366724.Nettle.shiftP
#print axioms A366724.Nettle.shiftV
#print axioms A366724.Nettle.shiftAP
#print axioms A366724.Nettle.classify
end

/- NettleChoice -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

def choice (a u d : ℤ) := Yarrow.Twin d ∨
    (Yarrow.Heavy d ∧ allowed d a u ∧ Preimage d (chord d u a))

theorem necessary {a : ℤ} (p : 480<d) (i : 0<u) (f : Fork.AP a u d 1) :
    choice a u d := by
  rcases based p i f with z|⟨b,h⟩
  · exact .inl z
  exact .inr ⟨b,classify p h f,h⟩

theorem general {a u v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (p : Fork.AP a u v g) :
    480 < g*v ∧ choice a (g*u) (g*v) := by
  have t := (all_ratios f i j k l p).1
  exact ⟨t,necessary t (mul_pos k i) (Sable.rescale p)⟩

end
end A366724.Nettle
#print axioms A366724.Nettle.necessary
#print axioms A366724.Nettle.general
end
