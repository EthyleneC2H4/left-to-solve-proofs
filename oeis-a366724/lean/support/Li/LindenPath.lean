import RheaLink
import RheaTail
import Mathlib.Tactic.GCongr

/- LindenStart -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

def aligned (x y k l : ℕ) :=
  core k^2 * (stamp y:ℤ)=core l^2 * (stamp x:ℤ)

theorem spread (h : 2 ≤ v) (p : Cross.located v x k) :
    1 ≤ Elmwood.offset x k ∧ Elmwood.offset x k ≤ 24*((v:ℤ)+1)^2*k := by
  obtain ⟨a,b⟩ := Elmwood.fee h p
  have f : Elmwood.offset x k ≠ 0 := by
    obtain ⟨t,g⟩ := parity k
    unfold Elmwood.offset stamp
    rw [g]
    push_cast
    ring_nf
    omega
  have d : (err v:ℤ) ≤ 24*((v:ℤ)+1)^2 := by
    unfold err;push_cast
    nlinarith only [show (2:ℤ) ≤ v by omega]
  exact ⟨by omega,b.trans (mul_le_mul_of_nonneg_right d (by positivity))⟩

theorem tall (h : (start v:ℤ) ≤ (v+1:ℤ)*center l) :
    3*((v:ℤ)+1)^2 < l ∧ 7 ≤ l ∧ v<l := by
  have y : 116*((v:ℤ)+1)^2 < center l := by
    apply lt_of_mul_lt_mul_left _ (show (0:ℤ) ≤ v+1 by positivity)
    linarith only [start_enough v,h]
  unfold center at y
  have u := Int.natCast_nonneg v
  constructor
  · linarith only [y,u,sq_nonneg (v:ℤ)]
  refine ⟨?_,?_⟩
  · have q : (7:ℤ)≤l := by linarith only [y,u,sq_nonneg (v:ℤ)]
    exact_mod_cast q
  have q : (v:ℤ)<l := by linarith only [y,u,sq_nonneg (v:ℤ)]
  exact_mod_cast q

theorem first_beyond (h : 2 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (u : (start v:ℤ) ≤ (v+1:ℤ)*center l) (f : aligned x y k l) : v<k := by
  obtain ⟨z,d,_⟩ := tall u
  by_contra! b
  have l₀ : (0:ℤ)<l := by omega
  have t : |core k| ≤ ((v:ℤ)+1)^2 := by
    unfold core
    rw [abs_le]
    have a : (k:ℤ) ≤ v := by omega
    have s : (2:ℤ) ≤ v := by omega
    constructor <;> nlinarith only [a,s,Int.natCast_nonneg k]
  have i : Elmwood.offset x k*core l^2=Elmwood.offset y l*core k^2 := by
    unfold Elmwood.offset
    unfold aligned at f
    linear_combination -f
  have m : (l:ℤ)^2 ≤ core l := by unfold core;omega
  have r : (l:ℤ)^4 ≤ 24*((v:ℤ)+1)^2*l*(((v:ℤ)+1)^2)^2 := by
    calc
      _ ≤ core l^2 := by rw [show (l:ℤ)^4=(l^2:ℤ)^2 by ring];gcongr
      _ ≤ Elmwood.offset x k*core l^2 := le_mul_of_one_le_left (sq_nonneg _) (spread h p).1
      _ = _ := i
      _ ≤ _ := mul_le_mul (spread h q).2 (by simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) t 2) (sq_nonneg _) (by positivity)
  have g := pow_lt_pow_left₀ z (by positivity) (by decide : 3≠0)
  linarith only [r,mul_lt_mul_of_pos_right g l₀,show 0≤((v:ℤ)+1)^6*l by positivity]

end
end A366724.Linden
#print axioms A366724.Linden.spread
#print axioms A366724.Linden.tall
#print axioms A366724.Linden.first_beyond
end

/- LindenSplit -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

theorem extract_slopes {a b : ℕ} (u : 0<a) (v : a<b) :
    ∃ r s, 0<s ∧ s<r ∧ Nat.Coprime r s ∧ r*a=s*b := by
  let d := Nat.gcd b a
  have g : 0<d := Nat.gcd_pos_of_pos_left _ (u.trans v)
  have c : b/d*d=b := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have f : a/d*d=a := Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  have p : 0<a/d := Nat.pos_of_ne_zero (by intro e;rw [e,zero_mul] at f;omega)
  refine ⟨b/d,a/d,p,lt_of_mul_lt_mul_right ?_ (Nat.zero_le d),?_,?_⟩
  · rwa [f,c]
  · exact Nat.coprime_div_gcd_div_gcd g
  calc
    _ = b/d*(a/d*d) := by rw [f]
    _ = a/d*(b/d*d) := by ring
    _ = _ := by rw [c]

theorem ratio (p : v<k) (q : v<l) (h : 2 ≤ v)
    (xy : x<y) (f : aligned x y k l) :
    ∃ r s : ℕ, 0<s ∧ s<r ∧ r.Coprime s ∧
      (r:ℤ)*core k=s*core l ∧ (r:ℤ)^2*(stamp x:ℤ)=(s:ℤ)^2*stamp y := by
  have a := Spire.pos (by omega : 3 ≤ k)
  have b := Spire.pos (by omega : 3 ≤ l)
  have i : stamp x<stamp y := by unfold stamp;omega
  have j : core k < core l := by
    by_contra! t
    have d := mul_lt_mul_of_pos_left (show (stamp x:ℤ)<stamp y by omega) (sq_pos_of_pos b)
    have z := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ b.le t 2)
      (Int.natCast_nonneg (stamp y))
    unfold aligned at f
    linarith only [d,z,f]
  obtain ⟨r,s,m,u,c,z⟩ := extract_slopes (show 0 < (core k).toNat by omega)
    (show (core k).toNat < (core l).toNat by omega)
  have w : (r:ℤ)*core k=s*core l := by
    have v := Int.ofNat_inj.mpr z
    rwa [Nat.cast_mul,Nat.cast_mul,Int.toNat_of_nonneg a.le,Int.toNat_of_nonneg b.le] at v
  refine ⟨r,s,m,u,c,w,?_⟩
  apply mul_right_cancel₀ (show core k^2≠0 by positivity)
  unfold aligned at f
  linear_combination (stamp x:ℤ)*((r:ℤ)*core k+s*core l)*w-(s:ℤ)^2*f

end
end A366724.Linden
#print axioms A366724.Linden.extract_slopes
#print axioms A366724.Linden.ratio
end

/- LindenSep -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

theorem late_gap (h : 197 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (sp : 0<s) (t : s<r) (cop : r.Coprime s)
    (e : (r:ℤ)^2*(stamp x:ℤ)=(s:ℤ)^2*stamp y)
    (u : (r:ℤ)*core k=s*core l)
    (g : (start v:ℤ) ≤ (v+1:ℤ)*center l) : False := by
  have cc : IsCoprime (r:ℤ) (s:ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
    exact cop
  have w := Dell.fixed (by omega) p q (by omega : (0:ℤ)<s) (by omega : (s:ℤ)<r) cc e u
  have a : (start v:ℤ) ≤ Dell.ceiling v :=
    g.trans (mul_le_mul_of_nonneg_left w (by positivity))
  have z : 5^v ≤ start v^2 := by
    have m : 5^v ≤ (5^((v+1)/2))^2 := by
      rw [← pow_mul]
      exact pow_le_pow_right₀ (by decide) (by omega)
    exact m.trans (Nat.pow_le_pow_left (le_max_right _ _) _)
  exact (Dell.beats h).not_ge ((show (5:ℤ)^v ≤ (start v:ℤ)^2 by exact_mod_cast z).trans
    (pow_le_pow_left₀ (Int.natCast_nonneg _) a 2))

theorem apart (a : Rhea.Tested v) (h : 2 ≤ v) (p : Cross.located v x k)
    (q : Cross.located v y l) (xy : x<y)
    (g : (start v:ℤ) ≤ (v+1:ℤ)*center l) : ¬aligned x y k l := by
  intro f
  have j := first_beyond h p q g f
  have k₀ := (tall g).2.2
  obtain ⟨r,s,sp,t,cop,u,e⟩ := ratio j k₀ h xy f
  by_cases w : 197 ≤ v
  · exact late_gap w p q sp t cop e u g
  obtain ⟨U,b,i⟩ := Linn.original h p j
  obtain ⟨V,c,z⟩ := Linn.original h q k₀
  have v₀ : (r:ℤ)^2*(U.a*center k+U.b)=(s:ℤ)^2*(V.a*center l+V.b) := by
    rw [← i,← z]
    unfold Elmwood.offset
    linear_combination e-((r:ℤ)*core k+s*core l)*u
  have cc : IsCoprime (r:ℤ) (s:ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
    exact cop
  obtain ⟨p₀,p₁⟩ := Linn.divisor c.slot.positive (Elmwood.center_eq l) cc u v₀
  obtain ⟨q₀,q₁⟩ := Linn.divisor b.slot.positive (Elmwood.center_eq k) cc.symm u.symm v₀.symm
  have u₀ : (r:ℤ)*(center k^2-29)=s*(center l^2-29) := by
    rw [Elmwood.center_eq,Elmwood.center_eq,add_sub_cancel_right,add_sub_cancel_right]
    linear_combination 4*u
  have b₀ : (s:ℤ)*center l ≤ r*center k := by
    have t₁ : (s:ℤ)<r := by omega
    have t₂ : (0:ℤ)<r := by omega
    have a₀ : 0<center k := by unfold center;omega
    apply le_of_pow_le_pow_left₀ (by decide : 2≠0) (by positivity)
    linarith only [congrArg (fun y : ℤ ↦ (r:ℤ)*y) u₀,
      mul_le_mul_of_nonneg_right t₁.le (show 0 ≤ (s:ℤ)*center l^2 by positivity),
      mul_le_mul_of_nonneg_left t₁.le t₂.le]
  rcases a with a|a|a
  · exact Linn.forbidden a b c (by unfold center;omega) g sp t cop q₁ p₁ q₀ p₀ b₀ u₀ v₀
  · exact Rhea.excludes a (by omega) b c (by unfold center;omega) g sp t cop q₁ p₁ q₀ p₀ b₀ u₀ v₀
  exact w a

end
end A366724.Linden
#print axioms A366724.Linden.late_gap
#print axioms A366724.Linden.apart
end

/- LindenCost -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

def price (v : ℕ) := 2*err v+1

theorem small : ∀ v : Fin 19, 2 ≤ v.val →
    (v.val+1)^7*price v.val^4 ≤ start v.val^4 ∧
    (v.val+1)*(4*(v.val+1)*price v.val)^4 ≤ start v.val^4 := by decide +kernel

theorem cost (h : 2 ≤ v) (f : start v ≤ K) :
    (v+1)^7*price v^4 ≤ K^4 ∧ (v+1)*(4*(v+1)*price v)^4 ≤ K^4 := by
  by_cases l : v < 19
  · have g := small ⟨v,l⟩ h
    have t := Nat.pow_le_pow_left f 4
    exact ⟨g.1.trans t,g.2.trans t⟩
  have g : 19 ≤ v := by omega
  have q : price v ≤ 25*(v+1)^2 := by unfold price err;nlinarith
  have k : 25^4*(v+1)^15 ≤ 25^v := by
    clear h f q l
    induction v,g using Nat.le_induction with
    | base => decide
    | succ v hv ih =>
      have t₀ : 20*(v+1+1) ≤ 21*(v+1) := by omega
      have m := Nat.pow_le_pow_left t₀ 15
      rw [mul_pow,mul_pow] at m
      have b : (v+1+1)^15 ≤ 25*(v+1)^15 := by
        apply Nat.le_of_mul_le_mul_left _ (show 0 < 20^15 by decide)
        rw [← mul_assoc]
        exact m.trans (Nat.mul_le_mul_right _ (by decide))
      rw [pow_succ 25 v]
      linarith only [ih,b]
  have a : 5^v ≤ K^2 := by
    have w : 5^((v+1)/2) ≤ K := le_trans (le_max_right _ _) f
    apply le_trans _ (Nat.pow_le_pow_left w 2)
    rw [← pow_mul]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have b : 25^v ≤ K^4 := by
    rw [show 25=5^2 by decide,← pow_mul,mul_comm, pow_mul,show K^4=(K^2)^2 by ring]
    exact Nat.pow_le_pow_left a 2
  have e : (v+1)^7*price v^4 ≤ K^4 := by
    apply le_trans _ (k.trans b)
    exact (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left q 4)).trans (le_of_eq (by ring))
  refine ⟨e,le_trans ?_ e⟩
  have c : 4^4 ≤ (v+1)^2 :=
    le_trans (by decide : 4^4 ≤ 20^2) (Nat.pow_le_pow_left (by omega) 2)
  linarith only [Nat.mul_le_mul_right ((v+1)^5*price v^4) c]

theorem upper (p : Cross.located v x k) : stamp x < (k+2)^4 := by
  have l : 2 ≤ k := by obtain ⟨y,l,_,_⟩ := p;exact l
  have a : Quartic.P (k+1) ≤ ((k:ℤ)+2)^4 := by
    rcases eq_or_lt_of_le l with c|c
    · subst k;decide
    exact (outer (by omega)).2
  unfold stamp
  exact_mod_cast (show 24*((x:ℤ)+1) < ((k:ℤ)+2)^4 from
    (Cross.enclosure p).2.trans_le a)

theorem lower (p : Cross.located v x k) (h : 3 ≤ k) : k^4 ≤ stamp x :=
  by unfold stamp;exact_mod_cast (outer h).1.trans (Cross.enclosure p).1

end
end A366724.Linden
#print axioms A366724.Linden.small
#print axioms A366724.Linden.cost
#print axioms A366724.Linden.upper
#print axioms A366724.Linden.lower
end

/- LindenBounds -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

def date (x m i : ℕ) := x+i*m+1

theorem base (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    start v ≤ u (v+1) := by
  obtain ⟨a,b,_⟩ := Vine.stages h hm p
  exact max_le (by omega) b

theorem scaled (p : Cross.path v x m u) (e : K=u (v+1)) (l : 3 ≤ K)
    (g : i ≤ v+1) :
    i*K^4 < (v+1)*(u i+2)^4 ∧ i*K^4 ≤ (v+1)*stamp (x+i*m) := by
  have b := lower (p (v+1) le_rfl) (by rwa [← e])
  rw [← e] at b
  have z := (Nat.mul_le_mul_left i b).trans
    (subscale (show i*(v+1) ≤ (v+1)*i by rw [Nat.mul_comm]) g x m)
  exact ⟨z.trans_lt (Nat.mul_lt_mul_of_pos_left (upper (p i g)) (by omega)),z⟩

theorem charge (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*date x m i=s^2*date x m j) :
    let K := u (v+1)
    j*s^2*K^4 < (v+1)*r^6*price v^4 ∧ i*K^4 < (v+1)*r^4*price v^4 := by
  intro K
  have a : 3 ≤ K := le_trans (le_trans (by decide) (le_max_left _ _)) (base h hm p)
  have rp : 0<r := by omega
  have b : u i+2 < r*price v := by
    have z := Rhea.forced t h hm p ij jv sp lt cop w
    unfold price
    rw [mul_add,mul_one,← mul_assoc,mul_comm r 2]
    omega
  have c := Nat.pow_lt_pow_left b (by decide : 4≠0)
  rw [mul_pow] at c
  have d : s^2*stamp (x+j*m)=r^2*stamp (x+i*m) := by
    unfold date at w
    unfold stamp
    linarith only [w]
  constructor
  · have l := (scaled p rfl a jv).2
    change j*K^4 ≤ _ at l
    calc
      _ = s^2*(j*K^4) := by ring
      _ ≤ s^2*((v+1)*stamp (x+j*m)) := Nat.mul_le_mul_left _ l
      _ = (v+1)*r^2*stamp (x+i*m) := by rw [mul_left_comm,d];ring
      _ < (v+1)*r^2*(r^4*price v^4) :=
        Nat.mul_lt_mul_of_pos_left ((upper (p i (ij.le.trans jv))).trans c) (by positivity)
      _ = _ := by ring
  exact (scaled p rfl a (ij.le.trans jv)).1.trans
    ((Nat.mul_lt_mul_of_pos_left c (by omega : 0<v+1)).trans_eq (by ring))

theorem size (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*date x m i=s^2*date x m j) :
    j*s^2*(v+1)^6 < r^6 ∧ i*(4*(v+1))^4 < r^4 := by
  obtain ⟨l,k⟩ := cost h (base h hm p)
  obtain ⟨a,b⟩ := charge t h hm p ij jv sp lt cop w
  constructor
  · apply Nat.lt_of_mul_lt_mul_right (show _*((v+1)*price v^4)<_*((v+1)*price v^4) from ?_)
    linarith only [a,Nat.mul_le_mul_left (j*s^2) l]
  apply Nat.lt_of_mul_lt_mul_right (show _*((v+1)*price v^4)<_*((v+1)*price v^4) from ?_)
  linarith only [b,Nat.mul_le_mul_left i k]

end
end A366724.Linden
#print axioms A366724.Linden.base
#print axioms A366724.Linden.scaled
#print axioms A366724.Linden.charge
#print axioms A366724.Linden.size
end

/- LindenGaps -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}

variable (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*date x m i=s^2*date x m j)
include t h hm p ij jv sp lt cop w

theorem numerator : v+1 < r ∧ (0 < i → 4*(v+1)<r) := by
  obtain ⟨a,b⟩ := size t h hm p ij jv sp lt cop w
  constructor
  · have k : 1 ≤ j*s^2 := Nat.mul_pos (by omega) (by positivity)
    exact (Nat.pow_lt_pow_iff_left (by decide : 6 ≠ 0)).mp
      ((le_mul_of_one_le_left (by omega) k).trans_lt a)
  intro e
  exact (Nat.pow_lt_pow_iff_left (by decide : 4 ≠ 0)).mp
    ((le_mul_of_one_le_left (by omega) e).trans_lt b)

theorem denom (ip : 0 < i) : 16*i*(v+1)<s^2 := by
  have g := (numerator t h hm p ij jv sp lt cop w).2 ip
  have d : i*r^2 < j*s^2 := by
    unfold date at w
    have l := Nat.pow_lt_pow_left lt (by decide : 2≠0)
    apply Nat.lt_of_mul_lt_mul_right (show _*m < _*m from ?_)
    linarith only [w,l,Nat.mul_le_mul_right x l.le]
  apply Nat.lt_of_mul_lt_mul_right (show _*(v+1) < _*(v+1) from ?_)
  linarith only [d,Nat.mul_le_mul_right (s^2) jv,
    Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left g (by decide : 2≠0)) ip]

theorem common_cube :
    let K := u (v+1)
    j*s^2*(Nat.gcd (date x m i) (date x m j))^3 < (v+1)*price v^4*K^8 := by
  intro K
  have y : 1000000 ≤ K := (Vine.stages h hm p).1.le
  let D := Nat.gcd (date x m i) (date x m j)
  have d : 0<D := Nat.gcd_pos_of_pos_left _ (by unfold date;omega)
  have b : D*r^2 < K^4 := (Elmwood.common (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    d (by unfold date;omega) cop w).trans_lt (Elmwood.date_bound p rfl y jv)
  have a := (charge t h hm p ij jv sp lt cop w).1
  change j*s^2*K^4 < _ at a
  apply Nat.lt_of_mul_lt_mul_right (show _*K^4 < _*K^4 from ?_)
  have z := Nat.mul_le_mul_left ((v+1)*price v^4) (Nat.pow_le_pow_left b.le 3)
  change j*s^2*D^3*K^4 < _
  linarith only [Nat.mul_lt_mul_of_pos_right a (by positivity : 0<D^3),z]

end
end A366724.Linden
#print axioms A366724.Linden.numerator
#print axioms A366724.Linden.denom
#print axioms A366724.Linden.common_cube
end

/- LindenRat -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}
variable {a b d c z : ℕ}

theorem small_ratio (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (b : r ≤ v+1) :
    r^2*date x m i≠s^2*date x m j := by
  intro w
  obtain ⟨R,S,d,e,c,f⟩ := extract_slopes sp lt
  have a : R ≤ r := by
    apply Nat.le_of_mul_le_mul_right _ sp
    rw [f]
    have x : S ∣ R*s := by rw [f];exact dvd_mul_right _ _
    have y := c.symm.dvd_of_dvd_mul_left x
    exact (Nat.mul_le_mul_right r (Nat.le_of_dvd sp y)).trans_eq (Nat.mul_comm s r)
  have q : R^2*date x m i=S^2*date x m j := by
    apply Nat.eq_of_mul_eq_mul_left (by positivity : 0<s^2)
    have y := congrArg (fun z : ℕ ↦ z^2) f
    change (R*s)^2=(S*r)^2 at y
    rw [mul_pow,mul_pow] at y
    linear_combination date x m i*y+S^2*w
  exact (numerator t h hm p ij jv d e c q).1.not_ge (a.trans b)

theorem no_integer_square (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (ip : 0 < i) (ij : i<j) (jv : j ≤ v+1) :
    r^2*date x m i≠date x m j := by
  intro w
  have f : date x m i<date x m j := by
    unfold date
    have y := Nat.mul_lt_mul_of_pos_right ij hm
    omega
  have e : 1<r := by
    by_contra! z
    have y := Nat.mul_le_mul_right (date x m i) (Nat.pow_le_pow_left z 2)
    norm_num at y
    omega
  have q := denom t h hm p ij jv (by decide : 0<1) e (by simp)
    (by simpa only [one_pow,one_mul] using w) ip
  have g : 16 ≤ 16*i*(v+1) := by
    have a := Nat.mul_le_mul (by omega : 1 ≤ i) (by omega : 1 ≤ v+1)
    linarith only [a]
  omega

theorem transport (eq : b*(x+1)=a*m) (bp : 0<b)
    (w : r^2*(a+i*b)=s^2*(a+j*b)) : r^2*date x m i=s^2*date x m j := by
  apply Nat.eq_of_mul_eq_mul_left bp
  unfold date
  linear_combination r^2*eq+m*w-s^2*eq

end
end A366724.Linden
#print axioms A366724.Linden.small_ratio
#print axioms A366724.Linden.no_integer_square
#print axioms A366724.Linden.transport
end

/- LindenGrid -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}
variable {a b d c z : ℕ}

theorem next (bp : 0<b) (dp : 0<d) (a c : ℕ) :
    ∃ z : ℕ, 0<z ∧ z ≡ c [MOD b] ∧ a < d*z^2 ∧
      d*(z+b)^2 ≤ a+4*b*((d*a).sqrt+d*b) := by
  let f (z : ℕ) := a < d*z^2 ∧ z ≡ c [MOD b]
  have h : ∃ z, f z := by
    refine ⟨c+b*(a+1),?_,?_⟩
    · have i : a+1 ≤ c+b*(a+1) :=
        (le_mul_of_one_le_left (Nat.zero_le _) bp).trans (Nat.le_add_left _ _)
      have j : 1 ≤ c+b*(a+1) := by omega
      have q : c+b*(a+1) ≤ (c+b*(a+1))^2 :=
        le_self_pow₀ j (by decide)
      exact Nat.lt_of_succ_le ((i.trans q).trans (le_mul_of_one_le_left (Nat.zero_le _) dp))
    change _ % b=c % b
    rw [Nat.add_mul_mod_self_left]
  let z := Nat.find h
  have q : f z := Nat.find_spec h
  have y : 0<z := by
    by_contra! e
    have t := q.1
    rw [show z=0 by omega] at t
    simp at t
  refine ⟨z,y,q.2,q.1,?_⟩
  let k := z-b
  have r : d*k^2 ≤ a := by
    rcases le_total b z with e|e
    · have p : k<z := Nat.sub_lt y bp
      have t : k ≡ c [MOD b] := by
        apply Nat.ModEq.trans _ q.2
        rw [show z=k+b by unfold k;omega]
        exact Nat.add_modEq_right.symm
      exact le_of_not_gt fun w ↦ Nat.find_min h p ⟨w,t⟩
    rw [show k=0 by unfold k;omega];simp
  have j : d*k ≤ (d*a).sqrt := by
    by_contra! e
    have l := Nat.sqrt_lt.mp e
    linarith only [l,Nat.mul_le_mul_left d r]
  have u : z+b ≤ k+2*b := by unfold k;omega
  linarith only [Nat.mul_le_mul_left d (Nat.pow_le_pow_left u 2),r,Nat.mul_le_mul_left b j]

theorem limitation (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (bp : 0<b) (dp : 0<d) (eq : b*(x+1)=a*m) (res : a ≡ d*c^2 [MOD b]) :
    v+1 < 4*((d*a).sqrt+d*b) := by
  obtain ⟨z,zp,a₀,lo,hi⟩ := next bp dp a c
  have a₁ := res.trans ((a₀.pow 2).mul_left d).symm
  obtain ⟨i,f⟩ := (Nat.modEq_iff_dvd' lo.le).mp a₁
  have u : a+i*b=d*z^2 := by rw [mul_comm];omega
  let j := i+d*(2*z+b)
  have t₀ : a+j*b=d*(z+b)^2 := by unfold j;linear_combination u
  have w : j ≤ 4*((d*a).sqrt+d*b) := by
    apply Nat.le_of_mul_le_mul_right _ bp
    linarith only [t₀,hi]
  have e : z+b ≤ j := by
    have f : 2*z+b ≤ d*(2*z+b) := le_mul_of_one_le_left (Nat.zero_le _) dp
    unfold j;omega
  have ij : i < j := Nat.lt_add_of_pos_right (by positivity)
  by_contra! n
  apply small_ratio t h hm p ij (w.trans n) zp (by omega : z<z+b) (e.trans (w.trans n))
  apply transport eq bp
  rw [u,t₀];ring

end
end A366724.Linden
#print axioms A366724.Linden.next
#print axioms A366724.Linden.limitation
end

/- LindenPower -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}
variable {a b d c z : ℕ}

theorem dates (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 12*(x+1)<K^4 := by
  have t := (Vine.stages h hm p).1
  rw [← e] at t
  have b := upper (p (v+1) le_rfl)
  rw [← e] at b
  have q : (K+2)^4 ≤ 2*K^4 := by
    obtain ⟨d,u⟩ := Nat.exists_eq_add_of_le t.le
    rw [u]
    nlinarith only [Nat.zero_le d,Nat.zero_le (d^2),Nat.zero_le (d^3),Nat.zero_le (d^4)]
  unfold stamp at b
  linarith only [b,q,Nat.zero_le ((v+1)*m)]

theorem bound_power {N : ℕ} (n : 0<N)
    (a : K^(4*N-1)<(491520*N*m)^N) (e : 3*N^2*m<16*d*b*K^4) :
    N^N < (2621440*d*b)^N*K := by
  have c := Nat.pow_lt_pow_left (show N*(491520*N*m) < (2621440*d*b)*K^4 by
    linarith only [e]) n.ne'
  rw [mul_pow] at c
  have u := (Nat.mul_lt_mul_of_pos_left a (by positivity : 0 < N^N)).trans c
  rw [mul_pow,← pow_mul (K:ℕ) 4] at u
  apply Nat.lt_of_mul_lt_mul_right (show _*K^(4*N-1) < _*K^(4*N-1) from ?_)
  rwa [mul_assoc ((2621440*d*b)^N),← pow_succ',Nat.sub_add_cancel (by omega : 1 ≤ 4*N)]

theorem force (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (bp : 0<b) (dp : 0<d) (eq : b*(x+1)=a*m) (res : a ≡ d*c^2 [MOD b]) :
    (v+1)^(v+1) < (2621440*d*b)^(v+1)*u (v+1) := by
  have q := limitation t h hm p bp dp eq res
  have k := (Vine.stages h hm p).1
  rcases lt_or_ge (v+1) (8*d*b) with f|f
  · have w : v+1<2621440*d*b := by linarith only [f,Nat.zero_le (d*b)]
    exact (Nat.pow_lt_pow_left w (by omega : v+1≠0)).trans_le
      (le_mul_of_one_le_right (Nat.zero_le _) (by omega))
  have c : v+1<8*(d*a).sqrt := by linarith only [q,f]
  have g : (v+1)^2 < 64*(d*a) := by
    linarith only [Nat.pow_lt_pow_left c (by decide : 2 ≠ 0),Nat.sqrt_le (d*a)]
  refine bound_power (m:=m) (by omega) ?_ ?_
  · rw [show 4*(v+1)-1=4*v+3 by omega]
    exact Span.stride h hm p rfl
  have e := dates h hm p rfl
  linarith only [Nat.mul_lt_mul_of_pos_right g hm,Nat.mul_le_mul_left (d*b) e.le,
    congrArg (fun z ↦ d*z) eq]

theorem any_fraction (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (bp : 0<b) (eq : b*(x+1)=a*m) :
    v+1 < 4*((b*a).sqrt+b^2) ∧
    (v+1)^(v+1) < (2621440*b^2)^(v+1)*u (v+1) := by
  have ap : 0<a := Nat.pos_of_ne_zero (by intro z;rw [z,zero_mul] at eq;exact (by positivity : 0<b*(x+1)).ne' eq)
  let d := (a-1)%b+1
  have dp : 0 < d := by unfold d;omega
  have ub : d ≤ b := Nat.mod_lt _ bp
  have r : a ≡ d*1^2 [MOD b] := by
    rw [one_pow,mul_one,show a=a-1+1 by omega]
    exact (Nat.mod_modEq _ b).symm.add_right 1
  have g := limitation t h hm p bp dp eq r
  have l := force t h hm p bp dp eq r
  rw [pow_two b]
  exact ⟨g.trans_le (by gcongr),l.trans_le (by rw [← mul_assoc];gcongr)⟩

end
end A366724.Linden
#print axioms A366724.Linden.dates
#print axioms A366724.Linden.bound_power
#print axioms A366724.Linden.force
#print axioms A366724.Linden.any_fraction
end
