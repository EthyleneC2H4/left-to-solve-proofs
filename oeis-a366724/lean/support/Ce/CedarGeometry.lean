import CedarConditions
import ArkMinkowski
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity

/- CedarRoots -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

def oi (t : ℝ) := (t^2+2889*t-557402494)/768

structure Sky where
  x : ℝ
  y : ℝ
  z : ℝ
  xe : F x 1=0
  xl : -2992846502/100000 ≤ x
  xu : x ≤ -2992846501/100000
  ye : F y 1=0
  yl : 214667615/100000 ≤ y
  yu : y ≤ 214667616/100000
  ze : F z 1=0
  zl : 2778278885/100000 ≤ z
  zu : z ≤ 2778278886/100000

theorem exists_sky : Nonempty Sky := by
  let f (x : ℝ) := F x 1
  have ct : Continuous f := by unfold f F;continuity
  have vx : (0:ℝ) ∈ Set.Icc (f (-2992846502/100000)) (f (-2992846501/100000)) := by
    constructor <;> norm_num [f,F]
  obtain ⟨x,⟨xl,xu⟩,xe⟩ := intermediate_value_Icc
    (by norm_num : (-2992846502:ℝ)/100000 ≤ -2992846501/100000) ct.continuousOn vx
  have vy : (0:ℝ) ∈ Set.Icc (f (214667616/100000)) (f (214667615/100000)) := by
    constructor <;> norm_num [f,F]
  obtain ⟨y,⟨yl,yu⟩,ye⟩ := intermediate_value_Icc'
    (by norm_num : (214667615:ℝ)/100000 ≤ 214667616/100000) ct.continuousOn vy
  have vz : (0:ℝ) ∈ Set.Icc (f (2778278885/100000)) (f (2778278886/100000)) := by
    constructor <;> norm_num [f,F]
  obtain ⟨z,⟨zl,zu⟩,ze⟩ := intermediate_value_Icc
    (by norm_num : (2778278885:ℝ)/100000 ≤ 2778278886/100000) ct.continuousOn vz
  exact ⟨x,y,z,xe,xl,xu,ye,yl,yu,ze,zl,zu⟩

namespace Sky
variable (e : Sky)

theorem xb : |(-29928:ℝ)-e.x| ≤ 1 ∧ |(327926:ℝ)-oi e.x| ≤ 1 := by
  have h₁ := e.xl
  have h₂ := e.xu
  have a : 0 ≤ (e.x- -2992846502/100000)*(e.x- -2992846502/100000) :=
    mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₁)
  have b := mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)
  unfold oi
  rw [abs_le,abs_le]
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith only [h₁,h₂,a,b]

theorem yb : |(2147:ℝ)-e.y| ≤ 1 ∧ |(-711709:ℝ)-oi e.y| ≤ 1 := by
  have h₁ := e.yl
  have h₂ := e.yu
  have a : 0 ≤ (e.y-214667615/100000)*(e.y-214667615/100000) :=
    mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₁)
  have b := mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)
  unfold oi
  rw [abs_le,abs_le]
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith only [h₁,h₂,a,b]

theorem zb : |(27783:ℝ)-e.z| ≤ 1 ∧ |(383783:ℝ)-oi e.z| ≤ 1 := by
  have h₁ := e.zl
  have h₂ := e.zu
  have a : 0 ≤ (e.z-2778278885/100000)*(e.z-2778278885/100000) :=
    mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₁)
  have b := mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)
  unfold oi
  rw [abs_le,abs_le]
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith only [h₁,h₂,a,b]

def vol := (e.y-e.x)*(oi e.z-oi e.x)+(e.z-e.x)*(oi e.x-oi e.y)

theorem volume : 0 < e.vol ∧ e.vol < 61790500000 := by
  have r := abs_le.mp e.xb.2
  have s := abs_le.mp e.yb.2
  have t := abs_le.mp e.zb.2
  have j : 0 < e.y-e.x := by linarith only [e.xu,e.yl]
  have k : 0 < e.z-e.x := by linarith only [e.xu,e.zl]
  have l : 0 < oi e.z-oi e.x := by linarith
  have m : 0 < oi e.x-oi e.y := by linarith
  have a : e.y-e.x ≤ 3207515/100 := by linarith only [e.xl,e.yu]
  have b : e.z-e.x ≤ 5771127/100 := by linarith only [e.xl,e.zu]
  have c : oi e.z-oi e.x ≤ 55859 := by linarith
  have d : oi e.x-oi e.y ≤ 1039637 := by linarith
  have p := mul_le_mul a c l.le (by norm_num)
  have q := mul_le_mul b d m.le (by norm_num)
  unfold vol
  exact ⟨by positivity,by linarith only [p,q]⟩

end Sky

end
end A366724.Cedar
#print axioms A366724.Cedar.exists_sky
#print axioms A366724.Cedar.Sky.xb
#print axioms A366724.Cedar.Sky.yb
#print axioms A366724.Cedar.Sky.zb
#print axioms A366724.Cedar.Sky.volume
end

/- CedarReal -/
section
namespace A366724.Cedar
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

def image (r : ℝ) (a : Elm ℤ) : ℝ := a.x+r*a.y+oi r*a.z

theorem image_mul {r : ℝ} (f : F r 1=0) (a b : Elm ℤ) :
    image r (a*b)=image r a*image r b := by
  unfold F at f
  have h : 557402494-2889*r+768*oi r=r^2 := by unfold oi;ring
  have v : -226640510+352019*r+2890*oi r=r*oi r := by
    unfold oi
    linear_combination -f/768
  have s : 253784522172+1029550*r-352019*oi r=oi r^2 := by
    unfold oi
    linear_combination -(r+5779)*f/589824
  simp only [image,Elm.mul_def,Elm.prod]
  push_cast
  linear_combination (a.y:ℝ)*b.y*h+((a.y:ℝ)*b.z+a.z*(b.y:ℝ))*v+(a.z:ℝ)*b.z*s

theorem split_root {x y : ℝ} (hx : F x 1=0) (hy : F y 1=0) (z : x ≠ y) :
    x^2+x*y+y^2-x-y-836102296=0 := by
  apply mul_left_cancel₀ (sub_ne_zero.mpr z)
  unfold F at hx hy
  linear_combination hx-hy

namespace Sky
variable (e : Sky)

theorem pair : e.x < e.y ∧ e.y < e.z :=
  ⟨by linarith only [e.xu,e.yl],by linarith only [e.yu,e.zl]⟩

theorem formula (u v : ℝ) : (u-e.x*v)*(u-e.y*v)*(u-e.z*v)=F u v := by
  have q := split_root e.xe e.ye e.pair.1.ne
  have q' := split_root e.xe e.ze (e.pair.1.trans e.pair.2).ne
  have s : e.x+e.y+e.z=1 := by
    apply mul_left_cancel₀ (sub_ne_zero.mpr e.pair.2.ne)
    linear_combination q-q'
  have t : e.x*e.y+(e.x+e.y)*e.z= -836102296 := by
    linear_combination (e.x+e.y)*s-q
  have h := e.xe
  unfold F at h
  have r : e.x*e.y*e.z= -1784953119340 := by
    linear_combination h+e.x*t-e.x^2*s
  unfold F
  linear_combination -u^2*v*s+u*v^2*t-v^3*r

variable (P : Base)

theorem image_A (t : ℝ) : image t P.A=P.u-t*P.v := by
  simp [image,Base.A,alpha,sub_eq_add_neg]

theorem original : image e.x P.A*image e.y P.A*image e.z P.A=(P.w:ℝ)^2 := by
  rw [image_A,image_A,image_A,e.formula]
  have f := P.eqn
  unfold F at f ⊢
  exact_mod_cast f

theorem signs : 0 < image e.x P.A ∧
    ((0 < image e.y P.A ∧ 0 < image e.z P.A) ∨
     (image e.y P.A < 0 ∧ image e.z P.A < 0)) := by
  have h : 0 < image e.x P.A*image e.y P.A*image e.z P.A := by
    rw [original]
    have w : (0:ℝ)<P.w := by exact_mod_cast P.wp
    positivity
  have v : (0:ℝ)<P.v := by exact_mod_cast P.vp
  have s : image e.y P.A < image e.x P.A := by
    rw [image_A,image_A]
    exact sub_lt_sub_left (mul_lt_mul_of_pos_right e.pair.1 v) _
  have t : image e.z P.A < image e.y P.A := by
    rw [image_A,image_A]
    exact sub_lt_sub_left (mul_lt_mul_of_pos_right e.pair.2 v) _
  have w : 0 < image e.x P.A := by
    by_contra! z
    have u := s.le.trans z
    exact h.not_ge (mul_nonpos_of_nonneg_of_nonpos (mul_nonneg_of_nonpos_of_nonpos z u) (t.le.trans u))
  rw [mul_assoc] at h
  exact ⟨w,mul_pos_iff.mp (pos_of_mul_pos_right h w.le)⟩
end Sky

end
end A366724.Cedar
#print axioms A366724.Cedar.image_mul
#print axioms A366724.Cedar.Sky.formula
#print axioms A366724.Cedar.Sky.original
#print axioms A366724.Cedar.Sky.signs
end

/- CedarVolume -/
section
namespace A366724.Cedar
noncomputable section

open Ark (Space Mat short_vector)
open MeasureTheory
open scoped ENNReal

theorem size_box {u v t : ℝ} (a : 0 < u) (b : 0 < v) (c : 0 < t) :
    let w : Space := ![u,v,t]
    volume (Set.Icc (-w) w) = ENNReal.ofReal (u*v*t) * 2^3 := by
  dsimp only
  rw [Real.volume_Icc_pi,Fin.prod_univ_three]
  change ENNReal.ofReal (u- -u)*ENNReal.ofReal (v- -v)*ENNReal.ofReal (t- -t)=_
  have au : 0 ≤ u- -u := by linarith
  have av : 0 ≤ v- -v := by linarith
  rw [← ENNReal.ofReal_mul au,← ENNReal.ofReal_mul (mul_nonneg au av)]
  rw [show (u- -u)*(v- -v)*(t- -t)=u*v*t*2^3 by ring,ENNReal.ofReal_mul (by positivity),
    ENNReal.ofReal_pow (by norm_num)]
  norm_num

theorem box (A : Mat) {u v t : ℝ} (hp : 0 < u) (vp : 0 < v) (tp : 0 < t) (n : A.det ≠ 0)
    (h : |A.det| < u*v*t) :
    ∃ q : Fin 3 → ℤ, (∑ i, q i • A i) ≠ (0:Space) ∧
      |(∑ i, q i • A i) 0| ≤ u ∧ |(∑ i, q i • A i) 1| ≤ v ∧ |(∑ i, q i • A i) 2| ≤ t := by
  let w : Space := ![u,v,t]
  have b : ENNReal.ofReal |A.det| * 2^3 < volume (Set.Icc (-w) w) := by
    rw [size_box hp vp tp]
    exact (ENNReal.mul_lt_mul_iff_left (by norm_num) (by finiteness)).mpr
      ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr h)
  obtain ⟨q,y,x,z⟩ := short_vector A w n b
  exact ⟨q,y,abs_le.mpr ⟨x 0,z 0⟩,abs_le.mpr ⟨x 1,z 1⟩,abs_le.mpr ⟨x 2,z 2⟩⟩

open Elm

structure Height (P : Base) (H : ℕ) : Prop where
  pos : 0 < H
  enough : 61790500000^2*P.g^2 < H^3

def radius (H : ℕ) (P : Base) (r : ℝ) := Real.sqrt (H*|image r P.A|)

namespace Sky
variable (e : Sky) (P : Base) (p q : ℤ)

def rows : Mat :=
  ![![(P.w:ℝ),P.w,P.w],
    ![e.x-p,e.y-p,e.z-p],
    ![P.g*oi e.x-q,P.g*oi e.y-q,P.g*oi e.z-q]]

theorem detrows : (e.rows P p q).det=P.w*(P.g:ℝ)*e.vol := by
  rw [Matrix.det_fin_three]
  simp [rows,vol]
  ring

theorem eval_rows (n : Fin 3 → ℤ) :
    let d := vec P p q (n 0) (n 1) (n 2)
    (∑ i, n i • (e.rows P p q) i)=![image e.x d,image e.y d,image e.z d] := by
  dsimp only
  rw [Fin.sum_univ_three]
  funext i
  fin_cases i <;> simp [rows,vec,image,zsmul_eq_mul] <;> ring

theorem product {H : ℕ} :
    (radius H P e.x*radius H P e.y*radius H P e.z)^2=(H:ℝ)^3*P.w^2 := by
  unfold radius
  rw [mul_pow,mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity),
    Real.sq_sqrt (by positivity)]
  calc
    _ = (H:ℝ)^3*(|image e.x P.A| * |image e.y P.A| * |image e.z P.A|) := by ring
    _ = _ := by rw [← abs_mul,← abs_mul,original,abs_of_nonneg (sq_nonneg _)]

theorem size {H : ℕ} (h : Height P H) :
    |(e.rows P p q).det| < radius H P e.x*radius H P e.y*radius H P e.z := by
  have g : (0:ℝ)<P.g := by exact_mod_cast P.pos
  have n : (0:ℝ)<P.w := by exact_mod_cast P.wp
  have l : (61790500000:ℝ)^2*P.g^2 < (H:ℝ)^3 := by exact_mod_cast h.enough
  have b := pow_lt_pow_left₀ e.volume.2 e.volume.1.le (by decide : 2 ≠ 0)
  apply lt_of_pow_lt_pow_left₀ 2 (by unfold radius;positivity)
  rw [detrows,sq_abs,mul_pow,mul_pow,product]
  calc
    _ = e.vol^2*P.g^2*(P.w:ℝ)^2 := by ring
    _ < _ := mul_lt_mul_of_pos_right ((mul_lt_mul_of_pos_right b (by positivity : (0:ℝ)<P.g^2)).trans l)
      (by positivity)
end Sky

end
end A366724.Cedar
#print axioms A366724.Cedar.box
#print axioms A366724.Cedar.Sky.detrows
#print axioms A366724.Cedar.Sky.eval_rows
#print axioms A366724.Cedar.Sky.product
#print axioms A366724.Cedar.Sky.size
end

/- CedarTiny -/
section
namespace A366724.Cedar
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

variable {e : Sky}

theorem bounded_image {r : ℝ} (f : F r 1=0) (v : P.A*a=d^2)
    (t : |image r d| ≤ radius H P r) :
    |image r P.A| * |image r a| ≤ |image r P.A| * H ∧ 0 ≤ image r P.A*image r a := by
  have u : image r P.A*image r a=(image r d)^2 := by
    rw [← image_mul f,v,_root_.sq,image_mul f,_root_.sq]
  have j := pow_le_pow_left₀ (abs_nonneg _) t 2
  rw [sq_abs,radius,Real.sq_sqrt (by positivity),mul_comm (H:ℝ)] at j
  rw [← abs_mul,u,abs_of_nonneg (sq_nonneg _)]
  exact ⟨j,sq_nonneg _⟩

theorem same_sign {r : ℝ} (f : F r 1=0) (v : P.A*a=d^2)
    (t : |image r d| ≤ radius H P r) (h : 0 < image r P.A) :
    0 ≤ image r a ∧ image r a ≤ H := by
  obtain ⟨u,j⟩ := bounded_image f v t
  exact ⟨nonneg_of_mul_nonneg_right j h,
    (le_abs_self _).trans (le_of_mul_le_mul_left u (abs_pos.mpr h.ne'))⟩

theorem other_sign {r : ℝ} (f : F r 1=0) (v : P.A*a=d^2)
    (t : |image r d| ≤ radius H P r) (h : image r P.A < 0) :
    -(H:ℝ) ≤ image r a ∧ image r a ≤ 0 := by
  obtain ⟨u,j⟩ := bounded_image f v t
  refine ⟨(abs_le.mp (le_of_mul_le_mul_left u (abs_pos.mpr h.ne))).1,?_⟩
  by_contra! z
  exact j.not_gt (mul_neg_of_neg_of_pos h z)

theorem Sky.short (e : Sky) (h : Height P H) :
    ∃ d : Elm ℤ, Member P d ∧ d ≠ 0 ∧ |image e.x d| ≤ radius H P e.x ∧
      |image e.y d| ≤ radius H P e.y ∧ |image e.z d| ≤ radius H P e.z := by
  obtain ⟨u,v,l⟩ := lattice P
  have vp := h.pos
  obtain ⟨a,b⟩ := e.signs P
  have yn : image e.y P.A ≠ 0 := b.elim (fun f ↦ f.1.ne') (fun f ↦ f.1.ne)
  have zn : image e.z P.A ≠ 0 := b.elim (fun f ↦ f.2.ne') (fun f ↦ f.2.ne)
  have s := e.volume.1
  have w := P.wp
  have g := P.pos
  have ne : (e.rows P u v).det ≠ 0 := by rw [Sky.detrows];positivity
  obtain ⟨z,n,k,t,f⟩ := box _ (by unfold radius;positivity) (by unfold radius;positivity)
    (by unfold radius;positivity) ne (e.size P u v h)
  let d := vec P u v (z 0) (z 1) (z 2)
  have j : (∑ i, z i • (e.rows P u v) i)=![image e.x d,image e.y d,image e.z d] :=
    e.eval_rows _ _ _ _
  rw [j] at n k t f
  refine ⟨d,l _ _ _,?_,k,t,f⟩
  intro r
  apply n
  rw [r]
  funext i
  fin_cases i <;> simp [image,zero_def]

structure Tiny (e : Sky) (H : ℕ) (a : Elm ℤ) : Prop where
  x : 0 ≤ image e.x a ∧ image e.x a ≤ H
  yz :
    ((0 ≤ image e.y a ∧ image e.y a ≤ H) ∧ (0 ≤ image e.z a ∧ image e.z a ≤ H)) ∨
    ((-(H:ℝ) ≤ image e.y a ∧ image e.y a ≤ 0) ∧ (-(H:ℝ) ≤ image e.z a ∧ image e.z a ≤ 0))

theorem representative (h : Height P H) :
    ∃ a d : Elm ℤ, Block P a ∧ P.A*a=d^2 ∧ d ≠ 0 ∧ ∃ e : Sky, Tiny e H a := by
  obtain ⟨e⟩ := exists_sky
  obtain ⟨d,t,n,p,q,r⟩ := e.short h
  obtain ⟨a,b,v⟩ := t.produce
  obtain ⟨x,yz⟩ := e.signs P
  refine ⟨a,d,b,v,n,e,same_sign e.xe v p x,?_⟩
  rcases yz with ⟨y,z⟩|⟨y,z⟩
  · exact .inl ⟨same_sign e.ye v q y,same_sign e.ze v r z⟩
  exact .inr ⟨other_sign e.ye v q y,other_sign e.ze v r z⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.Sky.short
#print axioms A366724.Cedar.representative
end

/- CedarFrame -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

variable {e : Sky}
theorem rounding {r s u v : ℝ} (p : |r-s| ≤ 1) (q : |u-v| ≤ 1) (a b c : ℝ) :
    |(a+r*b+u*c)-(a+s*b+v*c)| ≤ |b|+|c| := by
  rw [show (a+r*b+u*c)-(a+s*b+v*c)=(r-s)*b+(u-v)*c by ring]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) p
  rw [abs_mul];exact mul_le_of_le_one_left (abs_nonneg _) q


theorem frame (t : Tiny e H a) : ∃ o, low H a.y a.z o ≤ a.x ∧ a.x ≤ high H a.y a.z o := by
  obtain ⟨x₁,x₂⟩ := abs_le.mp (rounding e.xb.1 e.xb.2 a.x a.y a.z)
  obtain ⟨y₁,y₂⟩ := abs_le.mp (rounding e.yb.1 e.yb.2 a.x a.y a.z)
  obtain ⟨z₁,z₂⟩ := abs_le.mp (rounding e.zb.1 e.zb.2 a.x a.y a.z)
  obtain ⟨⟨l,u⟩,q⟩ := t
  unfold image at l u q
  rcases q with ⟨⟨r,s⟩,j,k⟩|⟨⟨r,s⟩,j,k⟩
  · refine ⟨true,?_⟩
    simp only [low,high,if_true,max_le_iff,le_min_iff]
    refine ⟨⟨?_,?_,?_⟩,?_,?_,?_⟩ <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
      linarith only [x₁,x₂,y₁,y₂,z₁,z₂,l,u,r,s,j,k]
  refine ⟨false,?_⟩
  simp only [low,high,Bool.false_eq_true,if_false,max_le_iff,le_min_iff]
  refine ⟨⟨?_,?_,?_⟩,?_,?_,?_⟩ <;> apply (Int.cast_le (R:=ℝ)).mp <;> push_cast <;>
    linarith only [x₁,x₂,y₁,y₂,z₁,z₂,l,u,r,s,j,k]

theorem frame_limits {x y z : ℤ} {o : Bool}
    (l : low H y z o ≤ x) (u : x ≤ high H y z o) :
    |57711*y+55857*z| ≤ 2*H+2*(|y|+|z|) ∧
    |6439*y-2135127*z| ≤ 4*H+4*(|y|+|z|) := by
  cases o <;> simp only [low,high,Bool.false_eq_true,if_false,if_true,max_le_iff,le_min_iff] at l u <;>
    rw [abs_le,abs_le] <;> refine ⟨⟨?_,?_⟩,?_,?_⟩ <;> linarith

theorem frame_bounds {x y z : ℤ} {o : Bool}
    (l : low H y z o ≤ x) (u : x ≤ high H y z o) :
    |y| ≤ ((H/24000+1:ℕ):ℤ) ∧ |z| ≤ ((H/450000+1:ℕ):ℤ) := by
  obtain ⟨i,j⟩ := frame_limits l u
  rw [abs_le] at i j
  have v : 24000*|y| ≤ H ∧ 450000*|z| ≤ H := by
    rcases le_total 0 y with b|b <;> rcases le_total 0 z with c|c
    · rw [abs_of_nonneg b,abs_of_nonneg c] at i j ⊢
      constructor <;> linarith
    · rw [abs_of_nonneg b,abs_of_nonpos c] at i j ⊢
      constructor <;> linarith
    · rw [abs_of_nonpos b,abs_of_nonneg c] at i j ⊢
      constructor <;> linarith
    rw [abs_of_nonpos b,abs_of_nonpos c] at i j ⊢
    constructor <;> linarith
  omega

theorem enter (h : OddU P) (t : Tiny e H a) (r : Block P a)
    (y : P.A*a=d^2) (n : d ≠ 0) (v : ¬(a.y=0 ∧ a.z=0)) :
    Inside P.g H a.x a.y a.z := by
  obtain ⟨o,l,u⟩ := frame t
  obtain ⟨yb,zb⟩ := frame_bounds l u
  exact ⟨v,allowed h r,r.content.2,yb,zb,⟨o,l,u⟩,norm_square y n⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.frame
#print axioms A366724.Cedar.frame_limits
#print axioms A366724.Cedar.frame_bounds
#print axioms A366724.Cedar.enter
end

/- CedarLedger -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P : Base} {H : ℕ} {a b d : Elm ℤ}

def Exhausted := Covered 1 15630000 (classified 1) ∧ Covered 3 32511000 (classified 3)

theorem heights (h : OddU P) (f : Exhausted) :
    ∃ H, Height P H ∧ Covered P.g H (classified P.g) := by
  rcases h.group with e|e
  · exact ⟨15630000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.1⟩
  exact ⟨32511000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2⟩

theorem collapse (f : Exhausted) (P : Base) (h : P.u%2=1) :
    ∃ x : ℤ, ∃ b, P.A*emb x=b^2 ∧ b ≠ 0 := by
  obtain ⟨H,v,z⟩ := heights h f
  obtain ⟨a,d,r,y,n,e,t⟩ := representative v
  have b : a.y=0 ∧ a.z=0 := by
    by_contra w
    exact necessary h (link r) (z _ _ _ (enter h t r y n w))
  have u : emb a.x=a := Elm.ext rfl b.1.symm b.2.symm
  exact ⟨a.x,d,by rw [u];exact y,n⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.heights
#print axioms A366724.Cedar.collapse
end
