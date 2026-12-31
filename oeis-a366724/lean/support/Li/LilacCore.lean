import HavenCore
import OpalAll
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.IntervalCases

/- LilacForm -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

structure Form where
  a : ℤ
  b : ℤ
  c : ℤ
  q : ℤ
  h : ℤ
  s : ℤ
  t : ℤ
  u : ℤ
  j : ℤ
  k : ℤ
  l : ℤ
  n : ℤ
  m : ℤ
  p : ℤ
  r : ℤ
  v : ℤ
  w : ℤ
  z : ℤ
  deriving DecidableEq

def Form.F (f : Form) (x : ℤ) := f.a*x^2+f.b*x+f.c
def Form.S (f : Form) (x : ℤ) := f.s+f.t*x+f.u*x^2
def Form.J (f : Form) (x : ℤ) := f.j+f.k*x+f.l*x^2
def Form.M (f : Form) (x : ℤ) := f.m+f.p*x
def Form.V (f : Form) (x : ℤ) := f.r+f.v*x+f.w*x^2+f.z*x^3

def Form.valid (f : Form) :=
  0<f.a ∧ 0<100*f.a+f.b ∧ 0<f.F 100 ∧ f.q.natAbs ∣ 6 ∧
  (f.h=1 ∨ (f.h=7 ∧ f.a=19 ∧ f.b=97 ∧ f.c= -176)) ∧
  f.n ∣ 6^36 ∧
  f.s^2+96*f.q*f.h^2=f.c*f.j ∧
  2*f.s*f.t-82*f.q*f.h^2=f.c*f.k+f.b*f.j ∧
  2*f.s*f.u+f.t^2+13*f.q*f.h^2=f.c*f.l+f.b*f.k+f.a*f.j ∧
  2*f.t*f.u-2*f.q*f.h^2=f.b*f.l+f.a*f.k ∧
  f.u^2-f.q*f.h^2=f.a*f.l ∧
  f.c*f.r-96*f.m=f.n ∧
  f.b*f.r+f.c*f.v+82*f.m-96*f.p=0 ∧
  f.a*f.r+f.b*f.v+f.c*f.w-13*f.m+82*f.p=0 ∧
  f.a*f.v+f.b*f.w+f.c*f.z+2*f.m-13*f.p=0 ∧
  f.a*f.w+f.b*f.z+f.m+2*f.p=0 ∧
  f.a*f.z+f.p=0

set_option synthInstance.maxSize 4096 in
instance (f : Form) : Decidable f.valid := by unfold Form.valid;infer_instance

variable {f : Form}
theorem identities (a : f.valid) (x : ℤ) :
    f.S x^2-f.q*f.h^2*R x=f.F x*f.J x ∧
    f.F x*f.V x+f.M x*R x=f.n := by
  obtain ⟨_,_,_,_,_,_,a,b,c,d,e,g,h,i,j,k,l⟩ := a
  unfold Form.F Form.S Form.J Form.M Form.V R
  constructor
  · linear_combination a+x*b+x^2*c+x^3*d+x^4*e
  linear_combination g+x*h+x^2*i+x^3*j+x^4*k+x^5*l

theorem positive (a : f.valid) (p : 100≤x) : 0 < f.F x := by
  have m := mul_nonneg (show 0 ≤ x-100 by omega)
    (show 0≤f.a*x+(100*f.a+f.b) by
      have := a.1
      have := a.2.1
      have : 0<x := by omega
      positivity)
  have g := a.2.2.1
  unfold Form.F at g ⊢
  linarith only [g,m]

theorem coprime (a : f.valid) (c : Nat.Coprime 6 d) (e : (d:ℤ)∣R x) :
    (f.F x).gcd d=1 := by
  let g := (f.F x).gcd d
  have u : (g:ℤ) ∣ d := Int.gcd_dvd_right _ _
  have w : (g:ℤ) ∣ f.n := by
    rw [← (identities a x).2]
    exact dvd_add (dvd_mul_of_dvd_left (Int.gcd_dvd_left _ _) _)
      (dvd_mul_of_dvd_right (u.trans e) _)
  have v : g ∣ 6^36 := by exact_mod_cast w.trans a.2.2.2.2.2.1
  exact ((c.pow_left 36).of_dvd_left v).eq_one_of_dvd (Int.ofNat_dvd.mp u)

end
end A366724.Lilac
#print axioms A366724.Lilac.identities
#print axioms A366724.Lilac.positive
#print axioms A366724.Lilac.coprime
end

/- LilacGallery -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

def forms : List Form := [
  ⟨1,-47,66,1,1,-72,48,0,80,-49,-1,46656,8017,-176,12368,-1409,607,176⟩,
  ⟨1,-7,18,3,1,-24,12,0,48,-27,-3,3072,7,-3,208,33,20,3⟩,
  ⟨1,-7,24,3,1,-36,12,0,66,-27,-3,6912,-8,-1,256,98,17,1⟩,
  ⟨1,-5,10,6,1,-12,12,0,72,-42,-6,288,2,-1,48,-2,5,1⟩,
  ⟨1,-5,16,-3,1,-24,0,0,18,21,3,192,-1,0,6,7,1,0⟩,
  ⟨1,-5,30,6,1,72,-12,0,192,-42,-6,31104,-29,7,944,259,-20,-7⟩,
  ⟨1,-3,11,3,1,3,0,0,27,-15,-3,3,1,0,9,-5,-1,0⟩,
  ⟨1,-2,12,3,1,18,0,0,51,-12,-3,108,1,0,17,-4,-1,0⟩,
  ⟨1,-1,-66,3,1,36,12,0,-24,-9,-3,139968,82,-7,-2240,146,-61,7⟩,
  ⟨1,3,8,3,1,36,12,0,198,3,-3,3072,-8,-3,288,-62,5,3⟩,
  ⟨1,3,14,-6,1,-24,12,0,0,-6,6,13824,-11,-7,912,-179,4,7⟩,
  ⟨1,4,-17,3,1,18,0,0,-36,6,-3,108,1,0,-12,2,-1,0⟩,
  ⟨1,5,-9,3,1,3,0,0,-33,9,-3,3,1,0,-11,3,-1,0⟩,
  ⟨1,7,-26,6,1,16,-16,0,-32,30,-6,1536,10,1,-96,2,-5,-1⟩,
  ⟨1,7,-12,6,1,12,-12,0,-60,30,-6,384,76,9,-640,74,-31,-9⟩,
  ⟨1,7,4,-2,1,-20,-4,0,52,-10,2,96,0,1,24,-18,5,-1⟩,
  ⟨1,9,-16,3,1,24,-12,0,-54,21,-3,1728,137,13,-930,101,-46,-13⟩,
  ⟨1,22,-32,3,1,48,-36,0,-81,60,-3,1536,2594,111,-7830,931,-374,-111⟩,
  ⟨1,55,-80,6,1,192,-132,0,-468,318,-6,1572864,395321,7007,-494046,57139,-23950,-7007⟩,
  ⟨3,-28,33,1,1,-27,20,-1,25,-14,0,2304,1813,-228,5344,-634,257,76⟩,
  ⟨3,-15,16,6,1,-16,16,0,52,-14,-2,2048,288,-81,1856,-222,93,27⟩,
  ⟨3,-11,16,-2,1,-16,3,1,4,7,1,73728,1151,-615,11514,-1673,778,205⟩,
  ⟨3,1,-6,-2,1,-6,9,-1,26,-5,1,18432,-1507,-903,21040,-2641,1004,301⟩,
  ⟨5,-13,48,6,1,0,5,-1,12,-7,-1,31104,849,-265,2346,-1345,74,53⟩,
  ⟨5,31,-6,-6,1,-24,10,2,0,-2,2,13824,-226,295,1312,-1030,293,-59⟩,
  ⟨5,71,-106,6,1,22,-17,1,-10,5,-1,98304,1115739,71695,-1011408,120735,-48212,-14339⟩,
  ⟨7,-41,48,1,1,0,1,1,2,0,0,9216,820,-189,1832,-214,95,27⟩,
  ⟨7,55,-146,1,1,-14,1,1,-2,0,0,110592,1622,161,-1824,118,-97,-23⟩,
  ⟨11,-47,138,-6,1,24,-16,4,0,-2,2,5668704,-45571,-5291,9376,26591,7160,481⟩,
  ⟨11,67,-114,3,1,-42,25,5,-18,10,2,442368,219706,29315,-188896,22330,-9071,-2665⟩,
  ⟨13,69,-118,3,1,40,-24,-4,-16,9,1,192,80887,12129,-65808,7861,-3136,-933⟩,
  ⟨13,700,-977,3,1,-176,124,4,-32,22,1,497664,31933923,578435,-3138336,374838,-149561,-44495⟩,
  ⟨19,-59,82,-3,1,-40,20,-4,16,-5,1,110592,1554,-1045,3168,-498,199,55⟩,
  ⟨19,97,-176,1,7,64,-45,-7,-50,28,0,49152,10224,1463,-5856,738,-299,-77⟩,
  ⟨21,215,560,1,1,-192,-43,-1,66,4,0,191102976,233104,118293,381216,-160214,35305,-5633⟩,
  ⟨23,-70,608,3,1,232,-26,7,89,-10,2,5971968,1936,1495,10128,1141,-412,-65⟩,
  ⟨23,71,-498,1,1,30,-1,-1,-2,0,0,746496,11895,-2599,-3792,1919,-640,113⟩,
  ⟨23,116,-291,3,1,87,-40,-7,-27,14,2,3538944,82931,10419,-39520,4178,-2227,-453⟩,
  ⟨25,73,-560,1,1,32,-1,-1,-2,0,0,110592,5568,-1475,-1152,918,-277,59⟩,
  ⟨31,-110,336,-3,1,-132,40,-11,51,-14,4,71663616,-988808,-274505,-69232,140221,81028,8855⟩,
  ⟨35,-147,400,-6,1,-176,57,-13,76,-21,5,509607936,-2450441,-1119895,685914,485639,268394,31997⟩,
  ⟨41,89,-1200,1,1,48,-1,-1,-2,0,0,84934656,370689,-50143,-100434,21893,-9250,1223⟩,
  ⟨43,-23,-48,-3,1,0,17,-13,6,-8,4,196608,-291088,-352557,578080,-69158,27553,8199⟩,
  ⟨43,541,-816,6,1,-96,61,7,-12,7,1,31104,3711914401,266230759,-436695850,52164673,-20809802,-6191413⟩,
  ⟨45,-2,352,1,1,160,2,19,73,2,8,4718592,8642,-8145,15762,-4145,178,181⟩,
  ⟨49,331,112,-3,1,-48,-84,-12,18,21,3,110592,5344,17395,5568,-5458,1579,-355⟩,
  ⟨73,-308,579,3,1,-171,96,-21,51,-30,6,40310784,344183,-201115,126688,-14698,12419,2755⟩,
  ⟨83,482,-1056,3,1,168,-82,-13,-27,14,2,127401984,4413488,568965,-521872,52787,-27076,-6855⟩]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem verify : ∀ f ∈ forms, f.valid := by decide +kernel

def reduce (q : ℤ) :=
  (if 64∣q then (8:ℤ) else if 16∣q then 4 else if 4∣q then 2 else 1)*
  (if 9∣q then 3 else 1)

def ratio (k : ℕ) (f : Form) := 24*k*f.q
def root (k : ℕ) (f : Form) := reduce (ratio k f)
def sign (k : ℕ) (f : Form) := ratio k f/(root k f)^2

def squareClass (k : ℕ) (f : Form) :=
  ratio k f=sign k f*(root k f)^2 ∧ root k f∣6^3 ∧ (sign k f).natAbs ∣ 6

instance (k : ℕ) (f : Form) : Decidable (squareClass k f) := by unfold squareClass;infer_instance

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem signs : ∀ f ∈ forms, ∀ k ∈ Glyph.ks, squareClass k f := by decide +kernel

end
end A366724.Lilac
#print axioms A366724.Lilac.verify
#print axioms A366724.Lilac.signs
end

/- LilacSeven -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

theorem seven (x : ℤ) (e : 7 ∣ 19*x^2+97*x-176) :
    49 ∣ 19*x^2+97*x-176 ∧ ¬343 ∣ 19*x^2+97*x-176 := by
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 7).mpr
    (show (↑(7:ℕ):ℤ) ∣ 19*x^2+97*x-176 from e)
  have l : ∀ v : ZMod 7, 19*v^2+97*v-176=0 → v=5 := by decide +kernel
  push_cast at t
  have q := (ZMod.intCast_zmod_eq_zero_iff_dvd (x-5) 7).mp (by push_cast;rw [l _ t,sub_self])
  change (7:ℤ)∣x-5 at q
  obtain ⟨k,h⟩ := q
  rw [show x=5+7*k by omega,show 19*(5+7*k)^2+97*(5+7*k)-176=49*(19*k^2+41*k+16) by ring]
  refine ⟨dvd_mul_right _ _,?_⟩
  rw [show (343:ℤ)=49*7 by decide]
  intro d
  have v := (mul_dvd_mul_iff_left (by decide : (49:ℤ)≠0)).mp d
  have y := (ZMod.intCast_zmod_eq_zero_iff_dvd (19*k^2+41*k+16) 7).mpr v
  push_cast at y
  exact (show ∀ t : ZMod 7, 19*t^2+41*t+16≠0 by decide +kernel) _ y

theorem unwind {f : Form} (a : f.valid) (l : f.F x=(j:ℤ)*n)
    (h : (7:ℤ)∣f.h) (e : 7∣n) (t : ¬7∣j) :
    ∃ v : ℕ, n=49*v ∧ ¬7∣v := by
  rcases a.2.2.2.2.1 with w | ⟨_,u,v,z⟩
  · rw [w] at h; exact (by omega)
  obtain ⟨i,b⟩ := seven x (by
    have k : (7:ℤ)∣f.F x := by
      rw [l]
      exact dvd_mul_of_dvd_right (Int.ofNat_dvd.mpr e) _
    simpa only [Form.F,u,v,z,sub_eq_add_neg] using k)
  unfold Form.F at l
  rw [u,v,z,← sub_eq_add_neg] at l
  rw [l,←Nat.cast_mul] at i b
  have m : Nat.Coprime 49 j := Nat.Coprime.pow_left 2
    ((show Nat.Prime 7 by decide).coprime_iff_not_dvd.mpr t)
  obtain ⟨r,y⟩ := m.dvd_of_dvd_mul_left (show 49∣j*n by exact_mod_cast i)
  refine ⟨r,y,?_⟩
  rintro ⟨s,hs⟩
  apply b
  exact_mod_cast (show 343 ∣ j*n from ⟨j*s,by rw [y,hs];ring⟩)

end
end A366724.Lilac
#print axioms A366724.Lilac.seven
#print axioms A366724.Lilac.unwind
end

/- LilacPrime -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

variable {f : Form}

theorem prime_check (a : f.valid) (b : squareClass k f)
    (e : R x=24*k*d*z^2) (p : Nat.Coprime 6 n) (c : (n:ℤ)∣f.F x)
    (l : ¬ ((7:ℤ)∣f.h ∧ 7∣n)) : jacobiSym (sign k f*d) n ≠ -1 := by
  intro bad
  obtain ⟨r,rp,rn,rs⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one bad
  let : Fact r.Prime := ⟨rp⟩
  have v : (r:ℤ)∣f.F x := (Int.ofNat_dvd.mpr rn).trans c
  have i : Nat.Coprime 6 r := p.of_dvd_right rn
  have h : ¬(r:ℤ)∣f.h := by
    intro t
    rcases a.2.2.2.2.1 with w|w
    · rw [w] at t
      exact rp.not_dvd_one (by exact_mod_cast t)
    rw [w.1] at t
    have y := (Nat.prime_dvd_prime_iff_eq rp (by decide : Nat.Prime 7)).mp (by exact_mod_cast t)
    exact l ⟨by rw [w.1],y ▸ rn⟩
  have j : ¬(r:ℤ)∣root k f := by
    intro t
    have d₁ : r∣6^3 := by exact_mod_cast t.trans b.2.1
    exact rp.ne_one (((i.pow_left 3).symm).eq_one_of_dvd d₁)
  have g : ¬(r:ℤ)∣z := by
    intro t
    have m : (r:ℤ)∣R x := by rw [e];exact dvd_mul_of_dvd_right (dvd_pow t (by decide)) _
    have t := coprime a i m
    have d₁ : r ∣ (f.F x).gcd r := Int.dvd_gcd v (dvd_refl _)
    exact rp.not_dvd_one (t ▸ d₁)
  have u : (r:ℤ)∣f.S x^2-(sign k f*d)*(f.h*root k f*z)^2 := by
    obtain ⟨m,t⟩ := v
    refine ⟨m*f.J x,?_⟩
    have l := (identities a x).1
    rw [e,t] at l
    have y := b.1
    unfold ratio at y
    linear_combination l+(d:ℤ)*f.h^2*z^2*y
  have v := (ZMod.intCast_zmod_eq_zero_iff_dvd _ r).mpr u
  have p₁ : (f.h:ZMod r)≠0 := fun b ↦ h ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp b)
  have p₂ : (root k f:ZMod r)≠0 := fun b ↦ j ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp b)
  have p₃ : (z:ZMod r)≠0 := fun b ↦ g ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp b)
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one rs
  push_cast at v ⊢
  refine ⟨(f.S x:ZMod r)/(f.h*root k f*z),?_⟩
  rw [←sq,div_pow,eq_div_iff (pow_ne_zero _ (mul_ne_zero (mul_ne_zero p₁ p₂) p₃))]
  exact (sub_eq_zero.mp v).symm

end
end A366724.Lilac
#print axioms A366724.Lilac.prime_check
end

/- LilacSigns -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

variable {f : Form}

theorem full_check (a : f.valid) (b : squareClass k f)
    (e : R x=24*k*d*z^2) (p : Nat.Coprime 6 n) (c : f.F x=(j:ℤ)*n)
    (l : ¬7∣j) : jacobiSym (sign k f*d) n ≠ -1 := by
  by_cases y : (7:ℤ)∣f.h ∧ 7∣n
  · obtain ⟨v,r,h⟩ := unwind a c y.1 y.2 l
    have t : NeZero v := ⟨fun s ↦ by rw [s] at h;exact h (dvd_zero _)⟩
    have w : v∣n := ⟨49,r.trans (mul_comm _ _)⟩
    have q : (v:ℤ)∣f.F x := by rw [c];exact dvd_mul_of_dvd_right (Int.ofNat_dvd.mpr w) _
    have i := prime_check a b e (p.of_dvd_right w) q (fun u ↦ h u.2)
    rw [r,show 49=7*7 by decide,jacobiSym.mul_right,jacobiSym.mul_right]
    rcases jacobiSym.trichotomy (sign k f*d) 7 with t|t|t <;> rw [t] <;> norm_num <;> exact i
  exact prime_check a b e p (by rw [c];exact dvd_mul_left _ _) y

end
end A366724.Lilac
#print axioms A366724.Lilac.full_check
end

/- LilacTag -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

def sr (a : ℕ) :=
  (if 16∣a then 4 else if 4∣a then 2 else 1)*(if 9∣a then 3 else 1)
def freepart (a : ℕ) := a/(sr a)^2

theorem short_factors (s : j∣864) :
    freepart j∣24 ∧ sr j∣6^2 ∧ j=(sr j)^2*freepart j ∧ ¬7∣j := by
  have t : ∀ x : Fin 865, x.val ∣ 864 →
      freepart x.val∣24 ∧ sr x.val∣6^2 ∧ x.val=(sr x.val)^2*freepart x.val ∧ ¬7∣x.val :=
    by decide +kernel
  exact t ⟨j,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) s)⟩ s

theorem shorter (c : Nat.Coprime 6 d) (s : j∣864) :
    jacobiSym (j:ℤ) d=jacobiSym (freepart j) d := by
  obtain ⟨_,v,w,_⟩ := short_factors s
  have t : jacobiSym (sr j) d ≠ 0 := jacobiSym.ne_zero (by
    rw [Int.gcd_natCast_natCast]
    exact (c.pow_left 2).of_dvd_left v)
  calc
    _ = jacobiSym (↑((sr j)^2*freepart j:ℕ)) d := congrArg (fun a : ℕ ↦ jacobiSym a d) w
    _ = _ := by
      rw [Nat.cast_mul,Nat.cast_pow,jacobiSym.mul_left,sq,jacobiSym.mul_left]
      rcases (jacobiSym.trichotomy (sr j) d).resolve_left t with u|u <;> rw [u] <;> ring

def tag (B d : ℕ) (q x : ℤ) :=
  let a := (x%(24*B:ℕ)).toNat
  let j := a.gcd B
  Chart.code d (a/j) (freepart j) q

theorem extension {y : ℤ} {B : ℕ} (P : B∣864) (o : Odd d) (p : d%3≠0)
    (t : q.natAbs ∣ 6) (l : 0 < x) (h : x ≡ y [ZMOD (24*B:ℕ)])
    (b : tag B (d%24) q y ≠ 0) :
    ∃ n j : ℕ, x=(j:ℤ)*n ∧ ¬7 ∣ j ∧ Nat.Coprime 6 n ∧
    jacobiSym (q*d) n=tag B (d%24) q y*jacobiSym x d := by
  let a := (y%(24*B:ℕ)).toNat
  let j := a.gcd B
  have z : j ∣ B := Nat.gcd_dvd_right _ _
  have j₀ := z.trans P
  have v : x.toNat%(24*B)=a := by
    unfold a
    rw [← h.eq,← Int.toNat_natCast (x.toNat%(24*B)),Int.natCast_mod,Int.toNat_of_nonneg l.le]
  have g : x.toNat=a+24*B*(x.toNat/(24*B)) := by rw [← v,Nat.mod_add_div]
  obtain ⟨u,t₀⟩ := z
  let n := a/j+24*(u*(x.toNat/(24*B)))
  have w : x.toNat=j*n := by
    have s : j*(a/j)=a := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
    unfold n
    rw [mul_add,s,show j*(24*(u*(x.toNat/(24*B))))=24*(j*u)*(x.toNat/(24*B)) by ring]
    rw [show j*u=B from t₀.symm]
    exact g
  have e : x=j*(n:ℤ) := by rw [← Nat.cast_mul,← w,Int.toNat_of_nonneg l.le]
  have r : jacobiSym ((freepart j:ℤ)*n) d=jacobiSym x d := by
    rw [e,jacobiSym.mul_left,jacobiSym.mul_left (j:ℤ),shorter (Haven.clean o p) j₀]
  obtain ⟨a₁,a₂,a₃⟩ := Chart.sound_code o (x:=(freepart j:ℤ)*n) rfl t
    (short_factors j₀).1 (show n%24=a/j%24 by unfold n;omega) b
  rw [r] at a₃
  exact ⟨n,j,e,(short_factors j₀).2.2.2,Haven.clean (Nat.odd_iff.mpr a₁) a₂,a₃⟩

end
end A366724.Lilac
#print axioms A366724.Lilac.short_factors
#print axioms A366724.Lilac.shorter
#print axioms A366724.Lilac.extension
end

/- LilacSide -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

variable {f : Form} {B : ℕ}

theorem shift (f : Form) (a : x ≡ u [ZMOD h]) : f.F x ≡ f.F u [ZMOD h] := by
  unfold Form.F
  exact (((a.pow 2).mul_left _).add (a.mul_left _)).add_right _

def predict (B d k : ℕ) (x : ℤ) (f : Form) := tag B (d%24) (sign k f) (f.F x)

theorem exact_value (P : B∣864) (o : Odd d) (p : d%3≠0)
    (l : 100≤x) (r : k∈Glyph.ks) (e : R x=24*k*d*z^2)
    (v : x ≡ u [ZMOD (24*B:ℕ)]) (t : f∈forms)
    (b : predict B d k u f≠0) : predict B d k u f=jacobiSym (f.F x) d := by
  have a := verify f t
  have y := signs _ t k r
  have i := coprime a (Haven.clean o p) (show (d:ℤ)∣R x by
    rw [e];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have h := jacobiSym.ne_zero i
  have q := jacobiSym.trichotomy (f.F x) d
  obtain ⟨n,j,g,w,s,E⟩ := extension P o p y.2.2 (positive a l) (shift f v) b
  have c := full_check a y e s g w
  have V : jacobiSym (sign k f*d) n=1 :=
    ((jacobiSym.trichotomy (sign k f*d) n).resolve_left
      (by rw [E];exact mul_ne_zero b h)).resolve_right c
  change jacobiSym (sign k f*d) n=predict B d k u f*jacobiSym (f.F x) d at E
  rw [V] at E
  rcases q.resolve_left h with y|y <;> rw [y] at E ⊢ <;> linarith only [E]

def ok (B d k : ℕ) (u x : ℤ) :=
  forms.all fun f ↦ predict B d k u f * Glyph.result (f.F x) d != -1

theorem compatible (P : B∣864) (o : Odd d) (p : d%3≠0)
    (l : 100≤x) (r : k∈Glyph.ks) (e : R x=24*k*d*z^2)
    (v : x ≡ u [ZMOD (24*B:ℕ)]) (a : x ≡ q [ZMOD d]) :
    ok B d k u q = true := by
  apply List.all_eq_true.mpr
  intro f t
  apply bne_iff_ne.mpr
  by_cases b : predict B d k u f=0
  · rw [b,zero_mul];decide
  by_cases i : Glyph.result (f.F q) d=0
  · rw [i,mul_zero];decide
  rw [exact_value P o p l r e v t b,Glyph.result_eq o i,
    jacobiSym.mod_left,jacobiSym.mod_left (f.F q),(shift f a).eq]
  nlinarith only [sq_nonneg (jacobiSym (f.F q % d) d)]

end
end A366724.Lilac
#print axioms A366724.Lilac.shift
#print axioms A366724.Lilac.exact_value
#print axioms A366724.Lilac.compatible
end

/- LilacBridge -/
section
namespace A366724.Lilac
open Finset Ample
noncomputable section

variable {d n j k y m t : ℕ} {x u q z h : ℤ}

variable {f : Form} {B b c i : ℕ}

def joint (B d k : ℕ) (u v : ℤ) :=
  forms.all fun f ↦ predict B d k u f * predict B d (2*k) v f != -1

theorem linked {a v : ℤ} (P : B∣864) (o : Odd d) (p : d%3≠0) (l : 100≤x) (t : x<z)
    (r : k∈Glyph.ks) (R₁ : 2*k∈Glyph.ks)
    (e : R x=24*k*d*a^2) (g : R z=24*(↑(2*k:ℕ))*d*a^2)
    (j : x ≡ z [ZMOD d])
    (U : x ≡ u [ZMOD (24*B:ℕ)]) (V : z ≡ v [ZMOD (24*B:ℕ)]) :
    joint B d k u v=true := by
  apply List.all_eq_true.mpr
  intro f q
  apply bne_iff_ne.mpr
  by_cases h : predict B d k u f=0
  · rw [h,zero_mul];decide
  by_cases i : predict B d (2*k) v f=0
  · rw [i,mul_zero];decide
  rw [exact_value P o p l r e U q h,exact_value P o p (l.trans t.le) R₁ g V q i,
    jacobiSym.mod_left,jacobiSym.mod_left (f.F z),(shift f j).eq]
  nlinarith only [sq_nonneg (jacobiSym (f.F z % d) d)]

def rules (b c d k : ℕ) :=
  ∀ B : ℕ, B∣864 →
    ok B d k (b%(24*B):ℕ) (b%d:ℕ)=true ∧
    ok B d (2*k) (c%(24*B):ℕ) (c%d:ℕ)=true ∧
    (d∣c-b → joint B d k (b%(24*B):ℕ) (c%(24*B):ℕ)=true)

theorem apply_rules {w : ℕ} (l : 100≤b) (f : Jade.hit b c w)
    (s : w=t^2*(k*d)) (u : k∈Cairn.units) (o : Odd d) (p : d%3≠0) :
    rules b c d k := by
  have y : k ∈ Glyph.ks ∧ 2*k ∈ Glyph.ks := by
    simp only [Cairn.units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have bc : (b:ℤ)<c := by exact_mod_cast f.2.1
  have lb : 100≤(b:ℤ) := by exact_mod_cast l
  have e : R (b:ℤ)=24*k*d*(t:ℤ)^2 := by rw [f.2.2.1,s];push_cast;ring
  have g : R (c:ℤ)=24*(↑(2*k:ℕ))*d*(t:ℤ)^2 := by rw [f.2.2.2,s];push_cast;ring
  intro B P
  refine ⟨compatible P o p lb y.1 e (Fjord.cm _ _) (Fjord.cm _ _),
    compatible P o p (by omega) y.2 g (Fjord.cm _ _) (Fjord.cm _ _),?_⟩
  intro a
  have j : (b:ℤ) ≡ c [ZMOD d] := Int.modEq_iff_dvd.mpr (by
    rw [← Nat.cast_sub f.2.1.le];exact Int.ofNat_dvd.mpr a)
  exact linked P o p lb bc y.1 y.2 e g j (Fjord.cm _ _) (Fjord.cm _ _)

end
end A366724.Lilac
#print axioms A366724.Lilac.linked
#print axioms A366724.Lilac.apply_rules
end
