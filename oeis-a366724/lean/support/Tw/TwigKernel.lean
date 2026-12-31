import TwigModel

/- TwigDigits -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

def ev (x : ℤ) : List ℤ → ℤ
  | [] => 0
  | a::p => a+x*ev x p
def mass : List ℤ → ℤ
  | [] => 0
  | a::p => |a|+mass p
def add : List ℤ → List ℤ → List ℤ
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::add p q
def mul (v : ℤ) (p : List ℤ) := p.map (fun t ↦ v*t)

theorem ev_add (x : ℤ) (p q : List ℤ) : ev x (add p q)=ev x p+ev x q := by
  induction p generalizing q with
  | nil => simp [ev,add]
  | cons a p ih =>
    cases q with
    | nil => simp [ev,add]
    | cons z q => rw [add,ev,ev,ev,ih];ring

theorem ev_mul (x v : ℤ) (p : List ℤ) : ev x (mul v p)=v*ev x p := by
  unfold mul
  induction p with
  | nil => simp [ev]
  | cons a p ih => rw [List.map_cons,ev,ev,ih];ring

theorem mass_nonneg (p : List ℤ) : 0 ≤ mass p := by
  induction p with
  | nil => exact le_rfl
  | cons a p ih => rw [mass];positivity

theorem mass_add (p q : List ℤ) : mass (add p q)≤mass p+mass q := by
  induction p generalizing q with
  | nil => simp [mass,add]
  | cons a p ih =>
    cases q with
    | nil => simp [mass,add]
    | cons z q =>
      rw [add,mass,mass,mass]
      linarith only [abs_add_le a z,ih q]

theorem mass_mul (v : ℤ) (p : List ℤ) : mass (mul v p)=|v| * mass p := by
  unfold mul
  induction p with
  | nil => simp [mass]
  | cons a p ih => rw [List.map_cons,mass,mass,abs_mul,ih,mul_add]

theorem digits (p : List ℤ) (s : mass p<B) (r : B^n∣ev B p) (b : ℤ) : b^n ∣ ev b p := by
  have bp := lt_of_le_of_lt (mass_nonneg p) s
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      rw [ev,pow_succ'] at r
      have g : B∣a := (dvd_add_left (dvd_mul_right B (ev B p))).mp ((dvd_mul_right _ _).trans r)
      have v : a=0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs g (by
        rw [mass] at s
        rw [← Nat.cast_lt (α:=ℤ),Int.natCast_natAbs,Int.natCast_natAbs,abs_of_pos bp]
        exact lt_of_le_of_lt (le_add_of_nonneg_right (mass_nonneg p)) s)
      subst a
      simp only [mass,abs_zero,zero_add] at s
      rw [zero_add] at r
      rw [ev,zero_add,pow_succ']
      exact mul_dvd_mul_left b (ih p s ((mul_dvd_mul_iff_left bp.ne').mp r))

end
end A366724.Twig
#print axioms A366724.Twig.mass_add
#print axioms A366724.Twig.ev_add
#print axioms A366724.Twig.digits
end

/- TwigRep -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

variable {f g : Item}

def Rep (B M b : ℤ) (f : Item) (x : ℤ) :=
  ∃ p : List ℤ, f.read ≡ ev B p [ZMOD M] ∧ mass p ≤ f.cost ∧ x=ev b p

theorem Rep.plus (h : Rep B M b f x) (k : Rep B M b g y) :
    Rep B M b (f.plus g) (x+y) := by
  obtain ⟨p,i,j,rfl⟩ := h
  obtain ⟨q,l,m,rfl⟩ := k
  exact ⟨add p q,by rw [ev_add];exact i.add l,
    (mass_add p q).trans (add_le_add j m),(ev_add _ p q).symm⟩

theorem Rep.scale (v : ℤ) (h : Rep B M b f x) :
    Rep B M b (Item.scale v f) (v*x) := by
  obtain ⟨p,i,j,rfl⟩ := h
  exact ⟨mul v p,by rw [ev_mul];exact i.mul_left v,
    by rw [mass_mul];exact mul_le_mul_of_nonneg_left j (abs_nonneg _),(ev_mul _ v p).symm⟩

theorem Rep.inc (h : Rep B M b f x) : Rep B M b (Item.inc B f) (b*x) := by
  obtain ⟨p,i,j,rfl⟩ := h
  refine ⟨0::p,?_,?_,?_⟩
  · rw [ev,zero_add];exact i.mul_left B
  · rw [mass,abs_zero,zero_add];exact j
  rw [ev,zero_add]

theorem Rep.cut (h : Rep B M b f x) : Rep B M b (Item.cut M f) x := by
  obtain ⟨p,i,j,rfl⟩ := h
  exact ⟨p,by change f.read%M%M=_;rw [Int.emod_emod];exact i,j,rfl⟩

theorem Rep.code (p : List ℤ) : Rep B M b (Item.code B p) (ev b p) := by
  induction p with
  | nil => exact ⟨[],Int.ModEq.refl _,le_rfl,rfl⟩
  | cons a p ih =>
    rw [ev,Item.code]
    apply Rep.plus _ ih.inc
    exact ⟨[a],by simp [ev,Int.ModEq],by simp [mass],by simp [ev]⟩

def rhs (b : ℤ) := -96+164*b-26*b^2+4*b^3+2*b^4

theorem Rep.quart (h : Rep B M b f x) : Rep B M b (Item.quart B f) (rhs b*x) := by
  have i := (h.scale (-26)).plus (((h.scale 4).plus (h.scale 2).inc).inc)
  have j := (h.scale (-96)).plus (((h.scale 164).plus i.inc).inc)
  convert j using 1
  · rfl
  unfold rhs;ring

theorem Rep.dvd (h : Rep B (B^n) b f x) (p : f.valid B (B^n)) : b^n∣x := by
  obtain ⟨l,i,j,rfl⟩ := h
  exact digits l (j.trans_lt p.1) (i.dvd_iff.mp p.2) _

end
end A366724.Twig
#print axioms A366724.Twig.Rep.code
#print axioms A366724.Twig.Rep.quart
#print axioms A366724.Twig.Rep.dvd
end

/- TwigReads -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

variable {f g : Vec}

def Reads (B M b c : ℤ) (f : Vec) (x : ℤ) :=
  ∃ p q r s : ℤ, Rep B M b f.a p ∧ Rep B M b f.b q ∧
    Rep B M b f.c r ∧ Rep B M b f.d s ∧ x=p+q*c+r*c^2+s*c^3

theorem Reads.plus (p : Reads B M b c f x) (q : Reads B M b c g y) :
    Reads B M b c (f.plus g) (x+y) := by
  obtain ⟨_,_,_,_,i,j,k,l,rfl⟩ := p
  obtain ⟨_,_,_,_,u,v,w,t,rfl⟩ := q
  exact ⟨_,_,_,_,i.plus u,j.plus v,k.plus w,l.plus t,by ring⟩

theorem Reads.sc (v : ℤ) (p : Reads B M b c f x) :
    Reads B M b c (Vec.sc v f) (v*x) := by
  obtain ⟨_,_,_,_,i,j,k,l,rfl⟩ := p
  exact ⟨_,_,_,_,i.scale v,j.scale v,k.scale v,l.scale v,by ring⟩

theorem Reads.shift (p : Reads B M b c f x) :
    Reads B M b c (Vec.shift B f) (b*x) := by
  obtain ⟨_,_,_,_,i,j,k,l,rfl⟩ := p
  exact ⟨_,_,_,_,i.inc,j.inc,k.inc,l.inc,by ring⟩

theorem Reads.cut (p : Reads B M b c f x) :
    Reads B M b c (Vec.cut M f) x := by
  obtain ⟨_,_,_,_,i,j,k,l,rfl⟩ := p
  exact ⟨_,_,_,_,i.cut,j.cut,k.cut,l.cut,rfl⟩

def Curve (b c : ℤ) := c^4+2*c^3-13*c^2+82*c=rhs b

theorem Reads.step (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.step B f) (c*x) := by
  obtain ⟨p,q,r,s,i,j,k,l,rfl⟩ := p
  refine ⟨_,_,_,_,l.quart,i.plus (l.scale (-82)),j.plus (l.scale 13),k.plus (l.scale (-2)),?_⟩
  unfold Curve at e
  linear_combination s*e

theorem Reads.dvd (h : Reads B (B^n) b c f x) (p : f.valid B (B^n)) : b^n∣x := by
  obtain ⟨_,_,_,_,i,j,k,l,rfl⟩ := h
  exact dvd_add (dvd_add (dvd_add (i.dvd p.1) (dvd_mul_of_dvd_left (j.dvd p.2.1) _))
    (dvd_mul_of_dvd_left (k.dvd p.2.2.1) _)) (dvd_mul_of_dvd_left (l.dvd p.2.2.2) _)

end
end A366724.Twig
#print axioms A366724.Twig.Reads.step
#print axioms A366724.Twig.Reads.dvd
end

/- TwigLift -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

variable {f : Vec}

def G (b c : ℤ) := Joint.chord (b+c+1) (c-b)
def other (a c : ℤ) := (c+(7-a))*(c^2-5*c+16)

theorem Reads.total (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.total B f) ((b+c+1)*x) := by
  rw [show (b+c+1)*x=b*x+c*x+x by ring]
  exact (p.shift.plus (p.step e)).plus p

theorem Reads.diff (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.diff B f) ((c-b)*x) := by
  rw [show (c-b)*x=c*x+ -1*(b*x) by ring]
  exact (p.step e).plus (p.shift.sc (-1))

theorem Reads.arc (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.arc B f) (G b c*x) := by
  have i := ((p.total e).total e).plus ((p.diff e).diff e)
  have j := ((i.plus (p.sc (-29))).total e).plus (p.sc 192)
  unfold Vec.arc
  convert j using 1
  unfold G Joint.chord Joint.slope;ring

theorem Reads.line (a : ℤ) (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.line B a f) ((c+a)*x) := by
  rw [add_mul]
  exact (p.step e).plus (p.sc a)

theorem Reads.other (a : ℤ) (e : Curve b c) (p : Reads B M b c f x) :
    Reads B M b c (Vec.other B a f) (other a c*x) := by
  rw [show A366724.Twig.other a c*x=(c+(7-a))*(c*((c+ -5)*x)+16*x) by unfold A366724.Twig.other;ring]
  exact (((p.line (-5) e).step e).plus (p.sc 16)).line (7-a) e

def Lift (B M b c j : ℤ) (r : Dual) (z : ℤ) :=
  ∃ x y : ℤ, Reads B M b c r.p x ∧ Reads B M b c r.q y ∧ z=x+j*y

def factor (a h t c j : ℤ) := h*(j+t)*other a c

variable {r : Dual}

theorem Lift.times (a t : ℤ) (e : Curve b c) (g : G b c=h*j^2)
    (p : Lift B M b c j r z) :
    Lift B M b c j (Dual.times B M a h t r) (factor a h t c j*z) := by
  obtain ⟨x,y,u,v,rfl⟩ := p
  have P := (((u.sc (h*t)).plus (v.arc e)).other a e).cut
  have Q := (((u.sc h).plus (v.sc (h*t))).other a e).cut
  refine ⟨_,_,P,Q,?_⟩
  unfold factor;rw [g];ring

theorem Lift.run (a t : ℤ) (n : ℕ) (e : Curve b c) (g : G b c=h*j^2)
    (p : Lift B M b c j r z) :
    Lift B M b c j (Dual.run B M a h t r n) (factor a h t c j^n*z) := by
  induction n with
  | zero => rw [Dual.run,pow_zero,one_mul];exact p
  | succ n ih => rw [Dual.run,pow_succ',mul_assoc];exact ih.times a t e g

theorem Lift.dvd (p : Lift B (B^n) b c j r z) (g : r.valid B (B^n)) : b^n∣z := by
  obtain ⟨_,_,u,v,rfl⟩ := p
  exact dvd_add (u.dvd g.1) (dvd_mul_of_dvd_right (v.dvd g.2) _)

end
end A366724.Twig
#print axioms A366724.Twig.Reads.arc
#print axioms A366724.Twig.Reads.other
#print axioms A366724.Twig.Lift.times
#print axioms A366724.Twig.Lift.run
#print axioms A366724.Twig.Lift.dvd
end

/- TwigTransfer -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

def Row.eval (p : Row) (b c : ℤ) :=
  ev b p.a+ev b p.b*c+ev b p.c*c^2+ev b p.d*c^3

def Data.eval (p : Data) (D : ℕ) (b c j : ℤ) :=
  p.top*b^D+p.p.eval b c+j*p.q.eval b c

theorem Rep.top (u : ℤ) (n : ℕ) :
    Rep B M b ⟨u*B^n,|u|⟩ (u*b^n) := by
  induction n with
  | zero => simp only [pow_zero,mul_one]; exact ⟨[u],by simp [ev,Int.ModEq],by simp [mass],by simp [ev]⟩
  | succ n ih =>
    rw [show u*B^(n+1)=B*(u*B^n) by ring,show u*b^(n+1)=b*(u*b^n) by ring]
    exact ih.inc

theorem Row.reads (p : Row) : Reads B M b c (p.code B) (p.eval b c) :=
  ⟨_,_,_,_, Rep.code _,Rep.code _,Rep.code _,Rep.code _,rfl⟩

theorem Data.lift (p : Data) (D : ℕ) :
    Lift B M b c j (p.input B D) (p.eval D b c j) := by
  refine ⟨p.top*b^D+p.p.eval b c,_,?_,p.q.reads,rfl⟩
  unfold Row.eval
  refine ⟨_,_,_,_,(Rep.code p.p.a).plus (Rep.top p.top D),
    Rep.code _,Rep.code _,Rep.code _,?_⟩
  ring

theorem transfer {p : Data} (ok : check B a h t D n p) (e : Curve b c) (g : G b c=h*j^2) :
    b^n ∣ factor a h t c j^n*p.eval D b c j :=
  Lift.dvd (Lift.run a t n e g (p.lift D)) ok

end
end A366724.Twig
#print axioms A366724.Twig.Rep.top
#print axioms A366724.Twig.Data.lift
#print axioms A366724.Twig.transfer
end

/- TwigWeight -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

theorem weight (p : List ℤ) (g : 1≤b) (l : p.length≤n+1) :
    |ev b p| ≤ mass p*b^n := by
  induction p generalizing n with
  | nil => simp [ev,mass]
  | cons a p ih =>
    rw [List.length_cons] at l
    rw [mass,add_mul,ev]
    cases n with
    | zero =>
      have h : p=[] := List.length_eq_zero_iff.mp (by omega)
      simp [h,ev,mass]
    | succ n =>
      have v := ih (n:=n) (by omega)
      apply (abs_add_le _ _).trans
      rw [abs_mul,abs_of_pos (show 0<b by omega)]
      apply add_le_add (le_mul_of_one_le_right (abs_nonneg _) (one_le_pow₀ g))
      rw [pow_succ',mul_left_comm]
      exact mul_le_mul_of_nonneg_left v (by omega)

def Row.cap (p : Row) := mass p.a+2*mass p.b+4*mass p.c+8*mass p.d

def Row.limit (D : ℕ) (p : Row) :=
  p.a.length≤D+1 ∧ p.b.length≤D ∧ p.c.length+1≤D ∧ p.d.length+2≤D ∧ p.cap ≤ 10^1100

instance (D : ℕ) (p : Row) : Decidable (Row.limit D p) := by unfold Row.limit;infer_instance

theorem leaf (p : List ℤ) (g : 1≤b) (q : |c| ≤ 2*b) (l : p.length+n≤D+1)
    (u : n≤D) : |ev b p*c^n| ≤ 2^n*mass p*b^D := by
  have k := weight (n:=D-n) p g (by omega)
  rw [abs_mul,abs_pow]
  have i := pow_le_pow_left₀ (abs_nonneg _) q n
  apply le_trans (mul_le_mul k i (by positivity) (by have := mass_nonneg p; positivity))
  rw [mul_pow,mul_mul_mul_comm,← pow_add,Nat.sub_add_cancel u,mul_comm (mass p)]

set_option exponentiation.threshold 1500 in
theorem Row.bound {p : Row} (h : p.limit D) (l : 3≤D) (g : 1≤b) (q : |c| ≤ 2*b) :
    |p.eval b c|≤10^1100*b^D := by
  obtain ⟨a,t,r,s,y⟩ := h
  have h1 := weight p.a g a
  have h2 := leaf p.b g q (n:=1) (D:=D) (by omega) (by omega)
  have h3 := leaf p.c g q (n:=2) (D:=D) (by omega) (by omega)
  have h4 := leaf p.d g q (n:=3) (D:=D) (by omega) (by omega)
  rw [pow_one,pow_one] at h2
  unfold Row.eval
  apply le_trans (abs_add_le _ _)
  apply le_trans (add_le_add (le_refl _) h4)
  unfold Row.cap at y
  have e := mul_le_mul_of_nonneg_right y (pow_nonneg (by omega : 0≤b) D)
  linarith only [h1,h2,h3,abs_add_le (ev b p.a) (ev b p.b*c),
    abs_add_le (ev b p.a+ev b p.b*c) (ev b p.c*c^2),e]

end
end A366724.Twig
#print axioms A366724.Twig.weight
#print axioms A366724.Twig.leaf
#print axioms A366724.Twig.Row.bound
end

/- TwigSize -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {B b c M x y u v z a t h j : ℤ} {n D : ℕ}

def Data.small (f : Data) :=
  1≤f.top ∧ f.top≤10^1100 ∧ f.p.limit 15 ∧ f.q.limit 14

instance (f : Data) : Decidable f.small := by unfold Data.small;infer_instance

theorem upper_j (g : 1≤b) (k : b≤c) (l : c≤2*b) (r : 1≤h) (f : G b c=h*j^2) :
    j^2 ≤ 400*b^3 := by
  have y : 0≤b+c+1 := by omega
  have s : b+c+1 ≤ 4*b := by omega
  have w : 0≤c-b := by omega
  have u : c-b≤b := by omega
  unfold G Joint.chord Joint.slope at f
  linarith only [mul_le_mul_of_nonneg_right r (sq_nonneg j),f,y,
    pow_le_pow_left₀ y s 3,pow_le_pow_left₀ (by norm_num) g 3,
    mul_le_mul s (pow_le_pow_left₀ w u 2) (sq_nonneg _) (by omega)]

set_option exponentiation.threshold 2500 in
theorem magnitudes (l : 10^9990<b) (f : j^2 ≤ 400*b^3) :
    4*10^1100≤b ∧ 4*10^1100*|j|≤b^2 := by
  have w : 6400*(10^1100:ℤ)^2 ≤ b :=
    le_trans (by decide +kernel : 6400*(10^1100:ℤ)^2≤10^9990) l.le
  refine ⟨le_trans (by decide +kernel) w,?_⟩
  apply le_of_sq_le_sq _ (sq_nonneg b)
  rw [mul_pow,sq_abs]
  have p : 0<b := lt_trans (by positivity) l
  linarith only [mul_le_mul_of_nonneg_left f (sq_nonneg (4*(10:ℤ)^1100)),
    mul_le_mul_of_nonneg_right w (show 0≤b^3 by positivity)]

set_option exponentiation.threshold 2500 in
theorem estimate {f : Data} (s : f.small) (p : 10^9990<b) (k : b≤c) (l : c≤2*b)
    (r : 1≤h) (e : G b c=h*j^2) :
    0<f.eval 16 b c j ∧ f.eval 16 b c j≤10^1101*b^16 := by
  have bp : 0<b := lt_trans (by positivity) p
  have cp : 0<c := by omega
  have u := abs_le.mpr (show -(2*b)≤c ∧ c≤2*b by omega)
  have t := upper_j (by omega) k l r e
  obtain ⟨t₁,t₂⟩ := magnitudes p t
  obtain ⟨i,m,P,Q⟩ := s
  have a := Row.bound P (by decide) (by omega) u
  have b₁ := Row.bound Q (by decide) (by omega) u
  have w := mul_le_mul_of_nonneg_left b₁ (abs_nonneg j)
  rw [← abs_mul] at w
  have h₁ : 4*|f.p.eval b c|≤b^16 := by
    linarith only [a,mul_le_mul_of_nonneg_right t₁ (show 0≤b^15 by positivity)]
  have h₂ : 4*|j*f.q.eval b c|≤b^16 := by
    linarith only [w,mul_le_mul_of_nonneg_right t₂ (show 0≤b^14 by positivity)]
  unfold Data.eval
  constructor
  · linarith only [h₁,h₂,neg_le_abs (f.p.eval b c),neg_le_abs (j*f.q.eval b c),
      mul_le_mul_of_nonneg_right i (show 0≤b^16 by positivity),show 0<b^16 by positivity]
  have z : f.top+1≤10^1101 := le_trans (add_le_add m (le_refl 1)) (by decide +kernel)
  linarith only [h₁,h₂,le_abs_self (f.p.eval b c),le_abs_self (j*f.q.eval b c),
    mul_le_mul_of_nonneg_right z (show 0≤b^16 by positivity),show 0≤b^16 by positivity]

end
end A366724.Twig
#print axioms A366724.Twig.upper_j
#print axioms A366724.Twig.magnitudes
#print axioms A366724.Twig.estimate
end

/- TwigIsolate -/
section
namespace A366724.Twig
open Finset 
noncomputable section

theorem reduce_common {b n y z : ℕ} (hb : 0 < b) (h : b^n ∣ y^n*z) :
    b^n ∣ (b.gcd y)^n*z := by
  let g := b.gcd y
  have gp : 0 < g := Nat.gcd_pos_of_pos_left y hb
  have f := Nat.coprime_div_gcd_div_gcd gp
  have u : g*(b/g)=b := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have v : g*(y/g)=y := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have q : (b/g)^n ∣ (y/g)^n*z := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos gp n)
    rw [← mul_pow,u,← mul_assoc,← mul_pow,v]
    exact h
  have e : (b/g)^n ∣ z :=
    ((f.pow_left n).pow_right n).dvd_of_dvd_mul_left q
  have t := mul_dvd_mul (dvd_refl (g^n)) e
  rw [← mul_pow,u] at t
  exact t

variable {b c e f k m n r s u v : ℕ} {a h j x t y z : ℤ}

def Meets (a h t : ℤ) :=
  1≤h ∧ h≤3 ∧ (factor a h t (-a) t).natAbs > 0 ∧
  (factor a h t (-a) t).natAbs ≤ 10000

theorem bounded (q : Meets a h t)
    (x₀ : (r:ℤ)∣x+a) (j₀ : (r:ℤ)∣j-t) :
    r.gcd (factor a h t x j).natAbs ≤ 10000 := by
  have v : -a ≡ x [ZMOD r] := Int.modEq_iff_dvd.mpr (by rwa [sub_neg_eq_add])
  have w : t ≡ j [ZMOD r] := Int.modEq_iff_dvd.mpr j₀
  have y : factor a h t (-a) t ≡ factor a h t x j [ZMOD r] := by
    unfold factor other
    gcongr
  let z := r.gcd (factor a h t x j).natAbs
  have i : (z:ℤ)∣r := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)
  have g : (z:ℤ)∣factor a h t x j := Int.natAbs_dvd_natAbs.mp
    (by rw [Int.natAbs_natCast];exact Nat.gcd_dvd_right _ _)
  have l : (z:ℤ)∣factor a h t (-a) t := (y.of_dvd i).dvd_iff.mpr g
  have p : z ∣ (factor a h t (-a) t).natAbs := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr l
  exact (Nat.le_of_dvd q.2.2.1 p).trans q.2.2.2

theorem height_step (rp : 0<r) (l : r ∣ b) (q : Meets a h t)
    (x₀ : (r:ℤ)∣x+a) (j₀ : (r:ℤ)∣j-t) (z₀ : 0<z)
    (k : (b:ℤ)^101 ∣ factor a h t x j^101*z) :
    r^101 ≤ 10000^101*z.natAbs := by
  have u := (pow_dvd_pow_of_dvd (Int.ofNat_dvd.mpr l) 101).trans k
  have v : r^101 ∣ (factor a h t x j).natAbs^101*z.natAbs := by
    simpa only [Int.natAbs_pow,Int.natAbs_mul,Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr u
  have p : 0 < (r.gcd (factor a h t x j).natAbs)^101*z.natAbs :=
    mul_pos (pow_pos (Nat.gcd_pos_of_pos_left _ rp) _) (by omega)
  exact (Nat.le_of_dvd p (reduce_common rp v)).trans
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (bounded q x₀ j₀) _))

end
end A366724.Twig
#print axioms A366724.Twig.bounded
#print axioms A366724.Twig.height_step
end

/- TwigHeight -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {b c e f k m n r s u v : ℕ} {a h j x t y z : ℤ}

set_option exponentiation.threshold 2200 in
set_option maxRecDepth 5000 in
theorem trim (p : 10^9990<b) (k : r^101≤10000^101*(10^1101*b^16)) :
    r^25<b^4 := by
  have a := Nat.pow_le_pow_left k 25
  rw [←mul_assoc,mul_pow,←pow_mul r,←pow_mul b,Nat.mul_comm 101 25,pow_mul r] at a
  have m : (10000^101*10^1101)^25<b^4 :=
    lt_trans (by decide +kernel : ((10000:ℕ)^101*10^1101)^25<(10^9990)^4)
      (Nat.pow_lt_pow_left p (by decide : 4≠0))
  have bp : 0<b := lt_trans (by positivity) p
  have z := a.trans_lt (Nat.mul_lt_mul_of_pos_right m (pow_pos bp (16*25)))
  rw [← pow_add,show 4+16*25=4*101 by decide,pow_mul b] at z
  exact (Nat.pow_lt_pow_iff_left (by decide : 101≠0)).mp z

def branch (b c r : ℕ) (t j : ℤ) :=
  (b.gcd (c+r)).gcd (j-t).natAbs

theorem upper {B : ℤ} {u : Data} (p : 10^9990<b) (bc : b≤c) (cb : c≤2*b)
    (l : Meets r h t) (s : u.small) (ok : check B r h t 16 101 u)
    (e : Curve b c) (g : G b c=h*j^2) :
    (branch b c r t j)^25<b^4 := by
  have bp : 0<b := lt_trans (by positivity) p
  have v : 0 < branch b c r t j := Nat.gcd_pos_of_pos_left _ (Nat.gcd_pos_of_pos_left _ bp)
  have w : branch b c r t j ∣ b.gcd (c+r) := Nat.gcd_dvd_left _ _
  have y : (branch b c r t j:ℤ) ∣ (c:ℤ)+r := by
    exact_mod_cast w.trans (Nat.gcd_dvd_right _ _)
  have z : (branch b c r t j:ℤ) ∣ j-t := Int.natAbs_dvd_natAbs.mp (by
    rw [Int.natAbs_natCast];exact Nat.gcd_dvd_right _ _)
  have a : 10^9990<(b:ℤ) := by exact_mod_cast p
  obtain ⟨d,m⟩ := estimate s a (by exact_mod_cast bc) (by exact_mod_cast cb) l.1 g
  have bound : (u.eval 16 b c j).natAbs ≤ 10^1101*b^16 := by
    rw [← Nat.cast_le (α:=ℤ),Int.natAbs_of_nonneg d.le]
    exact_mod_cast m
  exact trim p ((height_step v (w.trans (Nat.gcd_dvd_left _ _)) l y z d (transfer ok e g)).trans
    (Nat.mul_le_mul_left _ bound))

end
end A366724.Twig
#print axioms A366724.Twig.trim
#print axioms A366724.Twig.upper
end

/- TwigSplit -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {b c e f k m n r s u v : ℕ} {a h j x t y z : ℤ}

theorem congruent (q : f∣b) (p : f∣c+r) : G 0 (-r) ≡ G b c [ZMOD f] := by
  have x : (0:ℤ) ≡ b [ZMOD f] := by
    rw [Int.modEq_iff_dvd,sub_zero];exact Int.ofNat_dvd.mpr q
  have y : -(r:ℤ) ≡ c [ZMOD f] := by
    rw [Int.modEq_iff_dvd,sub_neg_eq_add];exact_mod_cast p
  unfold G Joint.chord Joint.slope
  gcongr

theorem decompose (p : G 0 (-r)=h*t^2) (w : G b c=h*j^2) :
    b.gcd (c+r) ∣ h.natAbs*(branch b c r t j*branch b c r t (-j)) := by
  let f := b.gcd (c+r)
  have y := (congruent (Nat.gcd_dvd_left b (c+r)) (Nat.gcd_dvd_right b (c+r))).dvd
  rw [p,w,show h*j^2-h*t^2= -(h*((j-t)*(-j-t))) by ring] at y
  have v : f ∣ h.natAbs*((j-t).natAbs*(-j-t).natAbs) := by
    simpa only [Int.natAbs_natCast,Int.natAbs_neg,Int.natAbs_mul] using Int.natAbs_dvd_natAbs.mpr y
  rw [mul_comm] at v
  have x := dvd_gcd_mul_of_dvd_mul v
  exact x.trans (by
    rw [mul_comm h.natAbs]
    exact mul_dvd_mul (gcd_mul_dvd_mul_gcd f _ _) dvd_rfl)

theorem intersect (b c r : ℕ) (t j : ℤ) :
    (branch b c r t j).gcd (branch b c r t (-j)) ∣ (2*t).natAbs := by
  let m := (branch b c r t j).gcd (branch b c r t (-j))
  have x : (m:ℤ)∣j-t := Int.natAbs_dvd_natAbs.mp (by
    rw [Int.natAbs_natCast];exact (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _))
  have y : (m:ℤ)∣-j-t := Int.natAbs_dvd_natAbs.mp (by
    rw [Int.natAbs_natCast];exact (Nat.gcd_dvd_right _ _).trans (Nat.gcd_dvd_right _ _))
  have z : (m:ℤ)∣ -(2*t) := by rw [show -(2*t)=(j-t)+(-j-t) by ring];exact dvd_add x y
  simpa only [Int.natAbs_natCast,Int.natAbs_neg] using Int.natAbs_dvd_natAbs.mpr z

end
end A366724.Twig
#print axioms A366724.Twig.congruent
#print axioms A366724.Twig.decompose
#print axioms A366724.Twig.intersect
end

/- TwigBoth -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {b c e f k m n r s u v : ℕ} {a h j x t y z : ℤ}

set_option exponentiation.threshold 2000 in
theorem large (p : 10^9990<b) (g : b^5<f^22) (y : f≤3*(r*s)) (z : s^25<b^4) :
    b<r^15 := by
  by_contra! k
  have u : r^75 ≤ b^5 := by
    rw [show 75=15*5 by decide,pow_mul]
    exact Nat.pow_le_pow_left k _
  have v : s^75 ≤ b^12 := by
    rw [show 75=25*3 by decide,pow_mul,show 12=4*3 by decide,pow_mul b]
    exact Nat.pow_le_pow_left z.le _
  have w : f^75 ≤ 3^75*b^17 := by
    have a := Nat.pow_le_pow_left y 75
    rw [mul_pow,mul_pow] at a
    exact a.trans (Nat.mul_le_mul_left _ (by rw [show 17=5+12 by decide,pow_add];exact Nat.mul_le_mul u v))
  have x := Nat.pow_lt_pow_left g (by decide : 75≠0)
  rw [← pow_mul,← pow_mul,Nat.mul_comm 22 75,pow_mul f] at x
  have h := x.trans_le (Nat.pow_le_pow_left w 22)
  rw [mul_pow,← pow_mul,← pow_mul] at h
  have t : 3^1650 < b := lt_trans (by decide +kernel : (3:ℕ)^1650<10^9990) p
  exact h.not_ge (by
    rw [show 5*75=1+17*22 by decide,pow_add,pow_one]
    exact Nat.mul_le_mul_right _ t.le)

def Broad (b r : ℕ) := b<r^15 ∧ r^25<b^4

def Both (b c r : ℕ) (t j : ℤ) :=
  Broad b (branch b c r t j) ∧ Broad b (branch b c r t (-j)) ∧
  (branch b c r t j).gcd (branch b c r t (-j)) ∣ (2*t).natAbs

theorem both {B : ℤ} {u : Data} (p : 10^9990<b) (bc : b≤c) (cb : c≤2*b)
    (l : Meets r h t) (s : u.small) (ok : check B r h t 16 101 u)
    (e : Curve b c) (g : G b c=h*j^2) (g₀ : G 0 (-r)=h*t^2)
    (h₁ : b^5<(b.gcd (c+r))^22) : Both b c r t j := by
  have bp : 0<b := lt_trans (by positivity) p
  have f (k : ℤ) : 0 < branch b c r t k :=
    Nat.gcd_pos_of_pos_left _ (Nat.gcd_pos_of_pos_left _ bp)
  have h₂ := upper p bc cb l s ok e g
  have h₃ := upper (j:= -j) p bc cb l s ok e (by rwa [neg_sq])
  have a : h.natAbs≤3 := by have := l.1;have := l.2.1;omega
  have y : b.gcd (c+r) ≤ 3*(branch b c r t j*branch b c r t (-j)) :=
    (Nat.le_of_dvd (mul_pos (show 0<h.natAbs by have := l.1;omega) (mul_pos (f j) (f (-j))))
      (decompose g₀ g)).trans (Nat.mul_le_mul_right _ a)
  refine ⟨⟨large p h₁ y h₃,h₂⟩,⟨large p h₁ ?_ h₂,h₃⟩,intersect b c r t j⟩
  rwa [mul_comm (branch b c r t (-j))]

end
end A366724.Twig
#print axioms A366724.Twig.large
#print axioms A366724.Twig.both
end
