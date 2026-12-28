import KeelModel

/- KelpBase -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

def F (a b c n m : ℤ) := n^3+a*n^2*m+64*b*n*m^2+64*c*m^3
def N (a b c n m : ℤ) :=
  n^4-128*b*n^2*m^2-512*c*n*m^3+(4096*b^2-256*a*c)*m^4

def atX (a b c : ℤ) (x : ℚ) := cubic (a:ℚ) (64*b) (64*c) x
def Has (a b c : ℤ) (x : ℚ) := ∃ y : ℚ, y^2=atX a b c x
def xn (a b c : ℤ) (x : ℚ) :=
  x^4-128*b*x^2-512*c*x+(4096*(b:ℚ)^2-256*a*c)

theorem clear (p : m ≠ 0) :
    xn a b c (n/m)*m^4=N a b c n m ∧ atX a b c (n/m)*m^3=F a b c n m := by
  have h : (m:ℚ) ≠ 0 := by exact_mod_cast p
  unfold xn atX cubic N F
  push_cast
  constructor <;> field_simp

theorem reflect (p : Has a b c x) (w : atX a b c x ≠ 0)
    (t : xn a b c x=4*atX a b c x*z) : Has a b c z := by
  obtain ⟨y,u⟩ := p
  have yp : y ≠ 0 := by intro h;rw [← u,h] at w;norm_num at w
  let r := (3*x^2+2*a*x+64*b)/(2*y)
  have l : r^2=a+2*x+z := by
    unfold r
    field_simp
    rw [u]
    simp only [xn,atX,cubic] at t ⊢
    linear_combination t
  refine ⟨r*(x-z)-y,?_⟩
  have d : 2*y*r=3*x^2+2*a*x+64*b := by unfold r;field_simp
  unfold atX cubic at u ⊢
  linear_combination u + (x-z)^2*l - (x-z)*d

theorem move (h : Has a b c (n/m)) (p : m ≠ 0) (k : F a b c n m ≠ 0) :
    Has a b c ((N a b c n m:ℚ)/(4*m*F a b c n m)) := by
  obtain ⟨l,u⟩ := clear (a:=a) (b:=b) (c:=c) (n:=n) p
  have f : (F a b c n m:ℚ) ≠ 0 := by exact_mod_cast k
  have t : (m:ℚ) ≠ 0 := by exact_mod_cast p
  apply reflect h (left_ne_zero_of_mul (u.symm ▸ f))
  field_simp
  rw [← l,← u]
  ring

end
end A366724.Kelp
#print axioms A366724.Kelp.clear
#print axioms A366724.Kelp.reflect
#print axioms A366724.Kelp.move
end

/- KelpOdd -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

theorem odd_nz (o : Odd n) : n ≠ 0 := by rw [Int.odd_iff] at o;omega

theorem order {n : ℤ} (h : (64:ℤ) ∣ n^4) : 4 ∣ n := by
  have g := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 64).mpr h
  push_cast at g
  have a : ∀ x : ZMod 64, x^4=0 → 16*x=0 := by decide +kernel
  have z : 64 ∣ 16*n := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 64).mp (by
    push_cast;exact a _ g)
  omega

theorem divide (e : N a b c n m*v=64*u*m*F a b c n m)
    (w : Odd v) : 4 ∣ n := by
  have z : 64 ∣ n^4*v := by
    refine ⟨u*m*F a b c n m+2*b*n^2*m^2*v+8*c*n*m^3*v-(64*b^2-4*a*c)*m^4*v,?_⟩
    unfold N at e
    linear_combination e
  have k : Nat.Coprime 2 v.natAbs := Nat.prime_two.coprime_iff_not_dvd.mpr (by
    intro f
    have h : (2:ℤ) ∣ v := Int.natAbs_dvd_natAbs.mp (by simpa)
    rw [Int.odd_iff] at w
    omega)
  have p := Int.natAbs_dvd_natAbs.mpr z
  rw [Int.natAbs_mul] at p
  exact order (Int.natAbs_dvd_natAbs.mp ((k.pow_left 6).dvd_of_dvd_mul_right p))

theorem obstruction (ha : a%8=5) (hc : c%8=5)
    (e : N a b c (4*n) m*v=64*u*m*F a b c (4*n) m)
    (w : Odd v) (f : Odd u) (g : Odd m) : False := by
  have y : (n^4-8*b*n^2*m^2-8*c*n*m^3+(16*b^2-a*c)*m^4)*v=
      4*u*m*(4*n^3+a*n^2*m+16*b*n*m^2+4*c*m^3) := by
    apply mul_left_cancel₀ (by decide : (256:ℤ) ≠ 0)
    unfold N F at e
    linear_combination e
  have r := congrArg (Int.cast : ℤ → ZMod 8) y
  obtain ⟨q,rfl⟩ := w
  obtain ⟨s,rfl⟩ := f
  obtain ⟨t,rfl⟩ := g
  have hu : (a:ZMod 8)=5 := (ZMod.intCast_eq_intCast_iff a 5 8).mpr ha
  have hv : (c:ZMod 8)=5 := (ZMod.intCast_eq_intCast_iff c 5 8).mpr hc
  push_cast at r
  rw [hu,hv] at r
  clear e y ha hc hu hv
  rcases Int.even_or_odd n with ⟨l,rfl⟩|⟨l,rfl⟩
  · push_cast at r
    have v := congrArg (fun a : ZMod 8 ↦ 4*a) r
    have bad : (4:ZMod 8) ≠ 0 := by decide
    apply bad
    linear_combination (norm:=grind) v
  push_cast at r
  have bad : (4:ZMod 8) ≠ 0 := by decide
  apply bad
  linear_combination (norm:=grind) -r

end
end A366724.Kelp
#print axioms A366724.Kelp.odd_nz
#print axioms A366724.Kelp.order
#print axioms A366724.Kelp.divide
#print axioms A366724.Kelp.obstruction
end

/- KelpUndivided -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

theorem undivided (ha : a%8=5) (hc : c%8=5) (z₁ : Sixteen z) (x : ℚ) :
    xn a b c x ≠ 4*atX a b c x*z := by
  intro f
  obtain ⟨u,v,h,j,w⟩ := z₁
  have mp : (x.den:ℤ) ≠ 0 := Int.ofNat_ne_zero.mpr x.den_nz
  obtain ⟨l,r⟩ := clear (n:=x.num) (a:=a) (b:=b) (c:=c) mp
  push_cast at l r
  rw [Rat.num_div_den] at l r
  have g : N a b c x.num x.den*v=64*u*x.den*F a b c x.num x.den := by
    apply Int.cast_injective (α:=ℚ)
    rw [Int.cast_mul,Int.cast_mul,← l,← r,f]
    push_cast
    linear_combination 4*(x.den:ℚ)^4*atX a b c x*w
  obtain ⟨k,t⟩ := divide g j
  have p : Odd (x.den:ℤ) := by
    by_contra s
    rw [Int.odd_iff] at s
    have l : 2 ∣ x.num.natAbs := by omega
    have z : 2 ∣ x.den := by omega
    exact (by decide : (2:ℕ)≠1) ((x.reduced.of_dvd_left l).eq_one_of_dvd z)
  rw [t] at g
  exact obstruction ha hc g j h p

end
end A366724.Kelp
#print axioms A366724.Kelp.undivided
end

/- KelpDescent -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

def Growth (a b c : ℤ) := ∀ L : ℕ, ∃ x, Has a b c x ∧ 2^L ∣ x.den

theorem denom (o : Odd n) (p : m ≠ 0) {t : ℕ} (l : (2:ℤ)^t ∣ m) :
    2^t ∣ ((n:ℚ)/m).den := by
  let q := (n:ℚ)/m
  have u : ((q.den:ℤ)*n)=q.num*m := by
    apply Int.cast_injective (α:=ℚ)
    push_cast
    have g := q.den_mul_eq_num
    rw [← g]
    change (q.den:ℚ)*n=(q.den:ℚ)*(n/m)*m
    rw [mul_assoc,div_mul_cancel₀ _ (by exact_mod_cast p)]
  have k : Nat.Coprime 2 n.natAbs := Nat.prime_two.coprime_iff_not_dvd.mpr (by
    intro f
    have h : (2:ℤ) ∣ n := Int.natAbs_dvd_natAbs.mp (by simpa)
    rw [Int.odd_iff] at o
    omega)
  have s : (2:ℤ)^t ∣ (q.den:ℤ)*n := by rw [u];exact dvd_mul_of_dvd_right l _
  apply (k.pow_left t).dvd_of_dvd_mul_right
  simpa only [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast,
    show Int.natAbs 2=2 by decide] using Int.natAbs_dvd_natAbs.mpr s

theorem forward (o : Odd n) (v : (2:ℤ) ∣ m) :
    Odd (N a b c n m) ∧ Odd (F a b c n m) := by
  obtain ⟨x,rfl⟩ := o
  obtain ⟨k,rfl⟩ := v
  unfold N F
  rw [Int.odd_iff,Int.odd_iff]
  ring_nf
  omega

theorem ascent (p : Has a b c (n/m)) (o : Odd n) (v : (2:ℤ) ∣ m) (s : m ≠ 0) :
    Growth a b c := by
  intro L
  suffices ∃ u w : ℤ, Has a b c (u/w) ∧ Odd u ∧ 2 ∣ w ∧ w ≠ 0 ∧ 2^L ∣ w by
    obtain ⟨t,k,h,j,_,y,z⟩ := this
    exact ⟨_,h,denom j y z⟩
  induction L with
  | zero => exact ⟨n,m,p,o,v,s,by simp⟩
  | succ l ih =>
    obtain ⟨u,w,z,o,d,k,r⟩ := ih
    obtain ⟨j,t⟩ := forward (a:=a) (b:=b) (c:=c) o d
    refine ⟨N a b c u w,4*w*F a b c u w,?_,j,?_,?_,?_⟩
    · push_cast
      exact move z k (odd_nz t)
    · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right d _) _
    · exact mul_ne_zero (mul_ne_zero (by decide) k) (odd_nz t)
    rw [pow_succ']
    exact dvd_mul_of_dvd_left (mul_dvd_mul (by decide) r) _

end
end A366724.Kelp
#print axioms A366724.Kelp.denom
#print axioms A366724.Kelp.forward
#print axioms A366724.Kelp.ascent
end

/- KelpMoves -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

def S (a b c u v : ℤ) :=
  (64*u^3+4*a*u^2*v+16*b*u*v^2+c*v^3)
def R (a b c u v : ℤ) :=
  256*u^4-128*b*u^2*v^2-32*c*u*v^3+(16*b^2-a*c)*v^4

theorem units (ha : a%8=5) (hc : c%8=5) (p : Odd u) (q : Odd v) :
    R a b c u v%8=7 ∧ (v*S a b c u v)%8=1 := by
  obtain ⟨i,k⟩ := Keel.odds p
  obtain ⟨j,l⟩ := Keel.odds q
  have m : u^4=(u^2)^2 := by ring
  have n : v^4=(v^2)^2 := by ring
  have e : v*S a b c u v=64*(v*u^3)+4*a*u^2*v^2+16*(b*u*v^3)+c*v^4 :=
    by unfold S;ring
  rw [R,e,m,n,k,l]
  have a₀ : a=8*(a/8)+5 := by omega
  have c₀ : c=8*(c/8)+5 := by omega
  constructor <;> rw [a₀,c₀] <;> ring_nf <;> omega

theorem second (ha : a%8=5) (hc : c%8=5) (h : Has a b c x) (q : Sixteen x) :
    ∃ n m : ℤ, n%8=7 ∧ m%8=1 ∧ Has a b c (n/m) := by
  obtain ⟨u,v,l,g,e⟩ := q
  obtain ⟨r,t⟩ := units (b:=b) ha hc l g
  refine ⟨R a b c u v,v*S a b c u v,r,t,?_⟩
  have p := odd_nz g
  have s : S a b c u v ≠ 0 := by intro f;rw [f,mul_zero] at t;contradiction
  rw [(eq_div_iff (by exact_mod_cast p : (v:ℚ) ≠ 0)).mpr e,
    show (16:ℚ)*u=((16*u:ℤ):ℚ) by push_cast;rfl] at h
  have z : F a b c (16*u) v=64*S a b c u v := by unfold F S;ring
  have k := move h p (by rw [z];exact mul_ne_zero (by decide) s)
  have y : N a b c (16*u) v=256*R a b c u v := by unfold N R;ring
  rw [z,y] at k
  push_cast at k ⊢
  convert k using 1
  field_simp
  ring

end
end A366724.Kelp
#print axioms A366724.Kelp.units
#print axioms A366724.Kelp.second
end

/- KelpGrow -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

theorem grow (ha : a%8=5) (hc : c%8=5) (h : Has a b c x) (q : Sixteen x) :
    Growth a b c := by
  obtain ⟨n,m,p,t,w⟩ := second ha hc h q
  have y : N a b c n m%2=1 ∧ F a b c n m%8=4 := by
    have r : n=8*(n/8)+7 := by omega
    have s : m=8*(m/8)+1 := by omega
    have a₀ : a=8*(a/8)+5 := by omega
    unfold N F
    rw [r,s,a₀]
    ring_nf
    omega
  have f : F a b c n m ≠ 0 := by omega
  have l : m ≠ 0 := by omega
  apply ascent (n:=N a b c n m) (m:=4*m*F a b c n m)
  · push_cast
    exact move w l f
  · exact Int.odd_iff.mpr y.1
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide) _) _
  exact mul_ne_zero (mul_ne_zero (by decide) l) f

theorem infinite (h : Growth a b c) : Set.Infinite {x : ℚ | Has a b c x} := by
  intro l
  obtain ⟨m,t⟩ := (l.image Rat.den).bddAbove
  obtain ⟨x,p,w⟩ := h m
  exact (Nat.lt_two_pow_self (n:=m)).not_ge
    ((Nat.le_of_dvd x.den_pos w).trans (t ⟨x,p,rfl⟩))

end
end A366724.Kelp
#print axioms A366724.Kelp.grow
#print axioms A366724.Kelp.infinite
end

/- KelpResult -/
section
namespace A366724.Kelp
open Finset 
noncomputable section

open Keel Helix
variable {a b c n m u v i j : ℤ} {x y z : ℚ}

variable {r k g : ℤ}

def Cases (r k : ℤ) : Prop :=
  (∃ b : ℤ, coef1 (k^2) (r^2)=64*b ∧ ∃ x y : ℚ, y^2=family r k x ∧ Sixteen x ∧
    ∀ t : ℚ, xn (5*r^6) b (coef2 (k^2) (r^2)) t ≠ 4*family r k t*x) ∧
  (∀ L : ℕ, ∃ x y : ℚ, y^2=family r k x ∧ 2^L ∣ x.den) ∧
  Set.Infinite {x : ℚ | ∃ y : ℚ, y^2=family r k x}

theorem found (l : Odd r) (o : Odd k) (p : g ≠ 0) (h : Fork.AP a (2*k-r) (2*r) g) :
    Cases r k := by
  obtain ⟨u,⟨b,f⟩,v⟩ := coefs l o
  obtain ⟨x,y,t,s⟩ := Keel.image l o p h
  have e : family r k=atX (5*r^6) b (coef2 (k^2) (r^2)) := by
    funext w
    unfold family atX
    rw [f]
    push_cast
    rfl
  rw [e] at t
  have m := grow u v (b:=b) ⟨y,t⟩ s
  unfold Cases
  rw [e]
  refine ⟨⟨b,f,x,y,t,s,undivided u v s⟩,?_,infinite m⟩
  intro L
  obtain ⟨z,⟨w,q⟩,b⟩ := m L
  exact ⟨z,w,q,b⟩

theorem window (l : Odd u) (w : (u+v)%8=(3*u)%8) (p : g ≠ 0)
    (h : Fork.AP a u v g) : Cases (v/2) ((2*u+v)/4) := by
  obtain ⟨r,k,s,e,y,f⟩ := normal l w
  rw [y,f] at h
  rw [show v/2=r by omega,show (2*u+v)/4=k by omega]
  exact found s e p h

end
end A366724.Kelp
#print axioms A366724.Kelp.found
#print axioms A366724.Kelp.window
end
