import KeelWindow

/- KeelCenter -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a b g z t w : ℤ}

def proj (a b r z g : ℚ) := (smallX a b (-29*r^2) z g-60*r^6)/36

theorem coordinate {a b r z g : ℚ} (h : d a r z g ≠ 0) (v : site a b r z g ≠ 0) :
    proj a b r z g * (144*d a r z g^2*site a b r z g^2)=
      9*top a b r z g^2-24*low a b r z g*site a b r z g^2 := by
  let j := e a b z g/d a r z g
  have k : term a b z g j=site a b r z g/d a r z g^2 := by
    have rule (u v z a b : ℚ) (p : u ≠ 0) :
        3*z*(-v/u)^2+2*a*(-v/u)+b=(3*z*v^2-2*a*u*v+b*u^2)/u^2 := by
      field_simp
      ring
    change 3*z*(-dy a b z g/d a r z g)^2+2*a*g*(-dy a b z g/d a r z g)+(a*z+3*b*g)=
      (3*z*dy a b z g^2-2*a*g*d a r z g*dy a b z g+(a*z+3*b*g)*d a r z g^2)/d a r z g^2
    rw [mul_assoc (2:ℚ) a g]
    exact rule _ _ _ _ _ h
  have w : ((bin a b r z g).shift j).e=(site a b r z g/d a r z g^2)^2 := by
    unfold bin
    rw [value_at,k,show dx a (-29*r^2) z g*j+dy a b z g=0 by
      change d a r z g*(e a b z g/d a r z g)+_=0
      rw [mul_div_cancel₀ _ h,e,neg_add_cancel],mul_zero,zero_mul,sub_zero]
  unfold proj
  change (3*((bin a b r z g).shift j).N/(4*(term a b z g j)^2)-60*r^6)/36*_=_
  unfold Bin.N
  rw [w,k,match_first _ _ _ h,match_second _ _ _ h]
  unfold top low
  field_simp
  ring

theorem rational (h : Profile a b r z g) :
    Sixteen (proj a b r z g) := by
  obtain ⟨u,v,p,q⟩ := h
  have f : d (a:ℚ) r z g ≠ 0 := by
    have s := exact_nonzero u (by decide)
    unfold d dx at s ⊢
    exact_mod_cast s
  have l : site (a:ℚ) b r z g ≠ 0 := by
    have s := exact_nonzero v (by decide)
    simp only [site,hess,dx,dy] at s ⊢
    exact_mod_cast s
  have w : proj a b r z g*(144*((d a r z g:ℤ):ℚ)^2*((site a b r z g:ℤ):ℚ)^2)=
      9*((top a b r z g:ℤ):ℚ)^2-24*((low a b r z g:ℤ):ℚ)*((site a b r z g:ℤ):ℚ)^2 := by
    have t := coordinate f l
    simp only [top,low,one,two,bin,cover,d,e,site,hess,dx,dy] at t ⊢
    simp only [Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_neg,Int.cast_pow,Int.cast_ofNat]
    exact t
  obtain ⟨i,m,A⟩ := u
  obtain ⟨j,n,B⟩ := v
  obtain ⟨s,C⟩ := p
  obtain ⟨y,t,D⟩ := q
  refine ⟨36*s^2-3*y*j^2,9*i^2*j^2,?_,?_,?_⟩
  · have z : Odd (3*y*j^2) := ((show Odd (3:ℤ) by decide).mul t).mul n.pow
    rw [Int.odd_iff] at z ⊢
    omega
  · exact ((show Odd (9:ℤ) by decide).mul m.pow).mul n.pow
  rw [A,B,C,D] at w
  push_cast at w ⊢
  apply mul_left_cancel₀ (by norm_num : (1024:ℚ) ≠ 0)
  linear_combination w

end
end A366724.Keel
#print axioms A366724.Keel.coordinate
#print axioms A366724.Keel.rational
end

/- KeelFamily -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a b g z t w : ℤ}

def coef1 (s q : ℤ) := -16*q^2*(-696*s^2+348*s*q+17*q^2)*(-58*s^2+29*s*q+q^2)
def coef2 (s q : ℤ) :=
  -q^3*(-3121792*s^6+33411392*s^5*q-20084852*s^4*q^2+178292*s^3*q^3+
    1095618*s^2*q^4+39790*s*q^5+555*q^6)

def cubic {R : Type} [CommRing R] (u v w x : R) := x^3+u*x^2+v*x+w

theorem parity1 (s q : ℤ) : 64 ∣ coef1 (1+8*s) (1+8*q) := by
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 64).mp
  unfold coef1
  push_cast
  grind

theorem parity2 (s q : ℤ) : coef2 (1+8*s) (1+8*q)%8=5 := by
  have g : ((coef2 (1+8*s) (1+8*q):ℤ):ZMod 8)=5 := by
    unfold coef2
    push_cast
    grind
  have f := (ZMod.intCast_eq_intCast_iff (coef2 (1+8*s) (1+8*q)) 5 8).mp (by simpa)
  exact f

theorem coefs (o : Odd r) (p : Odd k) :
    (5*r^6)%8=5 ∧ 64 ∣ coef1 (k^2) (r^2) ∧ coef2 (k^2) (r^2)%8=5 := by
  obtain ⟨i,a⟩ := odds o
  obtain ⟨j,b⟩ := odds p
  rw [show r^6=(r^2)^3 by ring,a,b]
  exact ⟨by ring_nf;omega,parity1 j i,parity2 j i⟩

set_option maxHeartbeats 1000000 in
theorem scale {x y : ℚ} (r k : ℤ)
    (v : affine (I:=invI (R:=ℚ) (A₀ r k) (C₀ r)) (J:=invJ (R:=ℚ) (A₀ r k) (B₀ r k) (C₀ r) (D₀ r)) x y) :
    (y/216)^2=cubic (R:=ℚ) (5*(r:ℚ)^6) (coef1 (k^2) (r^2)) (64*(coef2 (k^2) (r^2):ℚ))
      ((x-60*r^6)/36) := by
  unfold affine invI invJ A₀ B₀ C₀ D₀ M₀ at v
  unfold cubic coef1 coef2
  push_cast at v ⊢
  linear_combination v/46656

end
end A366724.Keel
#print axioms A366724.Keel.parity1
#print axioms A366724.Keel.parity2
#print axioms A366724.Keel.coefs
#print axioms A366724.Keel.scale
end

/- KeelReach -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a b g z t w : ℤ}

theorem place (p : Profile a b r z g)
    (w : poly a b (C₀ r) (D₀ r) z g=0) :
    ∃ y, affine (I:=invI (R:=ℚ) a (C₀ r)) (J:=invJ (R:=ℚ) a b (C₀ r) (D₀ r))
      (smallX a b (C₀ r) z g) y := by
  apply mapped
  · unfold poly at w ⊢
    exact_mod_cast w
  · have t := exact_nonzero p.1 (by decide)
    unfold d dx at t
    unfold dx C₀
    exact_mod_cast t
  have t := exact_nonzero p.2.1 (by decide)
  simp only [site,hess,dx,dy,C₀] at t ⊢
  exact_mod_cast t

def family (r k : ℤ) :=
   cubic (R:=ℚ) (5*(r:ℚ)^6) (coef1 (k^2) (r^2)) (64*(coef2 (k^2) (r^2):ℚ))

theorem image (b : Odd r) (q : Odd k) (p : g ≠ 0) (h : AP a (2*k-r) (2*r) g) :
    ∃ x y : ℚ, y^2=family r k x ∧ Sixteen x := by
  have v := point h p
  have w := covers b q (opposite b _ _ _) v
  obtain ⟨t,j⟩ := place w v
  refine ⟨_,_,scale r k j,?_⟩
  unfold C₀
  push_cast
  exact rational w

end
end A366724.Keel
#print axioms A366724.Keel.place
#print axioms A366724.Keel.image
end
