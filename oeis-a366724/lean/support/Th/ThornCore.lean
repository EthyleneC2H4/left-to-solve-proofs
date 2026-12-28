import TimberFinal

/- ThornForm -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}

section
variable {R : Type} [CommRing R] (a b x : R)

def cubic := x^3+a*x+b
def grad := 3*x^2+a
def psi := 3*x^4+6*a*x^2+12*b*x-a^2
def phi := x*psi a b x^2-8*cubic a b x*(grad a x*psi a b x-8*cubic a b x^2)

def pair (P S d : R) :=
    9*P^4+36*P^2*a^2*d^2+18*P^2*a*(S^2-2*P*d)+72*P*S*a*b*d^2+
    144*P*b^2*d^3+36*P*b*(S^3-3*P*S*d)-12*S*a^2*b*d^3+a^4*d^4-
    6*a^3*d^2*(S^2-2*P*d)-3*a^2*(S^4-4*P*S^2*d+2*P^2*d^2)

def prod (z : R) := (x*z-a)^2-4*b*(x+z)
def tot (z : R) := 2*((x+z)*(x*z+a)+2*b)

theorem discriminant (z : R) :
    tot a b x z^2-4*prod a b x z*(x-z)^2=16*cubic a b x*cubic a b z := by
  unfold tot prod cubic;ring

set_option maxHeartbeats 2400000 in
theorem separate (z d : R) :
    pair a b (d*(x*z)) (d*(x+z)) d=d^4*psi a b x*psi a b z := by
  unfold pair psi;ring

set_option maxHeartbeats 5600000 in
theorem identity (z : R) :
    (x-z)*pair a b (prod a b x z) (tot a b x z) ((x-z)^2)=
      phi a b x*psi a b z^2-phi a b z*psi a b x^2 := by
  unfold pair prod tot phi psi grad cubic
  ring
end

def safe (a b : ℤ) := ∀ x : ℚ, psi (a:ℚ) b x ≠ 0
def go (a b : ℤ) (x : ℚ) := phi (a:ℚ) b x/psi (a:ℚ) b x^2

end
end A366724.Thorn
#print axioms A366724.Thorn.discriminant
#print axioms A366724.Thorn.separate
#print axioms A366724.Thorn.identity
end

/- ThornOne -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}

theorem no_pair (h : safe a b) (p : Point a b x) (q : Point a b z) (v : x≠z) :
    pair (a:ℚ) b (prod (a:ℚ) b x z) (tot (a:ℚ) b x z) ((x-z)^2) ≠ 0 := by
  obtain ⟨y,t⟩ := p
  obtain ⟨w,s⟩ := q
  let d := (x-z)^2
  let S : ℚ := tot (a:ℚ) b x z
  let P : ℚ := prod (a:ℚ) b x z
  let u := (S+4*y*w)/(2*d)
  let v' := (S-4*y*w)/(2*d)
  have e : S^2-4*P*d=16*y^2*w^2 := by
    rw [t,s]
    exact discriminant (a:ℚ) b x z
  have r : d ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr v)
  have A : d*(u+v')=S := by unfold u v';field_simp;ring
  have B : d*(u*v')=P := by
    unfold u v'
    field_simp
    linear_combination e
  have m := separate (a:ℚ) b u v' d
  rw [A,B] at m
  exact m.symm ▸ mul_ne_zero (mul_ne_zero (pow_ne_zero 4 r) (h _)) (h _)

theorem injective (h : safe a b) (p : Point a b x) (q : Point a b z)
    (u : go a b x=go a b z) : x=z := by
  by_contra v
  have t := (div_eq_div_iff (pow_ne_zero 2 (h x)) (pow_ne_zero 2 (h z))).mp u
  exact mul_ne_zero (sub_ne_zero.mpr v) (no_pair h p q v)
    ((identity (a:ℚ) b x z).trans (sub_eq_zero.mpr t))

theorem reflected {m : ℚ} (p : y^2=cubic (a:ℚ) b x)
    (q : w^2=cubic (a:ℚ) b z) (d : z ≠ x)
    (t : m*(z-x)=w-y) : Point a b (m^2-x-z) := by
  let L := m^2-x-z
  refine ⟨m*(x-L)-y,?_⟩
  have r : 2*y*m+(z-x)*m^2=z^2+x*z+x^2+a := by
    apply mul_left_cancel₀ (sub_ne_zero.mpr d)
    unfold cubic at p q
    linear_combination q-p+(m*(z-x)+w+y)*t
  change (m*(x-L)-y)^2=L^3+a*L+b
  unfold cubic at p
  unfold L
  linear_combination p-(x-(m^2-x-z))*r

end
end A366724.Thorn
#print axioms A366724.Thorn.no_pair
#print axioms A366724.Thorn.injective
#print axioms A366724.Thorn.reflected
end

/- ThornStep -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}

theorem tangent {m : ℚ} (p : y^2=cubic (a:ℚ) b x)
    (v : m*(2*y)=grad (a:ℚ) x) (r : z=m^2-2*x) :
    (m*(x-z)-y)^2=cubic (a:ℚ) b z ∧ (z-x)*(4*y^2)= -psi (a:ℚ) b x := by
  unfold grad at v
  unfold cubic at p
  constructor
  · unfold cubic
    linear_combination p-(x-z)*v-(x-z)^2*r
  have q := congrArg (fun t : ℚ ↦ t^2) v
  change (m*(2*y))^2=(3*x^2+a)^2 at q
  unfold psi
  linear_combination 4*y^2*r+q-12*x*p

theorem chord {m : ℚ} (p : y^2=cubic (a:ℚ) b x)
    (v : m*(2*y)=grad (a:ℚ) x) (r : z=m^2-2*x) (S : safe a b) :
    go a b x=(-m+8*y^3/psi (a:ℚ) b x)^2-x-z := by
  have l := S x
  subst z
  unfold go phi
  rw [← p,← v]
  field_simp
  ring

theorem on_curve (h : safe a b) (v : Point a b x) : Point a b (go a b x) := by
  obtain ⟨y,p⟩ := v
  change y^2=cubic (a:ℚ) b x at p
  have s := h x
  by_cases l : y=0
  · have e : go a b x=x := by
      rw [go,phi,← p,l]
      field_simp
      ring
    rw [e]
    exact ⟨y,p⟩
  let m := grad (a:ℚ) x/(2*y)
  let z := m^2-2*x
  have t : m*(2*y)=grad (a:ℚ) x := div_mul_cancel₀ _ (by positivity)
  obtain ⟨w,d⟩ := tangent p t (rfl : z=m^2-2*x)
  have a₀ : z≠x := by
    intro e
    rw [e,sub_self,zero_mul] at d
    exact s (neg_eq_zero.mp d.symm)
  rw [chord p t (rfl : z=m^2-2*x) h]
  apply reflected p w a₀
  field_simp
  linear_combination 2*y*d

end
end A366724.Thorn
#print axioms A366724.Thorn.tangent
#print axioms A366724.Thorn.chord
#print axioms A366724.Thorn.on_curve
end

/- ThornBinary -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}

def base (a b : ℤ) (x : ℚ) := Point a b x ∧ ∀ z : ℚ, go a b z ≠ x

theorem grows (h : safe a b) (p : base a b x) : Set.Infinite {z | Point a b z} := by
  intro finite
  have m : Set.MapsTo (go a b) {z | Point a b z} {z | Point a b z} :=
    fun _ w ↦ on_curve h w
  have inj : Set.InjOn (go a b) {z | Point a b z} := fun _ t _ v ↦ injective h t v
  have onto := ((finite.injOn_iff_bijOn_of_mapsTo m).mp inj).2.2
  obtain ⟨z,_,t⟩ := onto (show x ∈ {z | Point a b z} from p.1)
  exact p.2 z t

section
variable {R : Type} [CommRing R] (a b r s : R)

def hom := 3*r^4+6*a*r^2*s^2+12*b*r*s^3-a^2*s^4
def f3 := r^3+a*r*s^2+b*s^3
def g2 := 3*r^2+a*s^2
def top :=
  r*hom a b r s^2-8*f3 a b r s*(g2 a r s*hom a b r s-8*f3 a b r s^2)
def bot := s*hom a b r s^2

theorem top_zero : top a b r 0=r^9 := by
  unfold top f3 g2 hom;ring

theorem base_hom (t : R) : hom a b (s*t) s=s^4*psi a b t := by
  unfold hom psi;ring

theorem base_top (t : R) : top a b (s*t) s=s^9*phi a b t := by
  unfold top f3 g2 phi cubic grad
  rw [base_hom]
  ring

theorem base_bot (t : R) : bot a b (s*t) s=s^9*psi a b t^2 := by
  rw [bot,base_hom];ring

end

def num (x : ℚ) (a b : ℤ) := top a b x.num (x.den:ℤ)
def den (x : ℚ) (a b : ℤ) := bot a b x.num (x.den:ℤ)

theorem cast_hom (x : ℚ) :
    (↑(hom a b x.num (x.den:ℤ)):ℚ)=(x.den:ℚ)^4*psi (a:ℚ) b x := by
  rw [← base_hom (a:ℚ) b _ x,Rat.den_mul_eq_num]
  unfold hom
  push_cast
  rfl

theorem binary (x : ℚ) (v : psi (a:ℚ) b x≠0) :
    (den x a b:ℚ)≠0 ∧ (den x a b:ℚ)*go a b x=num x a b := by
  have h : ((x.den:ℕ):ℚ)≠0 := by exact_mod_cast x.den_ne_zero
  have p : (num x a b:ℚ)=(x.den:ℚ)^9*phi (a:ℚ) b x := by
    rw [← base_top (a:ℚ) b _ x,Rat.den_mul_eq_num]
    unfold num top hom f3 g2
    push_cast
    rfl
  have q : (den x a b:ℚ)=(x.den:ℚ)^9*psi (a:ℚ) b x^2 := by
    rw [← base_bot (a:ℚ) b _ x,Rat.den_mul_eq_num]
    unfold den bot hom
    push_cast
    rfl
  rw [q,p,go]
  exact ⟨by positivity,by field_simp⟩

end
end A366724.Thorn
#print axioms A366724.Thorn.grows
#print axioms A366724.Thorn.top_zero
#print axioms A366724.Thorn.base_hom
#print axioms A366724.Thorn.base_top
#print axioms A366724.Thorn.base_bot
#print axioms A366724.Thorn.cast_hom
#print axioms A366724.Thorn.binary
end

/- ThornLocal -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}
variable {p : ℕ} [Fact p.Prime] {u v : ℤ}

def test (a b : ZMod p) : Prop :=
  (3:ZMod p) ≠ 0 ∧ ∀ r : ZMod p, psi a b r ≠ 0

def avoid (a b u v : ZMod p) : Prop :=
  v ≠ 0 ∧ ∀ r : ZMod p, phi a b r*v ≠ psi a b r^2*u

theorem nonzero (x : ℚ) (u : (x.den:ZMod p)=0) : (x.num:ZMod p)≠0 := by
  obtain ⟨a,b,w⟩ := (red x).map (Int.castRingHom (ZMod p))
  intro t
  simp [t,u] at w

theorem safe_of_test (h : test (a:ZMod p) b) : safe a b := by
  intro x e
  have l := cast_hom (a:=a) (b:=b) x
  rw [e,mul_zero] at l
  have k : hom a b x.num (x.den:ℤ)=0 := by exact_mod_cast l
  have m := congrArg (Int.cast : ℤ → ZMod p) k
  unfold hom at m
  push_cast at m
  change hom (a:ZMod p) b x.num x.den=0 at m
  by_cases t : (x.den:ZMod p)=0
  · rw [t,hom] at m
    simp [h.1,nonzero x t] at m
  rw [← div_mul_cancel₀ (x.num:ZMod p) t,mul_comm (_ / _),base_hom] at m
  exact mul_ne_zero (pow_ne_zero 4 t) (h.2 _) m

theorem miss (h : avoid (a:ZMod p) b u v) (q : (v:ℚ)*x=u) (s : safe a b) :
    ∀ z : ℚ, go a b z ≠ x := by
  intro y r
  have e := (binary y (s y)).2
  rw [r] at e
  have t : num y a b*v=den y a b*u := by
    apply Int.cast_injective (α:=ℚ)
    rw [Int.cast_mul,Int.cast_mul,← e,← q]
    ring
  have m := congrArg (Int.cast : ℤ → ZMod p) t
  unfold num den top bot f3 g2 hom at m
  push_cast at m
  change top (a:ZMod p) b y.num y.den*v=bot (a:ZMod p) b y.num y.den*u at m
  by_cases g : (y.den:ZMod p)=0
  · rw [g,top_zero,bot,zero_mul,zero_mul] at m
    exact mul_ne_zero (pow_ne_zero 9 (nonzero y g)) h.1 m
  rw [← div_mul_cancel₀ (y.num:ZMod p) g,mul_comm (_ / _),base_top,base_bot,mul_assoc,mul_assoc] at m
  exact h.2 _ (mul_left_cancel₀ (pow_ne_zero 9 g) m)

end
end A366724.Thorn
#print axioms A366724.Thorn.nonzero
#print axioms A366724.Thorn.safe_of_test
#print axioms A366724.Thorn.miss
end

/- ThornView -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Timber
variable {a b : ℤ} {x y z w : ℚ}
variable {p : ℕ} [Fact p.Prime] {u v : ℤ}
open Plumb Fork

section
variable {R : Type} [CommRing R] (A B C D X Y : R)

def coeA := -27*invI A C
def coeB := -27*invJ A B C D

def J := Rafter.L (3*X) (2*A*Y) (A*X+3*B*Y) (dx A C X Y) (dy A B X Y)
def W := Rafter.F A B (3*X) (2*A*Y) (A*X+3*B*Y) (dx A C X Y) (dy A B X Y)
def G := Rafter.N A B (dx A C X Y) (dy A B X Y)
def out := 36*(G A B C X Y)^2+J A B C X Y*W A B C X Y

end

def block (a b c d : ZMod p) :=
  ∀ x y : ZMod p, poly a b c d x y=0 →
    avoid (coeA a c) (coeB a b c d) (out a b c x y) (J a b c x y^2)

variable {A B C D X Y : ℤ}

theorem exact_output (l : dx A C X Y ≠ 0) (r : hess A B C X Y ≠ 0) :
    (↑(J A B C X Y^2):ℚ)*smallX A B C X Y = (↑(out A B C X Y:ℤ):ℚ) := by
  have u : dx (A:ℚ) C X Y ≠ 0 := by unfold dx at *;exact_mod_cast l
  have v : hess (A:ℚ) B C X Y ≠ 0 := by
    simp only [hess,dx,dy] at r ⊢;exact_mod_cast r
  have t := Rafter.identity _ _ _ _ _ u v
  rw [mul_comm]
  simp only [out,J,G,W,Rafter.L,Rafter.N,Rafter.F,Rafter.U,hess,dx,dy] at t ⊢
  push_cast
  exact t

theorem block_local (h : block (A:ZMod p) B C D) (v : poly A B C D X Y=0) :
    avoid (↑(Rafter.left A C):ZMod p) (Rafter.right A B C D) (↑(out A B C X Y:ℤ)) (↑(J A B C X Y^2:ℤ)) := by
  have q := congrArg (Int.cast : ℤ → ZMod p) v
  unfold poly at q
  push_cast at q
  have w := h X Y q
  unfold Rafter.left Rafter.right
  simp only [out,J,G,W,Rafter.L,Rafter.F,Rafter.U,Rafter.N,coeA,coeB,invI,invJ,dx,dy] at w ⊢
  push_cast
  exact w

theorem found {q : ℕ} [Fact q.Prime] (s : test (coeA (A:ZMod q) C) (coeB (A:ZMod q) B C D))
    (h : block (A:ZMod p) B C D) (v : poly A B C D X Y=0)
    (l : dx A C X Y ≠ 0) (r : hess A B C X Y ≠ 0) :
    safe (Rafter.left A C) (Rafter.right A B C D) ∧
      base (Rafter.left A C) (Rafter.right A B C D) (smallX A B C X Y) := by
  have e : safe (Rafter.left A C) (Rafter.right A B C D) := by
    apply safe_of_test (p:=q)
    unfold Rafter.left Rafter.right invI invJ
    push_cast
    exact s
  refine ⟨e,?_,miss (block_local h v) (exact_output l r) e⟩
  have v₁ : poly (A:ℚ) B C D X Y=0 := by unfold poly at *;exact_mod_cast v
  have l₁ : dx (A:ℚ) C X Y ≠ 0 := by unfold dx at *;exact_mod_cast l
  have r₁ : hess (A:ℚ) B C X Y ≠ 0 := by simp only [hess,dx,dy] at r ⊢;exact_mod_cast r
  obtain ⟨y₁,y₂⟩ := mapped v₁ l₁ r₁
  refine ⟨y₁,?_⟩
  unfold affine invI invJ at y₂
  unfold Rafter.left Rafter.right invI invJ
  push_cast
  linear_combination y₂

end
end A366724.Thorn
#print axioms A366724.Thorn.exact_output
#print axioms A366724.Thorn.block_local
#print axioms A366724.Thorn.found
end

/- ThornScale -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Plumb Fork
variable {p : ℕ} [Fact p.Prime] {u a b c d r : ZMod p}

section
variable {R : Type} [CommRing R] (a b c d x t : R)

theorem psi_at : psi (t^12*a) (t^18*b) (t^6*x) = t^24*psi a b x := by
  unfold psi;ring

theorem phi_at : phi (t^12*a) (t^18*b) (t^6*x) = t^54*phi a b x := by
  unfold phi
  rw [psi_at]
  unfold grad cubic
  ring

theorem coeA_at : coeA (t^4*a) (t^2*c)=t^12*coeA a c := by
  unfold coeA invI;ring
theorem coeB_at : coeB (t^4*a) (t^6*b) (t^2*c) (t^3*d)=t^18*coeB a b c d := by
  unfold coeB invJ;ring
end

theorem rescale_test (g : u ≠ 0) (h : test a b) : test (u^12*a) (u^18*b) := by
  refine ⟨h.1,fun t ↦ ?_⟩
  obtain ⟨z,rfl⟩ : ∃ z, t=u^6*z := ⟨_,(mul_div_cancel₀ t (pow_ne_zero 6 g)).symm⟩
  rw [psi_at]
  exact mul_ne_zero (pow_ne_zero 24 g) (h.2 _)

theorem rescale_avoid {x y : ZMod p} (g : u ≠ 0)
    (h : avoid a b x y) : avoid (u^12*a) (u^18*b) (u^24*x) (u^18*y) := by
  refine ⟨mul_ne_zero (pow_ne_zero _ g) h.1,fun t ↦ ?_⟩
  obtain ⟨z,rfl⟩ : ∃ z, t=u^6*z := ⟨_,(mul_div_cancel₀ t (pow_ne_zero 6 g)).symm⟩
  rw [phi_at,psi_at]
  intro e
  apply h.2 z
  apply mul_left_cancel₀ (pow_ne_zero 72 g)
  linear_combination e

end
end A366724.Thorn
#print axioms A366724.Thorn.psi_at
#print axioms A366724.Thorn.phi_at
#print axioms A366724.Thorn.coeA_at
#print axioms A366724.Thorn.coeB_at
#print axioms A366724.Thorn.rescale_test
#print axioms A366724.Thorn.rescale_avoid
end

/- ThornWeights -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Plumb Fork
variable {p : ℕ} [Fact p.Prime] {u a b c d r : ZMod p}

section
variable {R : Type} [Field R] (a b c d x y : R) {t : R}

theorem factors (g : t≠0) :
    dx (t^4*a) (t^2*c) (t*x) (y/t)=t^2*dx a c x y ∧
    dy (t^4*a) (t^6*b) (t*x) (y/t)=t^4*dy a b x y ∧
    poly (t^4*a) (t^6*b) (t^2*c) (t^3*d) (t*x) (y/t)=t^3*poly a b c d x y := by
  unfold dx dy poly
  constructor
  · field_simp
  constructor <;> field_simp

theorem weights (g : t≠0) :
    J (t^4*a) (t^6*b) (t^2*c) (t*x) (y/t)=t^9*J a b c x y ∧
    out (t^4*a) (t^6*b) (t^2*c) (t*x) (y/t)=t^24*out a b c x y := by
  obtain ⟨e,r,_⟩ := factors a b c 1 x y g
  have v : J (t^4*a) (t^6*b) (t^2*c) (t*x) (y/t)=t^9*J a b c x y := by
    unfold J Rafter.L
    rw [e,r]
    field_simp
  have l : G (t^4*a) (t^6*b) (t^2*c) (t*x) (y/t)=t^12*G a b c x y := by
    unfold G Rafter.N
    rw [e,r]
    ring
  have w : W (t^4*a) (t^6*b) (t^2*c) (t*x) (y/t)=t^15*W a b c x y := by
    unfold W Rafter.F
    rw [e,r]
    unfold Rafter.L Rafter.U
    field_simp
  refine ⟨v,?_⟩
  unfold out
  rw [l,v,w]
  ring
end

theorem shrink (g : u≠0) (h : block a b c d) :
    block (u^4*a) (u^6*b) (u^2*c) (u^3*d) := by
  intro X Y w
  obtain ⟨x,rfl⟩ : ∃ x, X=u*x := ⟨_,(mul_div_cancel₀ _ g).symm⟩
  obtain ⟨y,rfl⟩ : ∃ y, Y=y/u := ⟨Y*u,(mul_div_cancel_right₀ _ g).symm⟩
  rw [(factors _ _ _ _ _ _ g).2.2] at w
  have l := h _ _ ((mul_eq_zero.mp w).resolve_left (pow_ne_zero 3 g))
  rw [coeA_at,coeB_at,(weights _ _ _ _ _ g).1,(weights _ _ _ _ _ g).2,
    mul_pow,← pow_mul]
  exact rescale_avoid g l

end
end A366724.Thorn
#print axioms A366724.Thorn.factors
#print axioms A366724.Thorn.weights
#print axioms A366724.Thorn.shrink
end

/- ThornAngles -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Plumb Fork
variable {p : ℕ} [Fact p.Prime] {u a b c d r : ZMod p}

section
variable {R : Type} [CommRing R] (r : R)
def ca := r^4-12*(1+r)^2
def cb := -4*(1+r)^2*(r^2+4*(1+r))
def cc := -29*r^2
def cd := 192*r^3
end

def green (p r : ℕ) [Fact p.Prime] : Prop :=
  let z := (r : ZMod p)
  test (coeA (ca z) (cc z)) (coeB (ca z) (cb z) (cc z) (cd z))
def redFlag (p r : ℕ) [Fact p.Prime] : Prop :=
  let z := (r : ZMod p)
  block (ca z) (cb z) (cc z) (cd z)

theorem data (x y : ℤ) (s : (y:ZMod p)=(x:ZMod p)*r) :
    (↑(A x y):ZMod p)=(x:ZMod p)^4*ca r ∧ (↑(B x y):ZMod p)=(x:ZMod p)^6*cb r ∧
    (↑(C y):ZMod p)=(x:ZMod p)^2*cc r ∧ (↑(D y):ZMod p)=(x:ZMod p)^3*cd r := by
  unfold A B C D M ca cb cc cd
  push_cast
  rw [s]
  exact ⟨by ring,by ring,by ring,by ring⟩

theorem left_ok {x y : ℤ} {z : ℕ} (h : green p z)
    (l : (x:ZMod p)≠0) (w : (y:ZMod p)=(x:ZMod p)*(z:ZMod p)) :
    test (coeA (↑(A x y):ZMod p) (C y)) (coeB (↑(A x y):ZMod p) (B x y) (C y) (D y)) := by
  obtain ⟨a,b,c,d⟩ := data _ _ w
  rw [a,b,c,d,coeA_at,coeB_at]
  exact rescale_test l h

theorem right_ok {x y : ℤ} {z : ℕ} (h : redFlag p z)
    (l : (x:ZMod p)≠0) (w : (y:ZMod p)=(x:ZMod p)*(z:ZMod p)) :
    block (↑(A x y):ZMod p) (B x y) (C y) (D y) := by
  obtain ⟨a,b,c,d⟩ := data _ _ w
  rw [a,b,c,d]
  exact shrink l h

instance (p z : ℕ) [Fact p.Prime] : Decidable (green p z) := by
  unfold green test
  infer_instance
instance (p z : ℕ) [Fact p.Prime] : Decidable (redFlag p z) := by
  unfold redFlag block avoid
  infer_instance

theorem test0 : @green 5 3 ⟨by decide⟩ := by decide +kernel
theorem test1 : @redFlag 7 4 ⟨by decide⟩ := by decide +kernel

end
end A366724.Thorn
#print axioms A366724.Thorn.data
#print axioms A366724.Thorn.left_ok
#print axioms A366724.Thorn.right_ok
#print axioms A366724.Thorn.test0
#print axioms A366724.Thorn.test1
end

/- ThornPass -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Plumb Fork Timber
variable {x y u v a g : ℤ} {s t : ℕ × ℕ} 

def entry (d : Bool) (t : ℕ × ℕ) : Prop :=
  if hp : t.1.Prime then
    if d then @green t.1 t.2 ⟨hp⟩ else @redFlag t.1 t.2 ⟨hp⟩
  else False

instance (d : Bool) (t : ℕ × ℕ) : Decidable (entry d t) := by
  unfold entry
  exact if hp : t.1.Prime then
    by rw [dif_pos hp];letI : Fact t.1.Prime := ⟨hp⟩;infer_instance
  else by rw [dif_neg hp];infer_instance

def matchesAt (u v : ℤ) (t : ℕ × ℕ) : Bool :=
  decide (u%t.1 ≠ (0:ℤ) ∧ v%t.1 = (u*t.2)%(t.1:ℤ))

theorem use_at (w : matchesAt u v t=true) :
    (u:ZMod t.1) ≠ 0 ∧ (v:ZMod t.1)=u*(t.2:ZMod t.1) := by
  obtain ⟨q,r⟩ := of_decide_eq_true w
  have a : (u:ZMod t.1) ≠ 0 := fun h ↦
    q (Int.emod_eq_zero_of_dvd ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h))
  refine ⟨a,?_⟩
  have x := (ZMod.intCast_eq_intCast_iff v (u*t.2) t.1).mpr r
  push_cast at x
  exact x

def clear (u v : ℤ) :=
  ∃ s t : ℕ × ℕ, entry true s ∧ entry false t ∧
    matchesAt u v s=true ∧ matchesAt u v t=true

def result (a u v g : ℤ) :=
  let i := Rafter.left (A u v) (C v)
  let j := Rafter.right (A u v) (B u v) (C v) (D v)
  safe i j ∧ base i j (location a u v g) ∧ (row u v).Infinite

theorem insight (w : clear u v) (x : 0 < a) (h : Ray u v g) (k : AP a u v g) :
    result a u v g := by
  obtain ⟨s,t,g₁,g₂,e,f⟩ := w
  unfold entry at g₁ g₂
  split at g₁
  · rename_i hp
    split at g₂
    · rename_i hq
      let : Fact s.1.Prime := ⟨hp⟩
      let : Fact t.1.Prime := ⟨hq⟩
      obtain ⟨l₁,e₁⟩ := use_at e
      obtain ⟨l₂,e₂⟩ := use_at f
      have y := Fork.on k h.gp
      obtain ⟨j,r⟩ := regular h (Fork.start x h y) y
      have b₁ := left_ok (p:=s.1) (z:=s.2) g₁ l₁ e₁
      have b₂ := right_ok (p:=t.1) (z:=t.2) g₂ l₂ e₂
      obtain ⟨o,m⟩ := found b₁ b₂ (linked.trans y) j.ne' r
      exact ⟨o,m,grows o m⟩
    contradiction
  contradiction

end
end A366724.Thorn
#print axioms A366724.Thorn.use_at
#print axioms A366724.Thorn.insight
end

/- ThornCases -/
section
namespace A366724.Thorn
open Finset 
noncomputable section

open Plumb Fork Timber
variable {x y u v a g : ℤ} {s t : ℕ × ℕ} 

def Book (d : Bool) (s : List (ℕ × ℕ)) := ∀ t ∈ s, entry d t

def reaches (yes no : List (ℕ × ℕ)) (u v : ℕ) :=
  yes.any (matchesAt u v) && no.any (matchesAt u v)

theorem why {yes no} (e : Book true yes) (k : Book false no)
    {u v : ℕ} (t : reaches yes no u v=true) : clear u v := by
  obtain ⟨y,n⟩ := Bool.and_eq_true_iff.mp t
  obtain ⟨i,m,x⟩ := List.any_eq_true.mp y
  obtain ⟨j,l,z⟩ := List.any_eq_true.mp n
  exact ⟨i,j,e i m,k j l,x,z⟩

theorem use_both {yes no} (e : Book true yes) (k : Book false no)
    {u v : ℕ} (t : reaches yes no u v=true) (x : 0 < a)
    (h : Ray u v g) (r : AP a u v g) : result a u v g :=
  insight (why e k t) x h r

theorem join {d : Bool} {p q} (h : Book d p) (w : Book d q) :
    Book d (p++q) := by
  intro i m
  rcases List.mem_append.mp m with v|v
  · exact h _ v
  exact w _ v

def all_cases (yes no : List (ℕ × ℕ)) (u v : ℕ) :=
  decide (2 ≤ u ∧ 0 < v ∧ Nat.gcd u v=1 ∧ 10*v < 43*u) == false || reaches yes no u v

theorem cover {yes no} {w : ℕ} (e : Book true yes) (k : Book false no)
    (h : ∀ a : Fin (w+1), ∀ b : Fin (5*w), all_cases yes no a.val b.val=true)
    {u v : ℕ} (l : 2 ≤ u) (b : u ≤ w) (d : 0 < v) (c : Nat.Coprime u v)
    (z : 10*v < 43*u) : clear u v := by
  have g := h ⟨u,by omega⟩ ⟨v,by omega⟩
  change all_cases yes no u v=true at g
  have t : 2 ≤ u ∧ 0 < v ∧ Nat.gcd u v=1 ∧ 10*v < 43*u := ⟨l,d,c,z⟩
  rw [all_cases,decide_eq_true t] at g
  exact why e k g

end
end A366724.Thorn
#print axioms A366724.Thorn.why
#print axioms A366724.Thorn.use_both
#print axioms A366724.Thorn.join
#print axioms A366724.Thorn.cover
end


