import IlexMatrix

/- IlexSeries -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {n m i : ℕ}

def Root (n : ℕ) (f : K[X]) := f.coeff 0=1 ∧ X^n ∣ f^4-(1+8*X)

def next (f : ℤ[X]) := X-3*f^2-4*f^3-2*f^4

theorem build (n : ℕ) : ∃ f : ℤ[X], X ∣ f ∧ X^n ∣ next f-f := by
  induction n with
  | zero => exact ⟨0,dvd_zero _,by rw [pow_zero];apply one_dvd⟩
  | succ n ih =>
    obtain ⟨f,h,g⟩ := ih
    have a : X ∣ next f := by
      rw [X_dvd_iff,coeff_zero_eq_eval_zero] at h ⊢
      simp [next,h]
    let t := -3*(next f+f)-4*(next f^2+next f*f+f^2)-2*(next f^3+next f^2*f+next f*f^2+f^3)
    have k : X ∣ t := by
      obtain ⟨x,l⟩ := h
      obtain ⟨y,u⟩ := a
      unfold t;rw [u,l]
      simp only [X_dvd_iff,coeff_zero_eq_eval_zero,eval_sub,eval_mul,eval_neg,
        eval_add,eval_X,eval_pow,zero_mul,zero_pow (by decide : 2≠0),zero_pow (by decide : 3≠0)]
      ring
    refine ⟨_,a,?_⟩
    rw [pow_succ,show next (next f)-next f=(next f-f)*t by unfold t next;ring]
    exact mul_dvd_mul g k

theorem existsRoot (n : ℕ) : ∃ f : ℤ[X], Root n f := by
  obtain ⟨f,h,g⟩ := build n
  refine ⟨1+2*f,?_,?_⟩
  · rw [X_dvd_iff,coeff_zero_eq_eval_zero] at h
    simp [coeff_zero_eq_eval_zero,h]
  rw [show (1+2*f)^4-(1+8*X)= -8*(next f-f) by unfold next;ring]
  exact dvd_mul_of_dvd_right g _

theorem Root.map {R : Type} [CommRing R] (h : Root n f) (ρ : K →+* R) :
    Root n (Polynomial.map ρ f) := by
  obtain ⟨a,b⟩ := h
  constructor
  · rw [coeff_map,a,map_one]
  obtain ⟨w,g⟩ := b
  refine ⟨Polynomial.map ρ w,?_⟩
  have e := congrArg (Polynomial.map ρ) g
  simpa only [Polynomial.map_sub,Polynomial.map_pow,Polynomial.map_add,Polynomial.map_mul,
    Polynomial.map_X,Polynomial.map_one,Polynomial.map_ofNat] using e

theorem reduce_factor [IsDomain K] (h : f.coeff 0≠0) (q : X^n∣f*g) : X^n∣g := by
  induction n generalizing g with
  | zero => rw [pow_zero];apply one_dvd
  | succ n ih =>
    have a : X∣f*g := dvd_trans (dvd_pow_self _ (by omega)) q
    rw [X_dvd_iff,coeff_zero_eq_eval_zero,eval_mul,← coeff_zero_eq_eval_zero,← coeff_zero_eq_eval_zero] at a
    obtain ⟨w,rfl⟩ := X_dvd_iff.mpr ((mul_eq_zero.mp a).resolve_left h)
    rw [pow_succ',mul_left_comm] at q
    obtain ⟨u,e⟩ := q
    rw [mul_assoc] at e
    have t := ih (g:=w) ⟨u,mul_left_cancel₀ X_ne_zero e⟩
    rw [pow_succ']
    exact mul_dvd_mul (dvd_refl _) t

theorem unique [IsDomain K] (a : (4:K)≠0) (p : Root n f) (q : Root n g) :
    X^n∣f-g := by
  have t : X^n∣f^4-g^4 := by
    simpa only [sub_sub_sub_cancel_right] using dvd_sub p.2 q.2
  apply reduce_factor (f:=(f+g)*(f^2+g^2))
  · rw [coeff_zero_eq_eval_zero]
    have i := p.1
    have j := q.1
    rw [coeff_zero_eq_eval_zero] at i j
    rw [eval_mul,eval_add,eval_add,eval_pow,eval_pow,i,j,show (1+1:K)*(1^2+1^2)=4 by ring]
    exact a
  rw [show (f+g)*(f^2+g^2)*(f-g)=f^4-g^4 by ring]
  exact t

end
end A366724.Ilex
#print axioms A366724.Ilex.build
#print axioms A366724.Ilex.existsRoot
#print axioms A366724.Ilex.Root.map
#print axioms A366724.Ilex.reduce_factor
#print axioms A366724.Ilex.unique
end

/- IlexRay -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {x y : K} {p n m i k : ℕ} {w : Bool}

def ray (f : K[X]) (x : K) := f.comp (C x*X)
def twist (w : Bool) (f : K[X]) := if w then X*derivative f else f
def fibre (w : Bool) (f : K[X]) (x y : K) := ray f x*twist w (ray f y)
def powRow (n : ℕ) (x : K) := (1+C x*X)^n

theorem ray_coeff (f : K[X]) (x : K) (n : ℕ) :
    (ray f x).coeff n=f.coeff n*x^n := comp_C_mul_X_coeff

theorem twist_coeff (w : Bool) (f : K[X]) (n : ℕ) :
    (twist w f).coeff n=(if w then (n:K) else 1)*f.coeff n := by
  cases w <;> simp [twist,coeff_xd]

theorem dist_coeff (w : Bool) (f : K[X]) (x y : K) (n : ℕ) :
    (fibre w f x y).coeff n =
    ∑ r ∈ range (n+1), f.coeff r*x^r *
      ((if w then ((n-r:ℕ):K) else 1)*(f.coeff (n-r)*y^(n-r))) := by
  rw [fibre,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j ↦ (ray f x).coeff i*(twist w (ray f y)).coeff j)]
  simp only [twist_coeff,ray_coeff]

theorem fibre_eq (w : Bool) (x y : K) (h : X^n ∣ f-g) (k : i < n) :
    (fibre w f x y).coeff i=(fibre w g x y).coeff i := by
  have b (j : ℕ) (l : j < n) : f.coeff j=g.coeff j := by
    have := X_pow_dvd_iff.mp h j l
    rwa [coeff_sub,sub_eq_zero] at this
  rw [dist_coeff,dist_coeff]
  apply sum_congr rfl
  intro j r
  have := mem_range.mp r
  rw [b j (by omega),b (i-j) (by omega)]

theorem low_binom (n i : ℕ) (x : K) :
    (powRow n x).coeff i=(n.choose i:K)*x^i := by
  rw [show powRow n x=ray ((1+X)^n) x by
    rw [powRow,ray,pow_comp,add_comp,one_comp,X_comp]]
  rw [ray_coeff,coeff_one_add_X_pow]

theorem binom_prod (a n : ℕ) (x y : K) (w : Bool) :
    (powRow a x*twist w (powRow a y)).coeff n=form w a n x y := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j ↦ (powRow a x).coeff i*(twist w (powRow a y)).coeff j)]
  apply Finset.sum_congr rfl
  intro i _
  rw [twist_coeff,low_binom,low_binom]
  cases w <;> simp only [price,term,if_true,Bool.false_eq_true,if_false,Nat.cast_mul] <;> ring

theorem twist_product (w : Bool) (f g : K[X]) (h : derivative g=0) :
    twist w (f*g)=twist w f*g := by
  cases w
  · rfl
  simp only [twist,if_true,derivative_mul,h,mul_zero,add_zero,mul_assoc]

end
end A366724.Ilex
#print axioms A366724.Ilex.dist_coeff
#print axioms A366724.Ilex.fibre_eq
#print axioms A366724.Ilex.low_binom
#print axioms A366724.Ilex.binom_prod
#print axioms A366724.Ilex.twist_product
end

/- IlexFrob -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {x y : ZMod p} {f : (ZMod p)[X]} {w : Bool}

def expo (p m : ℕ) := 3*m+1+p*(3*m)

def lead (p m : ℕ) := (1+8*(X:(ZMod p)[X]))^(expo p m)

omit hp in
theorem match_exp (e : p=4*m+1) : expo p m*4=1+p^2*3 := by
  unfold expo
  rw [e]
  ring

theorem frob (e : p=4*m+1) : Root (p*m) (lead p m) := by
  constructor
  · simp [lead,coeff_zero_eq_eval_zero]
  rw [lead,← pow_mul,match_exp e,pow_add,pow_one,pow_mul _ (p^2) 3,
    add_pow_char_pow _ _ p 2,one_pow,mul_pow]
  let t := (8:(ZMod p)[X])^(p^2)*X^(p^2)
  have a : X^(p*m) ∣ t := dvd_mul_of_dvd_right
    (pow_dvd_pow _ (by rw [pow_two];exact Nat.mul_le_mul_left _ (by omega : m ≤ p))) _
  have b : X^(p*m) ∣ (1+t)^3-1 := by
    rw [show (1+t)^3-1=t*(3+3*t+t^2) by ring]
    exact dvd_mul_of_dvd_left a _
  simpa only [mul_sub,mul_one] using dvd_mul_of_dvd_right b (1+8*X)

theorem agree (e : p=4*m+1) (h : Root (p*m) f) : X^(p*m)∣f-lead p m := by
  have a : 1≤m := prime_size e
  exact unique (by exact_mod_cast cast_ne (by decide) (show 4 < p by omega)) h (frob e)

theorem shift_pow (a : ℕ) (x : ZMod p) :
    (powRow a x)^p=expand (ZMod p) p (powRow a x) := by
  rw [powRow,map_pow,map_add,map_one,map_mul,expand_C,expand_X,← pow_mul,
    Nat.mul_comm,pow_mul,add_pow_char _ _ p,one_pow,mul_pow,← C_pow,ZMod.pow_card]

theorem separate_ray (m : ℕ) (x : ZMod p) :
    ray (lead p m) x=powRow (3*m+1) (8*x)*expand (ZMod p) p (powRow (3*m) (8*x)) := by
  rw [lead,ray,pow_comp,add_comp,one_comp,mul_comp,X_comp,show ((8:(ZMod p)[X])).comp
    (C x*X)=8 by rw [show (8:(ZMod p)[X])=C 8 by rw [map_ofNat],C_comp]]
  rw [← shift_pow,powRow,powRow,expo,pow_add,Nat.mul_comm p,pow_mul,
    show C (8*x)=8*C x by rw [map_mul,map_ofNat],mul_assoc]

theorem quiet (f : (ZMod p)[X]) : derivative (expand (ZMod p) p f)=0 := by
  rw [expand_eq_comp_X_pow,derivative_comp,derivative_pow,CharP.cast_eq_zero _ p,
    map_zero,zero_mul,zero_mul,zero_mul]

theorem fibre_split (m : ℕ) (x y : ZMod p) (w : Bool) :
    fibre w (lead p m) x y =
      (powRow (3*m+1) (8*x)*twist w (powRow (3*m+1) (8*y))) *
      expand (ZMod p) p (powRow (3*m) (8*x)*powRow (3*m) (8*y)) := by
  rw [fibre,separate_ray,separate_ray,twist_product _ _ _ (quiet _),map_mul]
  ring

end
end A366724.Ilex
#print axioms A366724.Ilex.frob
#print axioms A366724.Ilex.agree
#print axioms A366724.Ilex.shift_pow
#print axioms A366724.Ilex.separate_ray
#print axioms A366724.Ilex.quiet
#print axioms A366724.Ilex.fibre_split
end

/- IlexExpand -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {n m i : ℕ}
variable {j : ℕ}

def trunc (m : ℕ) (f : K[X]) := ∑ i ∈ range m, C (f.coeff i)*X^i

theorem trunc_mod (m : ℕ) (f : K[X]) : X^m ∣ f-trunc m f := by
  rw [X_pow_dvd_iff]
  intro i t
  rw [coeff_sub,trunc,finsetSum_coeff]
  simp [t]

theorem low_expand (f g : K[X]) (p : ℕ) (h : i < p*m) :
    (f*expand K p g).coeff i=(f*expand K p (trunc m g)).coeff i := by
  have t : X^(p*m) ∣ f*expand K p g-f*expand K p (trunc m g) := by
    rw [← mul_sub,← map_sub]
    apply dvd_mul_of_dvd_right
    obtain ⟨q,k⟩ := trunc_mod m g
    rw [k,map_mul,map_pow,expand_X,pow_mul]
    exact dvd_mul_right _ _
  have := X_pow_dvd_iff.mp t i h
  rwa [coeff_sub,sub_eq_zero] at this

theorem shift (c : ℕ → K) (f : K[X]) (y : K) (u : n ≤ m) :
    ∑ k ∈ range m, c k*(f*(C y*X^n)).coeff k =
      ∑ i ∈ range (m-n), c (i+n)*(f.coeff i*y) := by
  rw [← Finset.sum_range_add_sum_Ico _ u,Finset.sum_Ico_eq_sum_range]
  have e : ∑ k ∈ range n, c k*(f*(C y*X^n)).coeff k=0 := by
    apply sum_eq_zero
    intro k h
    rw [← mul_assoc,coeff_mul_X_pow',if_neg (not_le.mpr (mem_range.mp h)),mul_zero]
  rw [e,zero_add]
  apply Finset.sum_congr rfl
  intro i _
  rw [← mul_assoc,Nat.add_comm n i,coeff_mul_X_pow,coeff_mul_C]

theorem collect (p m : ℕ) (c : ℕ → K) (f g : K[X]) :
    (∑ i ∈ range (p*m), c i*(f*expand K p g).coeff i)=
      ∑ j ∈ range m, ∑ i ∈ range (p*m-p*j), c (i+p*j)*(f.coeff i*g.coeff j) := by
  calc
    _ = ∑ i ∈ range (p*m), c i*(f*expand K p (trunc m g)).coeff i := by
      apply Finset.sum_congr rfl
      intro i h
      rw [low_expand f g p (mem_range.mp h)]
    _ = _ := by
      simp only [trunc,map_sum,map_mul,expand_C,map_pow,expand_X,← pow_mul,Finset.mul_sum,finsetSum_coeff]
      rw [sum_comm]
      apply Finset.sum_congr rfl
      intro j h
      exact shift c f (g.coeff j) (Nat.mul_le_mul_left p (mem_range.mp h).le)

end
end A366724.Ilex
#print axioms A366724.Ilex.trunc_mod
#print axioms A366724.Ilex.low_expand
#print axioms A366724.Ilex.shift
#print axioms A366724.Ilex.collect
end

/- IlexFibre -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {x y : ZMod p} {f : (ZMod p)[X]} {w : Bool}
variable {c : ℕ → ZMod p} {d : ZMod p}

def dot {K : Type} [CommRing K] (n : ℕ) (f : K[X]) (w : Bool)
    (c : ℕ → K) (d x y : K) :=
  (∑ i ∈ range n, c i*(fibre w f x y).coeff i) + d*extra w x y

theorem dot_eq (e : p=4*m+1) (h : Root (p*m) f)
    (c : ℕ → ZMod p) (d x y : ZMod p) (w : Bool) :
    dot (p*m) f w c d x y=grid p m w c (d/8^2) (8*x) (8*y) := by
  have a := prime_size e
  have two : (2:ZMod p) ≠ 0 := by
    exact_mod_cast cast_ne (by decide) (show 2 < p by omega)
  have r : (8:ZMod p)≠0 := by
    rw [show (8:ZMod p)=(2:ZMod p)^3 by ring];exact pow_ne_zero 3 two
  unfold dot grid
  congr 1
  · calc
      _ = ∑ i ∈ range (p*m), c i*(fibre w (lead p m) x y).coeff i := by
        apply sum_congr rfl
        intro i k
        rw [fibre_eq w x y (agree e h) (mem_range.mp k)]
      _ = _ := by
        rw [fibre_split,collect]
        apply sum_congr rfl
        intro j _
        apply sum_congr rfl
        intro i _
        rw [binom_prod,← binom_prod (3*m) j (8*x) (8*y) false]
        rfl
  rw [show extra w (8*x) (8*y)=8^2*extra w x y by cases w <;> simp [extra] <;> ring]
  rw [← mul_assoc,div_mul_cancel₀ _ (pow_ne_zero 2 r)]

theorem dot_free (e : p=4*m+1) (h : Root (p*m) f)
    (t : ∀ i, p*m ≤ i → c i=0)
    (v : ∀ w x y, dot (p*m) f w c d x y=0) :
    d=0 ∧ ∀ i < p*m, c i=0 := by
  have a := prime_size e
  have two : (2:ZMod p) ≠ 0 := by
    exact_mod_cast cast_ne (by decide) (show 2 < p by omega)
  have r : (8:ZMod p)≠0 := by
    rw [show (8:ZMod p)=(2:ZMod p)^3 by ring];exact pow_ne_zero 3 two
  have y : ∀ w x y, grid p m w c (d/8^2) x y=0 := by
    intro b x y
    have s := v b (x/8) (y/8)
    rwa [dot_eq e h,mul_div_cancel₀ _ r,mul_div_cancel₀ _ r] at s
  obtain ⟨a,b⟩ := grid_free e t y
  exact ⟨(div_eq_zero_iff.mp a).resolve_right (pow_ne_zero 2 r),b⟩

end
end A366724.Ilex
#print axioms A366724.Ilex.dot_eq
#print axioms A366724.Ilex.dot_free
end

/- IlexInteger -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K R : Type} [CommRing K] [CommRing R] {p n m i j k : ℕ}
variable {f : K[X]} {c : ℕ → K} {d x y : K} {w : Bool}

def splitY (f : K[X]) (n : ℕ) (x : K) : K[X] :=
  ∑ i ∈ range (n+1), C (f.coeff i*x^i*f.coeff (n-i))*X^(n-i)

def along (n : ℕ) (f : K[X]) (c : ℕ → K) (d x : K) : K[X] :=
  (∑ i ∈ range n, C (c i)*splitY f i x) + C d*(C x-X)^2

theorem ordinary (f : K[X]) (x y : K) (n : ℕ) :
    eval y (splitY f n x)=(fibre false f x y).coeff n := by
  rw [splitY,eval_finsetSum,dist_coeff]
  apply Finset.sum_congr rfl
  intro i _
  simp only [eval_mul,eval_C,eval_pow,eval_X,Bool.false_eq_true,if_false]
  ring

theorem y_times (d y : K) (n : ℕ) :
    y*eval y (derivative (C d*X^n))= d*(n:K)*y^n := by
  rw [derivative_C_mul_X_pow,eval_mul,eval_pow,eval_X,eval_C]
  cases n with
  | zero => simp
  | succ n => rw [Nat.succ_sub_one,pow_succ];ring

theorem directional (f : K[X]) (x y : K) (n : ℕ) :
    y*eval y (derivative (splitY f n x))=(fibre true f x y).coeff n := by
  rw [splitY,derivative_sum,eval_finsetSum,Finset.mul_sum,dist_coeff]
  apply Finset.sum_congr rfl
  intro i _
  rw [y_times,if_pos rfl];ring

theorem start_eval (f : K[X]) (c : ℕ → K) (d x y : K) (n : ℕ) :
    eval y (along n f c d x)=dot n f false c d x y := by
  simp only [along,eval_add,eval_finsetSum,eval_mul,eval_C,ordinary,eval_pow,eval_sub,
    eval_X,dot,extra,Bool.false_eq_true,if_false]

theorem slope_eval (f : K[X]) (c : ℕ → K) (d x y : K) (n : ℕ) :
    y*eval y (derivative (along n f c d x))=dot n f true c d x y := by
  rw [along,derivative_add,derivative_sum,eval_add,mul_add,eval_finsetSum,Finset.mul_sum,dot]
  congr 1
  · apply Finset.sum_congr rfl
    intro i _
    rw [derivative_mul,derivative_C,zero_mul,zero_add,eval_mul,eval_C,← directional];ring
  simp only [derivative_mul,derivative_C,derivative_pow,map_sub,derivative_X,
    show 2-1=1 by decide,zero_mul,zero_add,eval_C,eval_mul,eval_sub,eval_pow,eval_X,eval_zero,eval_one,extra,if_true]
  push_cast;ring

theorem dot_map (ρ : K →+* R) :
    ρ (dot n f w c d x y)=dot n (f.map ρ) w (ρ ∘ c) (ρ d) (ρ x) (ρ y) := by
  cases w <;> simp only [dot,dist_coeff,Function.comp_apply,map_sum,map_mul,map_add,
    map_sub,map_pow,map_natCast,map_one,map_ofNat,map_neg,coeff_map,extra,if_true,
    Bool.false_eq_true,if_false]

end
end A366724.Ilex
#print axioms A366724.Ilex.ordinary
#print axioms A366724.Ilex.directional
#print axioms A366724.Ilex.start_eval
#print axioms A366724.Ilex.slope_eval
#print axioms A366724.Ilex.dot_map
end

/- IlexFirstOrder -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {f : ℤ[X]} {c : ℕ → ℤ} {d x y : ℤ}

theorem remainder (f : ℤ[X]) (x y : ℤ) :
    y^2 ∣ eval (x+y) f-eval x f-y*eval x (derivative f) := by
  induction f using Polynomial.induction_on with
  | C a => simp
  | add f g a b =>
    rw [derivative_add,eval_add,eval_add,eval_add]
    obtain ⟨u,j⟩ := a
    obtain ⟨v,k⟩ := b
    refine ⟨u+v,?_⟩
    linear_combination j+k
  | monomial n a h =>
    rw [pow_succ X n,← mul_assoc]
    generalize t : C a*X^n=F at h ⊢
    simp only [derivative_mul,derivative_X,eval_add,eval_mul,eval_one,eval_X]
    obtain ⟨r,e⟩ := h
    refine ⟨r*(x+y)+eval x (derivative F),?_⟩
    linear_combination (x+y)*e

def Covers (p m : ℕ) (f : ℤ[X]) (c : ℕ → ℤ) (d : ℤ) : Prop :=
    (∀ i, p*m ≤ i → c i=0) ∧
    ∀ i j : ℕ, i < 2*p → j < 2*p → dot (p*m) f false c d i j=0

theorem pair_lift (h : Covers p m f c d) (a : i < p) (b : j < p) (w : Bool) :
    (p:ℤ) ∣ dot (p*m) f w c d i j := by
  have v := h.2 i j (by omega) (by omega)
  cases w
  · rw [v];simp
  have u := h.2 i (j+p) (by omega) (by omega)
  rw [← start_eval] at v u
  rw [Nat.cast_add] at u
  have z := remainder (along (p*m) f c d i) j p
  rw [u,v,sub_self,zero_sub,dvd_neg,pow_two] at z
  obtain ⟨r,t⟩ := z
  rw [mul_assoc] at t
  have k := mul_left_cancel₀ (show (p:ℤ)≠0 by exact_mod_cast hp.out.ne_zero) t
  rw [← slope_eval,k]
  exact dvd_mul_of_dvd_right (dvd_mul_right _ _) _

theorem pull (h : Covers p m f c d) (w : Bool) (x y : ZMod p) :
    dot (p*m) (f.map (Int.castRingHom (ZMod p))) w
    ((Int.castRingHom (ZMod p)) ∘ c) (d:ZMod p) x y=0 := by
  let ρ := Int.castRingHom (ZMod p)
  have t : ρ (dot (p*m) f w c d (x.val:ℤ) (y.val:ℤ))=0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (pair_lift h x.val_lt y.val_lt w)
  rw [dot_map] at t
  simpa only [ρ,Int.coe_castRingHom,Int.cast_natCast,ZMod.natCast_zmod_val] using t

theorem strip (e : p=4*m+1) (g : Root (p*m) f) (h : Covers p m f c d) :
    (p:ℤ) ∣ d ∧ ∀ i, (p:ℤ) ∣ c i := by
  let ρ := Int.castRingHom (ZMod p)
  have z (i) (s : p*m ≤ i) : (ρ ∘ c) i=0 := by simp [h.1 i s]
  obtain ⟨a,b⟩ := dot_free e (g.map ρ) z (pull h)
  refine ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp a,?_⟩
  intro i
  by_cases l : i < p*m
  · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (b i l)
  rw [h.1 i (by omega)]
  exact dvd_zero _

end
end A366724.Ilex
#print axioms A366724.Ilex.remainder
#print axioms A366724.Ilex.pair_lift
#print axioms A366724.Ilex.pull
#print axioms A366724.Ilex.strip
end

/- IlexIntegral -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {f : ℤ[X]} {c : ℕ → ℤ} {d x y : ℤ}

omit hp in
theorem cancel (r : ℤ) (l : r≠0) (h : Covers p m f (fun i ↦ r*c i) (r*d)) :
    Covers p m f c d := by
  refine ⟨fun i t ↦ (mul_eq_zero.mp (h.1 i t)).resolve_left l,?_⟩
  intro i j t u
  have q := h.2 i j t u
  unfold dot at q ⊢
  apply mul_left_cancel₀ l
  rw [mul_add,Finset.mul_sum,mul_zero]
  simpa only [mul_assoc] using q

theorem divide (e : p=4*m+1) (g : Root (p*m) f) (h : Covers p m f c d) :
    d=0 := by
  generalize b₀ : d.natAbs=N
  induction N using Nat.strong_induction_on generalizing c d with
  | h N ih =>
  by_contra b
  obtain ⟨⟨k,l⟩,j⟩ := strip e g h
  choose u v using j
  have t : c=fun i ↦ (p:ℤ)*u i := funext v
  rw [t,l] at h
  have a := cancel _ (by exact_mod_cast hp.out.ne_zero : (p:ℤ)≠0) h
  have y : k.natAbs < d.natAbs := by
    have x : k≠0 := by intro i;rw [i,mul_zero] at l;exact b l
    rw [l,Int.natAbs_mul,Int.natAbs_natCast]
    exact lt_mul_of_one_lt_left (Int.natAbs_pos.mpr x) hp.out.one_lt
  have q := ih k.natAbs (by omega) a rfl
  rw [q,mul_zero] at l
  exact b l

abbrev block (p : ℕ) := Fin (2*p) × Fin (2*p)

def signal (f : ℤ[X]) (i : ℕ) (s : block p) :=
  (fibre false f s.1.val s.2.val).coeff i

def cost (s : block p) : ℤ := ((s.1.val:ℤ)-s.2.val)^2

theorem no_relation (e : p=4*m+1) (g : Root (p*m) f)
    (a : ∀ s : block p, (∑ i ∈ range (p*m), c i*signal f i s)+d*cost s=0) : d=0 := by
  let z := fun i : ℕ ↦ if i < p*m then c i else (0:ℤ)
  apply divide e g (c:=z)
  constructor
  · intro i t;exact if_neg (not_lt.mpr t)
  intro i j b l
  unfold dot
  have h := a (⟨i,b⟩,⟨j,l⟩)
  convert h using 2
  apply Finset.sum_congr rfl
  intro k t
  rw [show z k=c k from if_pos (mem_range.mp t)]
  rfl
  rfl

end
end A366724.Ilex
#print axioms A366724.Ilex.cancel
#print axioms A366724.Ilex.divide
#print axioms A366724.Ilex.no_relation
end

/- IlexClear -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {ι : Type} [Fintype ι] {p n m : ℕ} {f : ℤ[X]}

theorem clear (a : ι → ℚ) : ∃ (D : ℕ) (w : ι → ℤ), 0 < D ∧
    ∀ i, a i*(D:ℚ)=(w i:ℚ) := by
  let D := ∏ i, (a i).den
  have pos : 0 < D := Finset.prod_pos (fun i _ ↦ (a i).den_pos)
  have l (i : ι) : ∃ z : ℤ, a i*(D:ℚ)=(z:ℚ) := by
    have h : (a i).den ∣ D := Finset.dvd_prod_of_mem _ (mem_univ i)
    obtain ⟨r,e⟩ := h
    refine ⟨(a i).num*r,?_⟩
    rw [e,Nat.cast_mul,← mul_assoc,Rat.mul_den_eq_num]
    push_cast;rfl
  choose w h using l
  exact ⟨D,w,pos,h⟩

def rational (v : ι → ℤ) (i : ι) : ℚ := v i

theorem outside [hp : Fact p.Prime] (e : p=4*m+1) (g : Root (p*m) f) :
    rational (cost (p:=p)) ∉ Submodule.span ℚ (Set.range
      (fun i : Fin (p*m) ↦ rational (signal (p:=p) f i.val))) := by
  intro t
  obtain ⟨b,h⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp t
  obtain ⟨D,w,k,s⟩ := clear b
  let c (i : ℕ) : ℤ := if z : i < p*m then w ⟨i,z⟩ else 0
  have a (u : block p) : (∑ i ∈ range (p*m), c i*signal f i u)+(-(D:ℤ))*cost u=0 := by
    have l := congrFun h u
    rw [Fintype.sum_apply] at l
    have r : (∑ i : Fin (p*m), (w i:ℚ)*(signal f i.val u:ℚ))=(D:ℚ)*(cost u:ℚ) := by
      calc
        _ = (D:ℚ)*∑ i : Fin (p*m), b i*(signal f i.val u:ℚ) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro i _
          rw [← s];ring
        _ = _ := congrArg (fun z : ℚ ↦ D*z) l
    have z : (∑ i : Fin (p*m), c i.val*signal f i.val u)=(D:ℤ)*cost u := by
      simp only [c,dif_pos (Fin.isLt _),Fin.eta]
      exact_mod_cast r
    rw [← Fin.sum_univ_eq_sum_range (fun i ↦ c i*signal f i u),z];ring
  have y := no_relation e g a
  omega

theorem basis_form [DecidableEq ι] (L : (ι → ℚ) →ₗ[ℚ] ℚ) (v : ι → ℤ) :
    ∑ i, L (Pi.single i 1)*(v i:ℚ)=L (rational v) := by
  have k : ∑ i : ι, (v i:ℚ) • (Pi.single i 1 : ι → ℚ)=rational v := by
    funext j
    rw [Fintype.sum_apply,Finset.sum_eq_single j]
    · simp [rational]
    · intro i _ t; simp [Pi.single_eq_of_ne (Ne.symm t)]
    simp
  have r := congrArg L k
  rw [map_sum] at r
  simpa only [map_smul,smul_eq_mul,mul_comm] using r

end
end A366724.Ilex
#print axioms A366724.Ilex.clear
#print axioms A366724.Ilex.outside
#print axioms A366724.Ilex.basis_form
end

/- IlexWeights -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {ι : Type} [Fintype ι] {p n m : ℕ} {f : ℤ[X]}

theorem separator [DecidableEq ι] (L : (ι → ℚ) →ₗ[ℚ] ℚ) (a : ι → ℤ)
    (h : L (rational a)≠0) :
    ∃ w : ι → ℤ, 0 < ∑ i, w i*a i ∧
      ∀ v : ι → ℤ, L (rational v)=0 → ∑ i, w i*v i=0 := by
  obtain ⟨D,w,k,s⟩ := clear (fun i ↦ L (Pi.single i 1)/L (rational a))
  have e (v : ι → ℤ) : ∑ i, (w i:ℚ)*(v i:ℚ)=
      L (rational v)*(D/L (rational a)) := by
    rw [← basis_form,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [← s];ring
  refine ⟨w,?_,?_⟩
  · have u := e a
    rw [mul_div_cancel₀ _ h] at u
    have l : ∑ i, w i*a i=(D:ℤ) := by exact_mod_cast u
    omega
  intro v r
  have t := e v
  rw [r,zero_mul] at t
  exact_mod_cast t

theorem weights [Fact p.Prime] (e : p=4*m+1) (g : Root (p*m) f) :
    ∃ w : block p → ℤ, 0 < ∑ s, w s*cost s ∧
      ∀ i < p*m, ∑ s, w s*signal f i s=0 := by
  obtain ⟨L,v,t⟩ := Submodule.exists_le_ker_of_notMem (outside e g)
  obtain ⟨w,a,h⟩ := separator L cost v
  refine ⟨w,a,?_⟩
  intro i b
  exact h _ (LinearMap.mem_ker.mp (t (Submodule.subset_span
    (show rational (signal (p:=p) f i) ∈ Set.range
      (fun j : Fin (p*m) ↦ rational (signal (p:=p) f j.val)) from ⟨⟨i,b⟩,rfl⟩))))

theorem integer_forms [Fact p.Prime] (e : p=4*m+1) :
    ∃ f : ℤ[X], ∃ w : block p → ℤ, Root (p*m) f ∧ 0 < ∑ s, w s*cost s ∧
      ∀ i < p*m, ∑ s, w s*signal f i s=0 := by
  obtain ⟨f,a⟩ := existsRoot (p*m)
  obtain ⟨w,y,z⟩ := weights e a
  exact ⟨f,w,a,y,z⟩

end
end A366724.Ilex
#print axioms A366724.Ilex.separator
#print axioms A366724.Ilex.weights
#print axioms A366724.Ilex.integer_forms
end
