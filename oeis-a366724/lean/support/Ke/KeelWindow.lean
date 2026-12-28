import ReedFinal

/- KeelBase -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a g z t w : ℤ}

def M₀ (r k : ℤ) := 4*k^2-r^2
def A₀ (r k : ℤ) := 4*r^4-3*(M₀ r k)^2
def B₀ (r k : ℤ) := -8*(M₀ r k)^2*k^2
def C₀ (r : ℤ) := -29*r^2
def D₀ (r : ℤ) := 192*r^3
def center (r k a g : ℤ) := r*(2*a+1)+g*(2*r^2-(2*k-r)^2)

theorem linked (r k a g : ℤ) : plane (2*k-r) (2*r) (Z a (2*k-r) (2*r) g) g =
    8*poly (A₀ r k) (B₀ r k) (C₀ r) (D₀ r) (center r k a g) g := by
  unfold plane Z head M poly A₀ B₀ C₀ D₀ M₀ center
  ring

theorem point (h : AP a (2*k-r) (2*r) g) (p : g ≠ 0) :
    poly (A₀ r k) (B₀ r k) (C₀ r) (D₀ r) (center r k a g) g=0 := by
  have e := translate a (2*k-r) (2*r) g
  unfold AP at h
  rw [h,sub_self,mul_zero,linked] at e
  exact (mul_eq_zero.mp ((mul_eq_zero.mp e.symm).resolve_left (neg_ne_zero.mpr p))).resolve_left
    (by decide)

theorem normal {u v : ℤ} (p : Odd u) (w : (u+v)%8=(3*u)%8) :
    ∃ r k : ℤ, Odd r ∧ Odd k ∧ u=2*k-r ∧ v=2*r := by
  obtain ⟨a,p⟩ := p
  refine ⟨v/2,(2*u+v)/4,Int.odd_iff.mpr (by omega),Int.odd_iff.mpr (by omega),by omega,by omega⟩

end
end A366724.Keel
#print axioms A366724.Keel.linked
#print axioms A366724.Keel.point
#print axioms A366724.Keel.normal
end

/- KeelOdd -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a g z t w : ℤ}

theorem odds (b : Odd r) : ∃ i : ℤ, r^2=1+8*i := by
  obtain ⟨l,rfl⟩ := b
  rcases Int.even_or_odd l with ⟨t,rfl⟩|⟨t,rfl⟩
  · exact ⟨2*t^2+t,by ring⟩
  exact ⟨2*t^2+3*t+1,by ring⟩

theorem coefficients (b : Odd r) (q : Odd k) :
    ∃ m n : ℤ, A₀ r k=r^4+8+32*m ∧ B₀ r k=8*(2*n+1) := by
  obtain ⟨i,h⟩ := odds b
  obtain ⟨j,g⟩ := odds q
  have p : A₀ r k=r^4+24*r^2*k^2-48*(k^2)^2 := by unfold A₀ M₀;ring
  refine ⟨-1+6*i-18*j+48*i*j-96*j^2, -5-132*j+24*i-1280*j^2+448*i*j-32*i^2-4096*j^3+2048*i*j^2-256*i^2*j,?_,?_⟩
  · rw [p,h,g]
    ring
  · unfold B₀ M₀
    rw [g,h]
    ring

theorem opposite (b : Odd r) (a g k : ℤ) : Odd (center r k a g+g) := by
  obtain ⟨s,rfl⟩ := b
  rw [Int.odd_iff]
  unfold center
  ring_nf
  omega

end
end A366724.Keel
#print axioms A366724.Keel.odds
#print axioms A366724.Keel.coefficients
#print axioms A366724.Keel.opposite
end

/- KeelTable -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a g z t w : ℤ}

theorem first : ∀ x y : ZMod 16,
    (x+y)*8=8 →
    (poly 9 8 (-29) 0 x y=0 ∨ poly 9 8 (-29*9) 0 x y=0) → 4*y=8 := by
  decide +kernel

set_option maxHeartbeats 400000 in
theorem second : ∀ u x : ZMod 32, 16*u=16 →
    x*(x^2-25*u^2)=0 → 16*x=16 → (2*x=10*u ∨ 2*x= -10*u) := by
  decide +kernel

theorem force_g (b : Odd r) (q : Odd k) (v : Odd (z+g))
    (p : poly (A₀ r k) (B₀ r k) (C₀ r) (D₀ r) z g=0) :
    ∃ i : ℤ, g=4*i+2 := by
  have f : (4:ZMod 16)*g=8 := by
    apply first z g
    · obtain ⟨t,u⟩ := v
      have e := congrArg (Int.cast : ℤ → ZMod 16) u
      push_cast at e
      rw [e]
      grind
    obtain ⟨m,n,h,t⟩ := coefficients b q
    obtain ⟨i,a⟩ := odds b
    have e := congrArg (Int.cast : ℤ → ZMod 16) p
    unfold poly at e ⊢
    unfold C₀ D₀ at e
    rw [h,t,show r^4=(r^2)^2 by ring,a] at e
    push_cast at e
    rcases Int.even_or_odd i with ⟨j,rfl⟩|⟨j,rfl⟩
    · left
      push_cast at e
      grind
    right
    push_cast at e
    grind
  have l := ((ZMod.intCast_eq_intCast_iff (4*g) 8 16).mp (by push_cast;exact f)).dvd
  exact ⟨g/4,by omega⟩

end
end A366724.Keel
#print axioms A366724.Keel.first
#print axioms A366724.Keel.second
#print axioms A366724.Keel.force_g
end

/- KeelTableZ -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a g z t w : ℤ}

theorem force_z (b : Odd r) (q : Odd k) (v : Odd (z+g))
    (p : poly (A₀ r k) (B₀ r k) (C₀ r) (D₀ r) z g=0) :
    (∃ i : ℤ, z=5*r+16*i) ∨ ∃ i : ℤ, z=5*(-r)+16*i := by
  obtain ⟨l,rfl⟩ := force_g b q v p
  have o : Odd z := Int.odd_iff.mpr (by rw [Int.odd_iff] at v;omega)
  have f : ∀ s : ℤ, Odd s → (16:ZMod 32)*s=16 := by
    rintro s ⟨j,rfl⟩
    push_cast
    grind
  have e : (z:ZMod 32)*(z^2-25*(r:ZMod 32)^2)=0 := by
    obtain ⟨m,n,h,t⟩ := coefficients b q
    obtain ⟨i,a⟩ := odds b
    obtain ⟨j,c⟩ := odds (show Odd (2*l+1) from ⟨l,rfl⟩)
    have d := congrArg (Int.cast : ℤ → ZMod 32) p
    unfold poly C₀ D₀ at d
    rw [h,t,show r^4=(r^2)^2 by ring,a,show 4*l+2=2*(2*l+1) by ring,mul_pow,mul_pow,c] at d
    have a' := congrArg (Int.cast : ℤ → ZMod 32) a
    push_cast at d a'
    grind
  rcases second r z (f r b) e (f z o) with h|h
  · have y := ((ZMod.intCast_eq_intCast_iff (2*z) (10*r) 32).mp (by push_cast;exact h)).dvd
    exact Or.inl ⟨(z-5*r)/16,by omega⟩
  have y := ((ZMod.intCast_eq_intCast_iff (2*z) (-10*r) 32).mp (by push_cast;exact h)).dvd
  exact Or.inr ⟨(z+5*r)/16,by omega⟩

end
end A366724.Keel
#print axioms A366724.Keel.force_z
end

/- KeelPolys -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {R : Type} [CommRing R] (a b r z g : R)

def d := dx a (-29*r^2) z g
def e := -dy a b z g
def site := hess a b (-29*r^2) z g
def bin := cover a b (-29*r^2) z g
def top := one (bin a b r z g) (d a r z g) (e a b z g)
def low := two (bin a b r z g) (d a r z g) (e a b z g)+10*r^6*d a r z g^2

def modA (i m : R) := (2*i+1)^4+8+32*m
def modB (n : R) := 8*(2*n+1)
def modX (i j : R) := 5*(2*i+1)+16*j

theorem dxMod (i j l m : ZMod 4) : d (modA i m) (2*i+1) (modX i j) (4*l+2)=2 := by
  simp only [d,dx,modA,modX]
  grind

theorem siteMod (i j l m n : ZMod 8) :
    site (modA i m) (modB n) (2*i+1) (modX i j) (4*l+2)=4 := by
  simp only [site,hess,dx,dy,modA,modB,modX]
  grind

set_option maxHeartbeats 750000 in
theorem topMod (i j l m n : ZMod 256) :
    top (modA i m) (modB n) (2*i+1) (modX i j) (4*l+2)=0 := by
  simp only [top,one,bin,cover,d,e,dx,dy,modA,modB,modX]
  grind

set_option maxHeartbeats 750000 in
theorem lowMod (i j l m n : ZMod 256) :
    low (modA i m) (modB n) (2*i+1) (modX i j) (4*l+2)=128*(i^2+i+l^2+l+1) := by
  simp only [low,two,bin,cover,d,e,dx,dy,modA,modB,modX]
  grind

end
end A366724.Keel
#print axioms A366724.Keel.dxMod
#print axioms A366724.Keel.siteMod
#print axioms A366724.Keel.topMod
#print axioms A366724.Keel.lowMod
end

/- KeelCover -/
section
namespace A366724.Keel
open Finset 
noncomputable section

open Fork Plumb Helix Reed
variable {r k a b g z t w : ℤ}

def Profile (a b r z g : ℤ) : Prop :=
  Exact 2 (d a r z g) ∧ Exact 4 (site a b r z g) ∧
    256 ∣ top a b r z g ∧ Exact 128 (low a b r z g)

theorem parity (i l : ℤ) : (128:ZMod 256)*((i:ZMod 256)^2+i+l^2+l+1)=128 := by
  rcases Int.even_or_odd i with ⟨k,rfl⟩|⟨k,rfl⟩ <;>
    rcases Int.even_or_odd l with ⟨u,rfl⟩|⟨u,rfl⟩ <;> push_cast <;> grind

set_option maxHeartbeats 850000 in
theorem good (o : Odd r) (q : Odd k) (j l : ℤ) :
    Profile (A₀ r k) (B₀ r k) r (5*r+16*j) (4*l+2) := by
  obtain ⟨m,n,p,v⟩ := coefficients o q
  obtain ⟨i,rfl⟩ := o
  rw [p,v]
  refine ⟨?_,?_,?_,?_⟩
  · apply exact_mod (b:=2)
    unfold d dx
    push_cast
    exact dxMod i j l m
  · apply exact_mod (b:=4)
    simp only [site,hess,dx,dy]
    push_cast
    exact siteMod i j l m n
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 256).mp
    simp only [top,one,bin,cover,d,e,dx,dy]
    push_cast
    exact topMod i j l m n
  apply exact_mod (b:=128)
  simp only [low,two,bin,cover,d,e,dx,dy]
  push_cast
  exact (lowMod i j l m n).trans (parity i l)

theorem covers (o : Odd r) (q : Odd k) (s : Odd (z+g))
    (p : poly (A₀ r k) (B₀ r k) (C₀ r) (D₀ r) z g=0) :
    Profile (A₀ r k) (B₀ r k) r z g := by
  have w := force_z o q s p
  obtain ⟨l,rfl⟩ := force_g o q s p
  rcases w with ⟨j,rfl⟩|⟨j,rfl⟩
  · exact good o q j l
  have v := good o.neg q j l
  simpa only [Profile,A₀,B₀,M₀,even_two.neg_pow,show (-r)^4=r^4 by ring,
    low,site,bin,d,show (-r)^6=r^6 by ring,top] using v

end
end A366724.Keel
#print axioms A366724.Keel.parity
#print axioms A366724.Keel.good
#print axioms A366724.Keel.covers
end
