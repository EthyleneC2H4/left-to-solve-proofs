import CypressAll

/- TamarackSplit -/
section
namespace A366724.Tamarack
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ f₀ t₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

theorem split_at (t z : ℤ) :
    ∃ f l b : ℤ, F (3*t) (29+3*z) 1=9*f ∧ L (3*t) (29+3*z) 1=9*l ∧
      psi (3*t) (29+3*z) 1=27*b ∧ (f:ZMod 3)=t^2 := by
  have e : 27∣ F (3*t) (29+3*z) 1-9*t^2 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 27).mp
    unfold F a b
    push_cast
    exact (show ∀ t z : ZMod 27, (29+3*z)^3+a (3*t)*(29+3*z)*1^2+b (3*t)*1^3-9*t^2=0 by
      decide +kernel) t z
  have v : 9∣ L (3*t) (29+3*z) 1 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 9).mp
    unfold L a
    push_cast
    exact (show ∀ t z : ZMod 9, 3*(29+3*z)^2+a (3*t)*1^2=0 by decide +kernel) t z
  obtain ⟨u,h⟩ := e
  obtain ⟨l,m⟩ := v
  have j : F (3*t) (29+3*z) 1=9*(t^2+3*u) := by linarith only [h]
  refine ⟨t^2+3*u,l,3*l^2-4*(t^2+3*u)*(29+3*z),j,m,?_,?_⟩
  · rw [psi_sq,m,j];ring
  push_cast
  rw [show (3:ZMod 3)=0 by decide,zero_mul,add_zero]

theorem triple_eq (g : 480<d) (h : room d) (n : S≠0) (q : coord S=(k:ℚ)) :
    (coord ((3:ℤ) • S)-k)*(psi d k 1:ℚ)^2=
      8*(F d k 1:ℚ)*((L d k 1:ℚ)*psi d k 1+8*(F d k 1:ℚ)^2) := by
  obtain ⟨P,x,u,v⟩ := recover g n
  obtain ⟨I,j,_,_⟩ := recover g (show S+S≠0 from fun e ↦ n (real_no_two g e))
  have w := (Myrtle.Curve.three g h n).1
  rw [← x,← j] at w
  have i := trace_mul (twice_base g n x j) w
  rw [q,Rat.num_intCast] at u
  rw [q,Rat.den_intCast,Nat.cast_one] at v
  rwa [u,v,Int.cast_one,one_mul] at i

end
end A366724.Tamarack
#print axioms A366724.Tamarack.split_at
#print axioms A366724.Tamarack.triple_eq
end

/- TamarackAvoid -/
section
namespace A366724.Tamarack
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ f₀ t₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

theorem avoid (g : 480<d) (h : room d) (n : S≠0) (q : coord S=(k:ℚ))
    (a : 3∣d) (b : ¬9∣d) (c : 3∣k-29) :
    ¬singular (29:ZMod 3) ((3:ℤ) • S) := by
  obtain ⟨u,rfl⟩ := a
  obtain ⟨y,z⟩ := c
  rw [show k=29+3*y by omega] at q
  obtain ⟨f,l,j,s,t,v,r⟩ := split_at u y
  have i := triple_eq g h n q
  rw [s,t,v] at i
  have eq : (↑(j^2:ℤ):ℚ)*(coord ((3:ℤ) • S)-29)=
      ↑(3*y*j^2+8*f*(3*l*j+8*f^2):ℤ) := by
    push_cast at i ⊢
    linear_combination i/729
  intro p
  have w := marked eq p.2
  push_cast at w
  rw [r] at w
  have e : (u:ZMod 3)=0 :=
    (show ∀ u y j l : ZMod 3, 3*y*j^2+8*u^2*(3*l*j+8*(u^2)^2)=0 → u=0 by decide) _ _ _ _ w
  have d₀ : 3∣u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp e
  omega

theorem clean (h : coord T=tx d) (a : 3∣d) (b : ¬9∣d) : ¬singular (29:ZMod 3) T := by
  obtain ⟨u,rfl⟩ := a
  intro v
  have i := v.2
  rw [h,show tx (3*u)=↑(29-8*u^2:ℤ) by unfold tx;push_cast;ring] at i
  unfold along at i
  rw [Rat.num_intCast,Rat.den_intCast] at i
  push_cast at i
  have e : (u:ZMod 3)=0 :=
    (show ∀ u : ZMod 3, 29-8*u^2=29*1 → u=0 by decide) _ i
  have d₀ : 3∣u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp e
  omega

end
end A366724.Tamarack
#print axioms A366724.Tamarack.avoid
#print axioms A366724.Tamarack.clean
end

/- TamarackLocal -/
section
namespace A366724.Tamarack
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ f₀ t₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

theorem independent (g : 480<d) (h : room d) (t : coord T=tx d)
    (n : S≠0) (q : coord S=(k:ℚ)) (c : 3∣k-29)
    (a : 3∣d) (b : ¬9∣d) : S∉lane T := by
  have w : (d:ZMod 3)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr a
  have i : singular (29:ZMod 3) S := by
    refine ⟨n,?_⟩
    unfold along
    rw [q,Rat.num_intCast,Rat.den_intCast,Nat.cast_one,mul_one]
    have r := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr c
    rwa [Int.cast_sub,Int.cast_ofNat,sub_eq_zero] at r
  have p : ¬Myrtle.Curve.Third d := fun e ↦ b (Myrtle.Curve.exceptional g h e).1
  intro m
  exact avoid g h n q a b c (Myrtle.Curve.must_triple g p h t (node29 w) (clean t a b) m i)

theorem multiple {a : ℤ} (b : 3∣d) : 3 ∣ moved d u a-29 := by
  obtain ⟨k,rfl⟩ := b
  unfold moved Sable.shift Fork.Z Fork.M
  exact ⟨k*(2*a+1)-2*u^2-4*u*k,by ring⟩

end
end A366724.Tamarack
#print axioms A366724.Tamarack.independent
#print axioms A366724.Tamarack.multiple
end

/- TamarackFinal -/
section
namespace A366724.Tamarack
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem left_over {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (q₀ : d%4=2) (b₀ : 3∣d) (c : ¬9∣d) : Twin d := by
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
  have s : P∉lane T := independent g (.inl q₀) rfl n (k:=x) rfl (multiple b₀) b₀ c
  apply LinearIndependent.pair_iff.mpr
  intro m n y
  have h := Clover.outside g w s m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
  exact ⟨h.1,neg_eq_zero.mp h.2⟩

def Needed (d : ℤ) := Twin d ∨ (d%4=2 ∧
    ((¬3∣d ∧ Cypress.Seventh d) ∨ (9∣d ∧ Fifth d)))

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  by_cases h : d%4=2
  case neg => exact .inl (Alder.physical g i e h)
  by_cases x : 3∣d
  case neg =>
    rcases Cypress.physical f i j l e x with v|⟨_,r⟩
    · exact .inl v
    exact .inr ⟨h,.inl ⟨x,r⟩⟩
  by_cases y : 9∣d
  case neg => exact .inl (left_over g i e h x y)
  rcases Lupin.physical f i j l e with v|⟨_,r⟩
  · exact .inl v
  exact .inr ⟨h,.inr ⟨y,r⟩⟩

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ (3∣d → 9∣d) ∧ ∃ p : ℕ, p.Prime ∧ 5≤p ∧
      (p:ℤ)^(if (3:ℤ)∣d then (5:ℕ) else 7)∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|⟨r,⟨h,v⟩|⟨h,v⟩⟩
  · exact .inl p.two
  · rw [if_neg h]
    exact .inr ⟨r,fun y ↦ (h y).elim,v⟩
  rw [if_pos (show 3∣d by omega)]
  exact .inr ⟨r,fun _ ↦ h,v⟩

theorem exact_three {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (x : 3∣d) (y : ¬9∣d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) : Two d := by
  rcases integer_case f i j l e with v|⟨_,h,_⟩
  · exact v
  exact (y (h x)).elim

end
end A366724.Tamarack
#print axioms A366724.Tamarack.left_over
#print axioms A366724.Tamarack.physical
#print axioms A366724.Tamarack.all_ratios
#print axioms A366724.Tamarack.integer_case
#print axioms A366724.Tamarack.exact_three
end
