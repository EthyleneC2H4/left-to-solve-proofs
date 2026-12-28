import BriarAllowed
import BriarBisect
import BriarScreen
import ArkMinkowski
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity

/- BriarRoots -/
section
/-! Rational intervals for the real root and the real and imaginary parts of a complex root. -/
namespace A366724.Briar
open Elm

structure Sky where
  t : ℝ
  s : ℝ
  cubic : F t 1=0
  quad : 4*s^2=3*t^2-2*t-504870241
  tl : 14143377562/1000000 ≤ t
  tu : t ≤ 14143377563/1000000
  sl : 48787000/10000 ≤ s
  su : s ≤ 48787002/10000

theorem exists_sky : Nonempty Sky := by
  let p (x : ℝ) := F x 1
  have ct : Continuous p := by unfold p F;continuity
  have v : (0:ℝ) ∈ Set.Icc (p (14143377562/1000000)) (p (14143377563/1000000)) := by
    constructor <;> norm_num [p,F]
  obtain ⟨x,⟨l,u⟩,h⟩ := intermediate_value_Icc
    (by norm_num : (14143377562:ℝ)/1000000 ≤ 14143377563/1000000) ct.continuousOn v
  let s := Real.sqrt ((3*x^2-2*x-504870241)/4)
  have q : 0 ≤ (3*x^2-2*x-504870241)/4 := by nlinarith
  have r : 4*s^2=3*x^2-2*x-504870241 := by unfold s;rw [Real.sq_sqrt q];ring
  have sp : 0 ≤ s := Real.sqrt_nonneg _
  refine ⟨x,s,h,r,l,u,?_,?_⟩
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 14143377562/1000000) l 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ x) u 2]

namespace Sky
noncomputable section
variable (e : Sky)

def r := (1-e.t)/2
def u := (e.t^2-5143*e.t-84143358)/96
def v := (-1-e.u)/2
def w := -(e.t+5142)*e.s/96

theorem tb : 14143 ≤ e.t ∧ e.t ≤ 14144 := by constructor <;> linarith [e.tl,e.tu]
theorem sb : 4878 ≤ e.s ∧ e.s ≤ 4879 := by constructor <;> linarith [e.sl,e.su]
theorem rb : -7072 ≤ e.r ∧ e.r ≤ -7071 := by unfold r;constructor <;> linarith [e.tl,e.tu]
theorem ub : 449503 ≤ e.u ∧ e.u ≤ 449504 := by
  have a := e.tl
  have b := e.tu
  unfold u
  constructor
  · nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 14143377562/1000000) a 2]
  nlinarith [pow_le_pow_left₀ (by linarith : 0 ≤ e.t) b 2]
theorem vb : -224753 ≤ e.v ∧ e.v ≤ -224752 := by
  unfold v;constructor <;> linarith [e.ub.1,e.ub.2]
theorem wb : -980079 ≤ e.w ∧ e.w ≤ -980078 := by
  have a := mul_le_mul e.tl e.sl (by norm_num) (by linarith [e.tl])
  have b := mul_le_mul e.tu e.su (by linarith [e.sl]) (by norm_num)
  unfold w
  constructor <;> linarith [e.sl,e.su]

def vol := (e.r-e.t)*e.w-(e.v-e.u)*e.s
theorem vol_bounds : 24070000000 < e.vol ∧ e.vol < 24084000000 := by
  have u : 21213 ≤ e.t-e.r := by linarith [e.tb.1,e.rb.2]
  have v : e.t-e.r ≤ 21216 := by linarith [e.tb.2,e.rb.1]
  have w : 674255 ≤ e.u-e.v := by linarith [e.ub.1,e.vb.2]
  have z : e.u-e.v ≤ 674258 := by linarith [e.ub.2,e.vb.1]
  have a := mul_le_mul u (neg_le_neg e.wb.2) (by norm_num) (by linarith)
  have b := mul_le_mul w e.sb.1 (by norm_num) (by linarith)
  have c := mul_le_mul v (neg_le_neg e.wb.1) (by linarith [e.wb.2]) (by norm_num)
  have d := mul_le_mul z e.sb.2 (by linarith [e.sb.1]) (by norm_num)
  unfold vol
  constructor <;> linarith only [a,b,c,d]

end
end Sky
end A366724.Briar
#print axioms A366724.Briar.exists_sky
#print axioms A366724.Briar.Sky.vol_bounds
end

/- BriarEmbeddings -/
section
namespace A366724.Briar.Sky
open Elm
noncomputable section

variable (e : Sky)

def a (p : Elm ℤ) : ℝ := p.x+e.t*p.y+e.u*p.z
def b (p : Elm ℤ) : ℝ := p.x+e.r*p.y+e.v*p.z
def c (p : Elm ℤ) : ℝ := e.s*p.y+e.w*p.z
def mag (p : Elm ℤ) : ℝ := (e.b p)^2+(e.c p)^2

theorem root : e.t^3-e.t^2-126217560*e.t-1043829712404=0 := by simpa [F] using e.cubic

theorem mult_a (p q : Elm ℤ) : e.a (p*q)=e.a p*e.a q := by
  have t : 84143358+5143*e.t+96*e.u=e.t^2 := by unfold u;ring
  have l : 6366297558+162801*e.t-5142*e.u=e.t*e.u := by
    unfold u
    linear_combination -e.root/96
  have h : -539361953732+57595571*e.t-162802*e.u=e.u^2 := by
    unfold u
    linear_combination -(e.t-10285)*e.root/9216
  simp only [a,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mult_b (p q : Elm ℤ) : e.b (p*q)=e.b p*e.b q-e.c p*e.c q := by
  have t : 84143358+5143*e.r+96*e.v=e.r^2-e.s^2 := by
    unfold v u r
    linear_combination e.quad/4
  have l : 6366297558+162801*e.r-5142*e.v=e.r*e.v-e.s*e.w := by
    unfold v u w r
    linear_combination -(e.t+5142)*e.quad/384-e.root/96
  have h : -539361953732+57595571*e.r-162802*e.v=e.v^2-e.w^2 := by
    unfold v u w r
    linear_combination (e.t+5142)^2*e.quad/36864+(e.t+20569)*e.root/18432
  simp only [b,c,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mult_c (p q : Elm ℤ) : e.c (p*q)=e.b p*e.c q+e.c p*e.b q := by
  have t : 5143*e.s+96*e.w=2*e.r*e.s := by unfold w r;ring
  have l : 162801*e.s-5142*e.w=e.r*e.w+e.s*e.v := by unfold v u w r;ring
  have h : 57595571*e.s-162802*e.w=2*e.v*e.w := by
    unfold v u w
    linear_combination -e.s*e.root/9216
  simp only [b,c,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mag_mul (p q : Elm ℤ) : e.mag (p*q)=e.mag p*e.mag q := by
  unfold mag
  rw [mult_b,mult_c]
  ring

theorem original (P : Base) : e.a P.A*e.mag P.A=(P.w:ℝ)^2 := by
  have h := congrArg (Int.castRingHom ℝ) P.eqn
  simp only [F,Int.coe_castRingHom,map_sub,map_mul,map_pow,map_ofNat] at h
  simp only [mag,a,b,c,Base.A,alpha,v,w,u,r]
  push_cast
  linear_combination h - (P.v:ℝ)^2*(-(P.u:ℝ)+P.v*e.t)*e.quad/4 - (P.v:ℝ)^3*e.root

theorem alpha_positive (P : Base) : 0 < e.a P.A ∧ 0 < e.mag P.A := by
  have y : 0 < (P.w:ℝ) := by exact_mod_cast P.wp
  have z : 0 < e.a P.A*e.mag P.A := by rw [original];positivity
  have k : 0 ≤ e.mag P.A := by unfold mag;positivity
  have h := pos_of_mul_pos_left z k
  exact ⟨h,pos_of_mul_pos_right z h.le⟩

end
end A366724.Briar.Sky
#print axioms A366724.Briar.Sky.original
#print axioms A366724.Briar.Sky.mag_mul
end

/- BriarBody -/
section
/-! The box in the three embedding coordinates. -/
namespace A366724.Briar
open Elm
open A366724.Ark (Mat box)
noncomputable section

structure Height (P : Base) (H : ℕ) : Prop where
  pos : 0 < H
  volume : 580039056000000000000*P.g^2 < H^3

structure Tiny (e : Sky) (H : ℕ) (a : Elm ℤ) : Prop where
  nonneg : 0 ≤ e.a a
  real_le : e.a a ≤ H
  re : |e.b a| ≤ 2*H
  im : |e.c a| ≤ 2*H

namespace Sky

variable (e : Sky) (P : Base) (p q : ℤ)

def rows : Mat :=
  ![![(P.w:ℝ),P.w,0],
    ![e.t-p,e.r-p,e.s],
    ![P.g*e.u-q,P.g*e.v-q,P.g*e.w]]

theorem detrows :
    (e.rows P p q).det = P.w*(P.g:ℝ)*e.vol := by
  rw [Matrix.det_fin_three]
  simp [rows,vol]
  ring

theorem eval_rows (z : Fin 3 → ℤ) :
    let d := vec P p q (z 0) (z 1) (z 2)
    (∑ i, z i • (e.rows P p q) i)=![e.a d,e.b d,e.c d] := by
  dsimp only
  rw [Fin.sum_univ_three]
  funext i
  fin_cases i <;> simp [rows,vec,a,b,c,zsmul_eq_mul] <;> ring

def width (H : ℕ) := Real.sqrt (H*e.a P.A)
def radius (H : ℕ) := Real.sqrt (H*Real.sqrt (e.mag P.A))

theorem size {H : ℕ} (v : Height P H) :
    |(e.rows P p q).det| < e.width P H*(e.radius P H)^2 := by
  have u := e.vol_bounds
  have g : (0:ℝ)<P.g := by exact_mod_cast P.pos
  have n : (0:ℝ)<P.w := by exact_mod_cast P.wp
  have h : (0:ℝ)<H := by exact_mod_cast v.pos
  have l : (580039056000000000000:ℝ)*P.g^2 < (H:ℝ)^3 := by exact_mod_cast v.volume
  obtain ⟨r,a⟩ := e.alpha_positive P
  rw [detrows]
  have w : (e.width P H*(e.radius P H)^2)^2 = (H:ℝ)^3*P.w^2 := by
    unfold width radius
    rw [Real.sq_sqrt (by positivity),mul_pow,Real.sq_sqrt (by positivity),
      mul_pow,Real.sq_sqrt a.le,← e.original]
    ring
  have k : e.vol^2 < 580039056000000000000 := by nlinarith [u.1,u.2]
  have x : |P.w*(P.g:ℝ)*e.vol|^2 < (e.width P H*(e.radius P H)^2)^2 := by
    rw [w,sq_abs,mul_pow,mul_pow]
    have y := mul_lt_mul_of_pos_left k (show 0 < (P.g:ℝ)^2 by positivity)
    rw [mul_comm ((P.g:ℝ)^2) 580039056000000000000] at y
    rw [mul_assoc,mul_comm ((P.w:ℝ)^2)]
    exact mul_lt_mul_of_pos_right (y.trans l) (by positivity)
  exact lt_of_pow_lt_pow_left₀ 2 (by unfold width radius;positivity) x

variable {P} {H : ℕ}
theorem short (h : Height P H) :
    ∃ d : Elm ℤ, Member P d ∧ d ≠ 0 ∧ |e.a d| ≤ e.width P H ∧
      |e.b d| ≤ e.radius P H ∧ |e.c d| ≤ e.radius P H := by
  obtain ⟨u,v,l⟩ := lattice P
  have vp := h.pos
  obtain ⟨a,b⟩ := e.alpha_positive P
  have s := e.vol_bounds.1
  have w := P.wp
  have g := P.pos
  have ne : (e.rows P u v).det ≠ 0 := by
    rw [detrows]
    have : 0 < e.vol := by linarith
    positivity
  obtain ⟨z,n,k,t,f⟩ := box _ (by unfold width;positivity) (by unfold radius;positivity)
    ne (e.size P u v h)
  let d := vec P u v (z 0) (z 1) (z 2)
  have j : (∑ i, z i • (e.rows P u v) i)=![e.a d,e.b d,e.c d] := e.eval_rows _ _ _ _
  rw [j] at n k t f
  refine ⟨d,l _ _ _,?_,k,t,f⟩
  intro r
  apply n
  rw [r]
  funext i
  fin_cases i <;> simp [Sky.a,Sky.b,Sky.c,zero_def]

end Sky
end
end A366724.Briar
#print axioms A366724.Briar.Sky.short
end

/- BriarTiny -/
section
namespace A366724.Briar
open Elm
noncomputable section

variable {P : Base} {e : Sky} {H : ℕ} {d q : Elm ℤ}

theorem tiny (y : P.A*q=d^2)
    (r : |e.a d| ≤ e.width P H) (s : |e.b d| ≤ e.radius P H) (t : |e.c d| ≤ e.radius P H) :
    Tiny e H q := by
  obtain ⟨a,b⟩ := e.alpha_positive P
  rw [sq] at y
  have u : e.a P.A*e.a q=(e.a d)^2 := by rw [← e.mult_a,y,e.mult_a,sq]
  have v : e.mag P.A*e.mag q=(e.mag d)^2 := by rw [← e.mag_mul,y,e.mag_mul,sq]
  have j := pow_le_pow_left₀ (abs_nonneg _) r 2
  rw [sq_abs,Sky.width,Real.sq_sqrt (by positivity),← u,mul_comm (H:ℝ)] at j
  have k := pow_le_pow_left₀ (abs_nonneg _) s 2
  have l := pow_le_pow_left₀ (abs_nonneg _) t 2
  rw [sq_abs,Sky.radius,Real.sq_sqrt (by positivity)] at k l
  have x : e.mag d ≤ 2*H*Real.sqrt (e.mag P.A) := by
    rw [Sky.mag];linarith only [k,l]
  have z := pow_le_pow_left₀ (show 0 ≤ e.mag d by unfold Sky.mag;positivity) x 2
  rw [← v,mul_pow,Real.sq_sqrt b.le,mul_comm (e.mag P.A)] at z
  have g := le_of_mul_le_mul_right z b
  unfold Sky.mag at g
  exact ⟨nonneg_of_mul_nonneg_right (u.symm ▸ sq_nonneg _) a,le_of_mul_le_mul_left j a,
    by nlinarith [sq_abs (e.b q),sq_nonneg (e.c q)],
    by nlinarith [sq_abs (e.c q),sq_nonneg (e.b q)]⟩

theorem representative (h : Height P H) :
    ∃ a d : Elm ℤ, Block P a ∧ P.A*a=d^2 ∧ d ≠ 0 ∧ ∃ e : Sky, Tiny e H a := by
  obtain ⟨k⟩ := exists_sky
  obtain ⟨z,w,n,u,v,t⟩ := k.short h
  obtain ⟨a,b,m⟩ := w.produce
  exact ⟨a,z,b,m,n,k,tiny m u v t⟩

end
end A366724.Briar
#print axioms A366724.Briar.representative
end

/- BriarRange -/
section
/-! Convert embedding bounds to the integral boxes certified by BriarScreen. -/
namespace A366724.Briar
open Elm

theorem rounding {r s u v : ℝ} (p : |r-s| ≤ 1) (q : |u-v| ≤ 1) (a b c : ℝ) :
    |(a+r*b+u*c)-(a+s*b+v*c)| ≤ |b|+|c| := by
  rw [show (a+r*b+u*c)-(a+s*b+v*c)=(r-s)*b+(u-v)*c by ring]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) p
  rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) q

structure Frame (H : ℕ) (x y z : ℤ) : Prop where
  i : |4879*y-980079*z| ≤ 2*H+(|y|+|z|)
  o : low H y z ≤ x
  c : x ≤ high H y z

variable {P : Base} {e : Sky} {H : ℕ} {a d : Elm ℤ}

theorem frame (h : Tiny e H a) : Frame H a.x a.y a.z := by
  have x := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.tb.1,e.tb.2] :
    |(14143:ℝ)-e.t| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.ub.1,e.ub.2] :
    |(449504:ℝ)-e.u| ≤ 1) a.x a.y a.z)
  have y := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.rb.1,e.rb.2] :
    |(-7071:ℝ)-e.r| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.vb.1,e.vb.2] :
    |(-224752:ℝ)-e.v| ≤ 1) a.x a.y a.z)
  have z := abs_le.mp (rounding (by rw [abs_le];constructor <;> linarith [e.sb.1,e.sb.2] :
    |(4879:ℝ)-e.s| ≤ 1) (by rw [abs_le];constructor <;> linarith [e.wb.1,e.wb.2] :
    |(-980079:ℝ)-e.w| ≤ 1) 0 a.y a.z)
  obtain ⟨u,v,w,t⟩ := h
  rw [abs_le] at w t
  unfold Sky.a at u v
  unfold Sky.b at w
  unfold Sky.c at t
  constructor
  · rw [abs_le];constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;>
      push_cast <;> linarith only [z.1,z.2,t.1,t.2]
  · rw [low,max_le_iff]
    constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
      linarith only [x.1,y.1,u,w.1]
  rw [high,le_min_iff]
  constructor <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
    linarith only [x.2,y.2,v,w.2]

theorem Frame.bounds {x b c : ℤ} (v : Frame H x b c) :
    |b| ≤ ((H/5500+1:ℕ):ℤ) ∧ |c| ≤ ((H/410000+1:ℕ):ℤ) := by
  obtain ⟨i,l,u⟩ := v
  rw [low,max_le_iff] at l
  rw [high,le_min_iff] at u
  rw [abs_le] at i
  rcases le_total 0 b with h|h <;> rcases le_total 0 c with j|j
  · rw [abs_of_nonneg h,abs_of_nonneg j] at *
    omega
  · rw [abs_of_nonneg h,abs_of_nonpos j] at *
    omega
  · rw [abs_of_nonpos h,abs_of_nonneg j] at *
    omega
  rw [abs_of_nonpos h,abs_of_nonpos j] at *
  omega

theorem box_inside (odd : OddU P) (h : Block P a) (y : P.A*a=d^2) (n : d ≠ 0) (t : Tiny e H a)
    (v : ¬(a.y=0 ∧ a.z=0)) : Inside P.g H a.x a.y a.z := by
  have r := frame t
  exact ⟨v,allowed odd h,h.content.2,r.bounds.1,r.bounds.2,r.i,⟨r.o,r.c⟩,norm_square y n⟩

end A366724.Briar
#print axioms A366724.Briar.box_inside
end

/- BriarLedger -/
section
namespace A366724.Briar
open Finset 
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

def Exhausted := Covered 1 8340000 (classified 1) ∧ Covered 3 17350000 (classified 3)

theorem heights (h : OddU P) (f : Exhausted) :
    ∃ H, Height P H ∧ Covered P.g H (classified P.g) := by
  rcases h.group with e|e
  · exact ⟨8340000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.1⟩
  exact ⟨17350000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2⟩

theorem collapse (f : Exhausted) (P : Base) (h : P.u%2=1) :
    ∃ x : ℤ, ∃ b, P.A*emb x=b^2 ∧ b ≠ 0 := by
  obtain ⟨H,v,z⟩ := heights h f
  obtain ⟨a,d,r,y,n,e,t⟩ := representative v
  have b : a.y=0 ∧ a.z=0 := by
    by_contra w
    exact necessary (link r) (z _ _ _ (box_inside h r y n t w))
  have u : emb a.x=a := Elm.ext rfl b.1.symm b.2.symm
  exact ⟨a.x,d,by rw [u];exact y,n⟩

theorem scalars (f : Exhausted) : Scalars := collapse f

end
end A366724.Briar
#print axioms A366724.Briar.heights
#print axioms A366724.Briar.collapse
end
