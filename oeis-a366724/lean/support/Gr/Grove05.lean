import Grove04
import Grove02
import OrchidBound
import Grove01
import Grove03

/- SeamRaw -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind
def Raw (z : GroveRind.Basis) (d : ℂ) (K : ℝ) (x : ℂ) := Stamp z (d*x) K

structure Signed (z : GroveRind.Basis) (q : ℂ) (H : ℝ) (x w : ℂ) : Prop where
  bound : 1 ≤ H
  nz : q ≠ 0
  one : Raw z q H 1
  num : Raw z q H x
  vel : Raw z (q^2) (H^2) w

def Height (z : GroveRind.Basis) (H : ℝ) (x w : ℂ) := ∃ q, Signed z q H x w

namespace Raw
variable {z : GroveRind.Basis} {p q x y : ℂ} {H K : ℝ}

theorem fit (a : Raw z p H x) (e : p=q) (s : H ≤ K) : Raw z q K x :=
  e ▸ Stamp.mono a s

theorem widen (a : Raw z p H x) (s : H ≤ K) : Raw z p K x := Stamp.mono a s

theorem add (a : Raw z p H x) (b : Raw z p K y) : Raw z p (H+K) (x+y) := by
  rw [Raw,mul_add]
  exact Stamp.plus a b

theorem sub (a : Raw z p H x) (b : Raw z p K y) : Raw z p (H+K) (x-y) := by
  rw [Raw,mul_sub]
  exact Stamp.diff a b

theorem mul (a : Raw z p H x) (b : Raw z q K y) : Raw z (p*q) (H*K) (x*y) := by
  rw [Raw,mul_mul_mul_comm]
  exact Stamp.times a b

theorem lift (a : Raw z p H x) (b : Raw z q K 1) : Raw z (p*q) (H*K) x := by
  simpa only [mul_one] using a.mul b

theorem pow (a : Raw z p H x) (n : ℕ) : Raw z (p^n) (H^n) (x^n) := by
  rw [Raw,← mul_pow]
  exact Stamp.power a n

theorem scalar (a : Raw z p H x) (n : ℕ) : Raw z p ((n:ℝ)*H) (n*x) := by
  rw [Raw,mul_left_comm]
  exact Stamp.times_nat a n

theorem twice (a : Raw z p H x) : Raw z p (2*H) (2*x) := by
  simpa using a.scalar 2

theorem triple (a : Raw z p H x) : Raw z p (3*H) (3*x) := by
  simpa using a.scalar 3

theorem four (a : Raw z p H x) : Raw z p (4*H) (4*x) := by
  simpa using a.scalar 4

theorem neg (a : Raw z p H x) : Raw z p H (-x) := by
  have k : Raw z p 0 0 := by rw [Raw,mul_zero];exact stamp_zero _
  simpa only [zero_add,zero_sub] using k.sub a

theorem clear (a : Stamp z x H) : Raw z 1 H x := by rwa [Raw,one_mul]
end Raw

variable {z : GroveRind.Basis} {p q x y u w : ℂ} {H K : ℝ}

theorem Signed.one2 (a : Signed z p H x w) : Raw z (p^2) (H^2) 1 := by
  simpa only [one_pow] using a.one.pow 2

theorem Signed.linear (a : Signed z p H x w) : Raw z (p^2) (H^2) x := by
  simpa only [sq] using a.num.lift a.one

theorem Signed.raise (a : Signed z p H x w) (k : H ≤ K) : Signed z p K x w :=
  ⟨a.bound.trans k,a.nz,a.one.widen k,a.num.widen k,
    a.vel.widen (pow_le_pow_left₀ (zero_le_one.trans a.bound) k 2)⟩

theorem tiny (z : GroveRind.Basis) : Height z 1 0 0 :=
  ⟨1,le_rfl,one_ne_zero,by rw [Raw,mul_one];exact stamp_one _,
    by rw [Raw,mul_zero];exact (stamp_zero _).mono zero_le_one,
    by rw [Raw,mul_zero,one_pow];exact (stamp_zero _).mono zero_le_one⟩

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.Raw.fit
#print axioms A366724.GroveSeam.Raw.mul
#print axioms A366724.GroveSeam.Signed.linear
#print axioms A366724.GroveSeam.tiny
end

/- SeamCoeff -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind
def block (q : ℂ) := (den:ℂ)^2*q^2
def height (K : ℝ) := 16*(den:ℝ)^2*K^2

variable {z : GroveRind.Basis} {a b c : ℚ} {q y u : ℂ} {K : ℝ}

structure Table (z : GroveRind.Basis) (q : ℂ) (K : ℝ) (a b c : ℚ) (y u : ℂ) : Prop where
  zero : Raw z (block q) (height K) 1
  n0 : Raw z (block q) (height K) y
  n1 : Raw z (block q) (height K) (GroveSeam.n1 (a:ℂ) b y)
  n2 : Raw z (block q) (height K) (GroveSeam.n2 (b:ℂ) c y)
  d1 : Raw z (block q) (height K) (GroveSeam.d1 (b:ℂ) c y)
  d2 : Raw z (block q) (height K) (GroveSeam.d2 (a:ℂ) b c y)
  shift : Raw z (block q) (height K) u

theorem seedD (z : GroveRind.Basis) : Raw z den den 1 := by
  rw [Raw,mul_one];exact Stamp.natural z den

theorem seedD2 (z : GroveRind.Basis) : Raw z ((den:ℂ)^2) ((den:ℝ)^2) 1 := by
  simpa only [one_pow] using (seedD z).pow 2

theorem Table.make (s : GroveRind.Model a b c) (f : Signed z q K y u) :
    Table z q K a b c y u := by
  have aa : Raw z den den (a:ℂ) := placed s.a0 z
  have bb : Raw z den den (b:ℂ) := placed s.b0 z
  have cc : Raw z den den (c:ℂ) := placed s.c0 z
  have old := seedD z
  have r := seedD2 z
  have A : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (a:ℂ) := by simpa only [sq] using aa.lift old
  have B : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (b:ℂ) := by simpa only [sq] using bb.lift old
  have C : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (c:ℂ) := by simpa only [sq] using cc.lift old
  have ac : Raw z ((den:ℂ)^2) ((den:ℝ)^2) ((a:ℂ)*c) := by simpa only [sq] using aa.mul cc
  have scale : 0 ≤ (den:ℝ)^2*K^2 := by positivity
  have box (v : ℂ) (l : Raw z (q^2) (K^2) v) :
      Raw z (block q) ((den:ℝ)^2*K^2) v := by simpa only [one_mul,block] using r.mul l
  have z₀ := box 1 f.one2
  refine ⟨z₀.widen ?_,(box y f.linear).widen ?_,?_,?_,?_,?_,(box u f.vel).widen ?_⟩
  · unfold height;linarith only [scale]
  · unfold height;linarith only [scale]
  · unfold GroveSeam.n1 block height
    exact ((z₀.add (A.twice.mul f.linear)).add (B.mul (f.num.pow 2))).widen
      (by linarith only [scale])
  · unfold GroveSeam.n2 block height
    exact ((B.mul f.linear).add (C.twice.mul (f.num.pow 2))).widen (by linarith only [scale])
  · rw [GroveSeam.d1,neg_mul]
    unfold block height
    exact (((B.twice.neg).mul f.linear).sub (C.four.mul (f.num.pow 2))).widen
      (by linarith only [scale])
  · rw [GroveSeam.d2,mul_assoc (4:ℂ) (a:ℂ) (c:ℂ)]
    unfold block height
    exact ((((bb.pow 2).sub ac.four).mul (f.num.pow 2)).sub (C.four.mul f.linear)).widen
      (by linarith only [scale])
  unfold height;linarith only [scale]

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.seedD2
#print axioms A366724.GroveSeam.Table.make
end

/- WispMono -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

structure Short (x : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ x 0
  order : analyticOrderAt (fun z ↦ x z-x 0) 0 ≤ 2

def rootsAt (p : Polynomial ℚ) (x : ℂ) :=
  rootMultiplicity x (p.map (algebraMap ℚ ℂ))

theorem mass {ι : Type} [Fintype ι] (x : ι → ℂ) (p : Polynomial ℚ)
    (d : Function.Injective x) : ∑ i, rootsAt p (x i) ≤ p.natDegree := by
  classical
  let t := p.map (algebraMap ℚ ℂ)
  let S := Finset.univ.image x
  let U := S ∪ t.roots.toFinset
  have e : ∑ r ∈ U, Multiset.count r t.roots=t.roots.card :=
    Multiset.sum_count_eq_card fun r k ↦ Finset.mem_union_right _ (Multiset.mem_toFinset.mpr k)
  calc
    _ = ∑ r ∈ S, Multiset.count r t.roots := by
      rw [Finset.sum_image d.injOn]
      simp only [count_roots,rootsAt,t]
    _ ≤ ∑ r ∈ U, Multiset.count r t.roots :=
      Finset.sum_le_sum_of_subset (Finset.subset_union_left)
    _ ≤ _ := by rw [e];exact t.card_roots'.trans natDegree_map_le

theorem bill (x : ℂ) (p : Polynomial ℚ) : rootsAt p x ≤ p.natDegree := by
  simpa using mass (fun _ : Fin 1 ↦ x) p (fun i j _ ↦ Subsingleton.elim i j)

theorem mono {x : ℂ → ℂ} (h : Short x) {p : Polynomial ℚ} (n : p ≠ 0) :
    analyticOrderAt (fun z ↦ aeval (x z) p) 0 ≤ ((2*rootsAt p (x 0):ℕ):ℕ∞) := by
  let t := p.map (algebraMap ℚ ℂ)
  have e (z : ℂ) : aeval (x z) p=aeval (x z) t := by
    unfold t
    rw [coe_aeval_eq_eval,eval_map,aeval_def]
  have k : t ≠ 0 := Polynomial.map_ne_zero n
  obtain ⟨q,g,w⟩ := t.exists_eq_pow_rootMultiplicity_mul_and_not_dvd k (x 0)
  have r : aeval (x 0) q ≠ 0 := fun i ↦ w (dvd_iff_isRoot.mpr i)
  have l : analyticOrderAt (fun z ↦ aeval (x z) q) 0=0 :=
    analyticOrderAt_eq_zero.mpr (Or.inr r)
  have u : AnalyticAt ℂ (fun z ↦ aeval (x z) q) 0 := by
    clear g w r l
    induction q using Polynomial.induction_on' with
    | add p q i j => simp only [map_add];exact i.add j
    | monomial n a =>
      simp only [← C_mul_X_pow_eq_monomial,map_mul,aeval_C,map_pow,aeval_X]
      exact analyticAt_const.mul (h.reg.pow _)
  let a := fun z ↦ x z-x 0
  have b : AnalyticAt ℂ a 0 := h.reg.sub analyticAt_const
  have y : (fun z ↦ aeval (x z) p) = a^(rootsAt p (x 0))*(fun z ↦ aeval (x z) q) := by
    ext1 z
    rw [e]
    conv_lhs => rw [g]
    simp [a,rootsAt,t]
  rw [y,analyticOrderAt_mul (b.pow _) u,l,add_zero,analyticOrderAt_pow b,nsmul_eq_mul]
  rw [mul_comm 2,Nat.cast_mul,Nat.cast_ofNat]
  exact mul_le_mul_right h.order _

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.mass
#print axioms A366724.GroveWisp.bill
#print axioms A366724.GroveWisp.mono
end

/- WispStream -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

structure Stream (f g l r : Poly) (x y u v : ℂ → ℂ) : Prop where
  xx : Short x
  yy : Short y
  mu : AnalyticAt ℂ u 0
  mv : AnalyticAt ℂ v 0
  localEq : ∀ᶠ z in 𝓝 0, Orchid.At f g l r x y u v z

variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem flow_order (s : Stream f g l r x y u v) (p : Poly) :
    analyticOrderAt (deriv (line p x y)) 0 ≤ analyticOrderAt (line (cross p f g) x y) 0 := by
  let t := line (px p) x y*u-line (py p) x y*v
  have a : AnalyticAt ℂ t 0 :=
    ((regular _ s.xx.reg s.yy.reg).mul s.mu).sub ((regular _ s.xx.reg s.yy.reg).mul s.mv)
  have e : line (cross p f g) x y =ᶠ[𝓝 0] deriv (line p x y)*t :=
    s.localEq.mono fun _ k ↦ k.factor p
  rw [analyticOrderAt_congr e,analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg).deriv a]
  exact le_self_add

theorem sum_order (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : C t=p*a+cross p f g*b) (z : line p x y 0=0) :
    analyticOrderAt (deriv (line p x y)) 0 ≤
      analyticOrderAt (fun z ↦ aeval (x z) t) 0 := by
  rw [← line_C t x y,e,line_add,line_mul,line_mul]
  apply le_trans _ le_analyticOrderAt_add
  rw [analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg),
    analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg)]
  have h := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
  simp only [z,sub_zero] at h
  exact le_min ((le_self_add.trans_eq h).trans le_self_add)
    ((flow_order s p).trans le_self_add)

theorem one (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : C t=p*a+cross p f g*b) (n : t ≠ 0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*rootsAt t (x 0)+1:ℕ):ℕ∞) := by
  by_cases z : line p x y 0=0
  · have l := (sum_order s e z).trans (mono s.xx n)
    have w := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
    simp only [z,sub_zero] at w
    rw [← w,Nat.cast_succ]
    exact add_le_add_left l 1
  rw [analyticOrderAt_eq_zero.mpr (Or.inr z)]
  exact zero_le

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.flow_order
#print axioms A366724.GroveWisp.one
end

/- WispSwap -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem exchange {t : Polynomial ℚ} (x y : ℂ → ℂ) :
    line (swap (C t)) x y=fun z ↦ aeval (y z) t := by
  ext1 z
  rw [line,aevalAeval_swap,aevalAeval_C]

theorem horizontal (x : ℂ → ℂ) (h : Short y) (n : p ≠ 0) (z : dx p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dy p:ℕ):ℕ∞) := by
  have q := eq_C_of_natDegree_eq_zero (p:=swap p) z
  have e : p=swap (C ((swap p).coeff 0)) := by rw [← q,swap_swap_apply]
  have n₀ : (swap p).coeff 0 ≠ 0 := by
    intro w
    apply n
    rw [e,w,map_zero,map_zero]
  have l : ((swap p).coeff 0).natDegree ≤ dy p := by
    have m := coeff_size (swap p) 0
    rwa [dx,swap_swap_apply] at m
  have m := (bill (y 0) ((swap p).coeff 0)).trans l
  rw [e,exchange]
  apply (mono h n₀).trans
  rw [← e]
  exact ENat.natCast_le_natCast.mpr (Nat.mul_le_mul_left _ m)

theorem vertical (y : ℂ → ℂ) (h : Short x) (n : p ≠ 0) (z : dy p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dx p:ℕ):ℕ∞) := by
  have e := eq_C_of_natDegree_eq_zero (p:=p) z
  have n₀ : p.coeff 0 ≠ 0 := by
    intro w
    apply n
    rw [e,w,map_zero]
  have m := (bill (x 0) (p.coeff 0)).trans (coeff_size p 0)
  conv_lhs => rw [e,line_C]
  exact (mono h n₀).trans (ENat.natCast_le_natCast.mpr (Nat.mul_le_mul_left _ m))

theorem remove_right (s : Sizes f g) (xp : 0 < dx p) (yp : 0 < dy p)
    (h : Irreducible p) (w : ¬p ∣ cross p f g) :
    ∃ t : Polynomial ℚ, t ≠ 0 ∧ t.natDegree ≤ 4*dx p*dy p+2*dx p+2*dy p ∧
      ∃ a b : Poly, swap (C t)=p*a+cross p f g*b := by
  have i : Irreducible (swap p) := (MulEquiv.irreducible_iff swap).mpr h
  have o : ¬swap p ∣ swap (cross p f g) := by
    intro z
    have v := map_dvd swap z
    rw [swap_swap_apply,swap_swap_apply] at v
    exact w v
  obtain ⟨t,n,d,a,b,e⟩ := remove_y i xp o
  refine ⟨t,n,d.trans ?_,swap a,swap b,?_⟩
  · have l := Nat.mul_le_mul_left (dx p) (dy_cross s yp)
    have k := Nat.mul_le_mul_right (dy p) (dx_cross s xp)
    simp only [dx,dy,swap_swap_apply] at l k ⊢
    linarith only [l,k]
  rw [e,map_add,map_mul,map_mul,swap_swap_apply,swap_swap_apply]

theorem other (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : swap (C t)=p*a+cross p f g*b) (n : t ≠ 0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*rootsAt t (y 0)+1:ℕ):ℕ∞) := by
  by_cases z : line p x y 0=0
  · have m : analyticOrderAt (deriv (line p x y)) 0 ≤
        analyticOrderAt (fun z ↦ aeval (y z) t) 0 := by
      rw [← exchange (t:=t) x y,e,line_add,line_mul,line_mul]
      apply le_trans _ le_analyticOrderAt_add
      rw [analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg),
        analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg)]
      have h := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
      simp only [z,sub_zero] at h
      exact le_min ((le_self_add.trans_eq h).trans le_self_add)
        ((GroveWisp.flow_order s p).trans le_self_add)
    have w := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
    simp only [z,sub_zero] at w
    rw [← w,Nat.cast_succ]
    exact add_le_add_left (m.trans (mono s.yy n)) 1
  rw [analyticOrderAt_eq_zero.mpr (Or.inr z)]
  exact zero_le

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.horizontal
#print axioms A366724.GroveWisp.vertical
#print axioms A366724.GroveWisp.remove_right
#print axioms A366724.GroveWisp.other
end

/- WispPacket -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

variable {ι : Type} [Fintype ι]

structure Family (f g l r : Poly) (x y u v : ι → ℂ → ℂ) : Prop where
  size : Sizes f g
  short : ∀ i, Stream f g l r (x i) (y i) (u i) (v i)
  sep : Function.Injective (fun i ↦ x i 0) ∨ Function.Injective (fun i ↦ y i 0)

def total (p : Poly) (x y : ι → ℂ → ℂ) : ℕ∞ :=
  ∑ i, analyticOrderAt (line p (x i) (y i)) 0

def weight (p : Poly) (n : ℕ) := 8*dx p*dy p+(4+2*n)*(dx p+dy p)

variable {x y u v : ι → ℂ → ℂ} {f g l r p : Poly}

theorem bill_fixed {k : ℕ}
    (h : ∀ i, analyticOrderAt (line p (x i) (y i)) 0 ≤ (k:ℕ∞)) :
    total p x y ≤ ((Fintype.card ι*k:ℕ):ℕ∞) := by
  unfold total
  apply le_trans (Finset.sum_le_sum (fun i _ ↦ h i))
  simp [nsmul_eq_mul]

theorem bill_sep {t : Polynomial ℚ} {z : ι → ℂ} (i : Function.Injective z)
    (h : ∀ j, analyticOrderAt (line p (x j) (y j)) 0 ≤ ((2*rootsAt t (z j)+1:ℕ):ℕ∞)) :
    total p x y ≤ ((2*t.natDegree+Fintype.card ι:ℕ):ℕ∞) := by
  unfold total
  apply le_trans (Finset.sum_le_sum (fun j _ ↦ h j))
  rw [← Nat.cast_sum,ENat.natCast_le_natCast,Finset.sum_add_distrib,← Finset.mul_sum]
  simpa using Nat.add_le_add_right (Nat.mul_le_mul_left 2 (mass z t i)) (Fintype.card ι)

theorem prime_budget (s : Family f g l r x y u v) (k : Prime p)
    (n : 0 < dx p → 0 < dy p → ¬p ∣ cross p f g) :
    total p x y ≤ (weight p (Fintype.card ι):ℕ∞) := by
  rcases Nat.eq_zero_or_pos (dx p) with e|e
  · apply le_trans (bill_fixed (p:=p) (x:=x) (y:=y) (k:=2*dy p)
      fun i ↦ horizontal _ (s.short i).yy k.ne_zero e)
    rw [ENat.natCast_le_natCast,weight,e]
    nlinarith
  rcases Nat.eq_zero_or_pos (dy p) with a|a
  · apply le_trans (bill_fixed (p:=p) (x:=x) (y:=y) (k:=2*dx p)
      fun i ↦ vertical _ (s.short i).xx k.ne_zero a)
    rw [ENat.natCast_le_natCast,weight,a]
    nlinarith
  have bound (t : Polynomial ℚ)
      (d : t.natDegree ≤ 4*dx p*dy p+2*dx p+2*dy p) :
      ((2*t.natDegree+Fintype.card ι:ℕ):ℕ∞) ≤ (weight p (Fintype.card ι):ℕ∞) := by
    rw [ENat.natCast_le_natCast,weight]
    linarith only [d,Nat.le_mul_of_pos_right (Fintype.card ι) e,
      Nat.zero_le (Fintype.card ι*dy p)]
  rcases s.sep with i|i
  · obtain ⟨t,z,d,_,_,q⟩ := cross_elim s.size e a k.irreducible (n e a)
    exact (bill_sep (x:=x) (y:=y) i (fun j ↦ one (s.short j) q z)).trans (bound t d)
  obtain ⟨t,z,d,_,_,q⟩ := remove_right s.size e a k.irreducible (n e a)
  exact (bill_sep (x:=x) (y:=y) i (fun j ↦ other (s.short j) q z)).trans (bound t d)

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.bill_fixed
#print axioms A366724.GroveWisp.bill_sep
#print axioms A366724.GroveWisp.prime_budget
end

/- WispCount -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

def Rooted (p : Poly) := ∀ q, Prime q → q ∣ p → aevalAeval (0:ℂ) 0 q=0
def Test (p f g : Poly) := ∀ q, Prime q → q ∣ p → 0 < dx q → 0 < dy q →
    ¬q ∣ cross q f g

theorem weight_add (j : ℕ) {p q : Poly} (u : p ≠ 0) (v : q ≠ 0) :
    weight p j+weight q j ≤ weight (p*q) j := by
  unfold weight
  rw [dx_mul u v,show dy (p*q)=dy p+dy q from natDegree_mul u v]
  linarith only [Nat.zero_le (dx p*dy q),Nat.zero_le (dx q*dy p)]

variable {ι : Type} [Fintype ι] {x y u v : ι → ℂ → ℂ} {f g l r : Poly}

theorem count (s : Family f g l r x y u v) (p : Poly) (hp : p ≠ 0) (h : Test p f g) :
    total p x y ≤ (weight p (Fintype.card ι):ℕ∞) := by
  induction p using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ => exact (hp rfl).elim
  | h₂ q k =>
    have e (i : ι) : analyticOrderAt (line q (x i) (y i)) 0=0 :=
      analyticOrderAt_eq_zero.mpr (Or.inr (k.map (aevalAeval (x i 0) (y i 0))).ne_zero)
    simp [total,e]
  | h₃ q t n k ih =>
    have e := prime_budget s k (h t k (dvd_mul_right _ _))
    have b : Test q f g := fun d j w ↦ h d j (dvd_mul_of_dvd_right w _)
    have m (i : ι) := analyticOrderAt_mul (regular t (s.short i).xx.reg (s.short i).yy.reg)
      (regular q (s.short i).xx.reg (s.short i).yy.reg)
    have z : total (t*q) x y=total t x y+total q x y := by
      simp only [total,line_mul,m,Finset.sum_add_distrib]
    rw [z]
    apply (add_le_add e (ih n b)).trans
    rw [← ENat.natCast_add,ENat.natCast_le_natCast]
    exact weight_add _ k.ne_zero n

theorem spread {p : Poly} {d e j : ℕ} (w : dx p ≤ d) (z : dy p ≤ e)
    (a : j+2 ≤ d) (b : j+2 ≤ e) : weight p j ≤ 12*d*e := by
  unfold weight
  have m := Nat.mul_le_mul w z
  have l := Nat.mul_le_mul a z
  have r := Nat.mul_le_mul w b
  linarith only [l,m,r]

theorem spare (s : Family f g l r x y u v) {p : Poly} (hp : p ≠ 0) (h : Test p f g)
    {d e n : ℕ} (w : dx p ≤ d) (z : dy p ≤ e)
    (a : Fintype.card ι+2 ≤ d) (b : Fintype.card ι+2 ≤ e)
    (many : 12*d*e < Fintype.card ι*n) :
    ∃ i : ι, ∃ j < n, iteratedDeriv j (line p (x i) (y i)) 0 ≠ 0 := by
  by_contra! l
  have low : ((Fintype.card ι*n:ℕ):ℕ∞) ≤ total p x y := by
    have m (i : ι) : (n:ℕ∞) ≤ analyticOrderAt (line p (x i) (y i)) 0 :=
      (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero
        (regular p (s.short i).xx.reg (s.short i).yy.reg)).mpr (l i)
    have v := Finset.sum_le_sum (s:=Finset.univ) (fun i _ ↦ m i)
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Nat.cast_mul,total] using v
  have j := ENat.natCast_le_natCast.mp (low.trans (count s p hp h))
  exact many.not_ge (j.trans (spread w z a b))

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.weight_add
#print axioms A366724.GroveWisp.count
#print axioms A366724.GroveWisp.spread
#print axioms A366724.GroveWisp.spare
end

/- WispRoot -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt

variable {a b c : ℚ} {x w : ℂ → ℂ} {p q : Poly} {m n d e : ℕ}

theorem avoid [(model a b c).IsElliptic] (v : Seed a b c x w)
    (co : m.Coprime n) (mp : 0 < m) (np : 0 < n) (k : d < m^2 ∨ e < n^2)
    (h : p ≠ 0) (i : dx p ≤ d) (j : dy p ≤ e) (z : Rooted p) :
    Test p (C (firstPoly a b c n)) ((firstPoly a b c m).map C) := by
  intro q r g u t s
  have f : line q (samples x n) (samples x m) 0=0 := by
    simpa only [line,samples,mul_zero,v.x0] using z q r g
  have y := start v np mp
  have b₀ := vanish y.toOrbit ⟨y.law,r,u,t,s⟩ f
  have m₀ := (arc v).tight co mp np r.ne_zero b₀
  have o : dx q ≤ d := (natDegree_le_of_dvd (map_dvd swap g)
    (by simpa using h : swap p ≠ 0)).trans i
  have o' : dy q ≤ e := (natDegree_le_of_dvd g h).trans j
  exact k.elim (fun u ↦ u.not_ge (m₀.1.trans o)) (fun u ↦ u.not_ge (m₀.2.trans o'))

theorem rooted {p q : Poly} (r : Rooted (p*q)) : Rooted p :=
  fun t h w ↦ r t h (dvd_mul_of_dvd_left w _)

theorem partition (p : Poly) (n : p ≠ 0) :
    ∃ f g, p=f*g ∧ Rooted f ∧ aevalAeval (0:ℂ) 0 g ≠ 0 := by
  induction p using UniqueFactorizationMonoid.induction_on_prime with
  | h₁ => exact (n rfl).elim
  | h₂ t k =>
    exact ⟨1,t,(one_mul t).symm,fun _ a b ↦ (a.not_dvd_one b).elim,
      (k.map (aevalAeval (0:ℂ) 0)).ne_zero⟩
  | h₃ t q h k ih =>
    obtain ⟨f,g,r,j,u⟩ := ih h
    by_cases w : aevalAeval (0:ℂ) 0 q=0
    · refine ⟨q*f,g,by rw [r,mul_assoc],?_,u⟩
      intro a h l
      rcases h.dvd_mul.mp l with p|p
      · obtain ⟨d,e⟩ := h.irreducible.associated_of_dvd k.irreducible p
        have d₀ := (d.isUnit.map (aevalAeval (0:ℂ) 0)).ne_zero
        rw [← e,map_mul] at w
        exact (mul_eq_zero.mp w).resolve_right d₀
      exact j _ h p
    refine ⟨f,q*g,by rw [r,mul_left_comm],j,?_⟩
    rw [map_mul]
    exact mul_ne_zero w u

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.avoid
#print axioms A366724.GroveWisp.partition
end

/- StemRadius -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

variable {a b c t s z : ℝ} {x w : ℝ → ℝ}

theorem Cycle.fold (h : Cycle a b c x w t) (s : ℝ) :
    ∃ n : ℤ, |s-n*(2*t)| ≤ t ∧ |(n:ℝ)| ≤ 8*|s|+1 ∧ x (s-n*(2*t))=x s := by
  let n := ⌊s/(2*t)+1/2⌋
  have g : 0 < 2*t := by linarith only [h.pos]
  have l : n*(2*t) ≤ (s/(2*t)+1/2)*(2*t) :=
    mul_le_mul_of_nonneg_right (Int.floor_le _) g.le
  have r : (s/(2*t)+1/2)*(2*t) < ((n:ℝ)+1)*(2*t) :=
    mul_lt_mul_of_pos_right (Int.lt_floor_add_one _) g
  rw [add_mul,div_mul_cancel₀ s g.ne'] at l r
  have e : |s-n*(2*t)| ≤ t := abs_le.mpr ⟨by linarith only [l],by linarith only [r]⟩
  refine ⟨n,e,?_,(h.phase.int_mul n).sub_eq _⟩
  have m := abs_add_le s (-(s-n*(2*t)))
  rw [abs_neg,show s+ -(s-n*(2*t))=n*(2*t) by ring,
    abs_mul,abs_of_pos g] at m
  apply le_of_mul_le_mul_right _ g
  linarith only [m,e,mul_le_mul_of_nonneg_left h.lo (abs_nonneg s),h.pos]

theorem Cycle.short (h : Cycle a b c x w t) (k : x s ≤ 1/4) :
    ∃ n : ℤ, |(n:ℝ)| ≤ 8*|s|+1 ∧ (s-n*(2*t))^2 ≤ 2*x s := by
  obtain ⟨n,e,f,q⟩ := h.fold s
  have r := h.near e (q.trans_le k)
  exact ⟨n,f,by rwa [q] at r⟩

theorem Cycle.nonzero (h : Cycle a b c x w t) (n : s ≠ 0) (l : |s| ≤ t) : x s ≠ 0 := by
  intro z
  have p := h.near l (by rw [z];norm_num)
  rw [z,mul_zero] at p
  exact (sq_pos_of_ne_zero n).not_ge p

theorem Motion.product (h : Motion a b c x w) (s t : ℝ) :
    Lilt.base a b c (x s) (x t)*(x (s+t)*x (s-t))=(x s-x t)^2 := by
  have k := h.add s (-t)
  rw [(h.neg _).1,(h.neg _).2,← sub_eq_add_neg] at k
  apply mul_left_cancel₀ (h.base_pos s t).ne'
  rw [show ∀ a b c : ℝ, a*(a*(b*c))=a*b*(a*c) by intros;ring,h.add,k]
  have e := sides a b c (x s) (x t)
  rw [← h.energy,← h.energy] at e
  unfold shift
  linear_combination e

theorem Motion.equal (h : Motion a b c x w) (e : x s=x t) :
    x (s+t)=0 ∨ x (s-t)=0 := by
  have r := h.product s t
  rw [show x s-x t=0 by rw [e,sub_self],zero_pow (by decide : (2:ℕ)≠0)] at r
  exact mul_eq_zero.mp ((mul_eq_zero.mp r).resolve_left (h.base_pos s t).ne')

theorem Motion.values (h : Motion a b c x w) (s t : ℝ) :
    x (s+t) ≤ |x s-x t| ∨ x (s-t) ≤ |x s-x t| := by
  by_contra! z
  have d : |x s-x t| * |x s-x t| < x (s+t)*x (s-t) :=
    (mul_le_mul_of_nonneg_right z.1.le (abs_nonneg _)).trans_lt
      (mul_lt_mul_of_pos_left z.2 ((abs_nonneg _).trans_lt z.1))
  have l := mul_le_mul_of_nonneg_right (h.params.base (h.pos s) (h.pos t))
    (mul_nonneg (h.pos (s+t)) (h.pos (s-t)))
  rw [h.product,one_mul,← sq_abs] at l
  exact d.not_ge (by rwa [← sq])

theorem Cycle.zero_slope (h : Cycle a b c x w t) {v : ℝ} (e : w v=0) :
    Lilt.slope a b c (x v) ≠ 0 := by
  have y := h.run.energy v
  rw [e,zero_pow (by decide : (2:ℕ)≠0),rhs] at y
  rcases mul_eq_zero.mp y.symm with k|k
  · simp [k,Lilt.slope]
  linarith only [k,h.run.params.cut (h.run.pos v) (h.run.top v)]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Cycle.fold
#print axioms A366724.GroveStem.Cycle.short
#print axioms A366724.GroveStem.Cycle.nonzero
#print axioms A366724.GroveStem.Motion.product
#print axioms A366724.GroveStem.Motion.values
#print axioms A366724.GroveStem.Cycle.zero_slope
end

/- WispDrift -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt GroveStem
variable {x w : ℂ → ℂ} {a b c s : ℝ} {n : ℤ}

def drift (x : ℂ → ℂ) (n : ℤ) (s : ℝ) (t : ℂ) := x (n*t+s)

def vel (w : ℂ → ℂ) (n : ℤ) (s : ℝ) (t : ℂ) := 2*(n:ℂ)*w (n*t+s)

theorem line_arg (n : ℤ) (s : ℝ) : AnalyticAt ℂ (fun t : ℂ ↦ n*t+s) 0 :=
  (analyticAt_const.mul analyticAt_id).add analyticAt_const

theorem line_shift (n : ℤ) (s : ℝ) :
    Tendsto (fun t : ℂ ↦ n*t+s) (𝓝 0) (𝓝 (s:ℂ)) := by
  simpa only [mul_zero,zero_add] using (line_arg n s).continuousAt.tendsto

theorem line_d (n : ℤ) (s : ℝ) (t : ℂ) :
    HasDerivAt (fun z : ℂ ↦ n*z+s) (n:ℂ) t :=
  (((hasDerivAt_id' t).const_mul (n:ℂ)).add_const (s:ℂ)).congr_deriv (mul_one _)

theorem dr (h : AnalyticAt ℂ x (s:ℂ)) (n : ℤ) : AnalyticAt ℂ (drift x n s) 0 := by
  apply AnalyticAt.comp (f:=fun t : ℂ ↦ n*t+s) (g:=x) (x:=0) _ (line_arg n s)
  simpa only [mul_zero,zero_add] using h

theorem vel_reg (h : Wide a b c x w) (n : ℤ) (s : ℝ) : AnalyticAt ℂ (vel w n s) 0 :=
  analyticAt_const.mul (dr (h.active s).vel _)

theorem drift_eq (h : Wide a b c x w) (n : ℤ) (s : ℝ) :
    deriv (drift x n s) =ᶠ[𝓝 0] vel w n s := by
  filter_upwards [(line_shift n s).eventually (h.active s).near] with z p
  change deriv (x ∘ (fun t : ℂ ↦ n*t+s)) z=_
  rw [(p.fst.comp z (line_d n s z)).deriv,vel]
  ring

theorem velocity_deriv (h : Wide a b c x w) (n : ℤ) (s : ℝ) :
    HasDerivAt (vel w n s) (2*(n:ℂ)^2*Lilt.slope (a:ℂ) b c (x s)) 0 := by
  have l := (h.active s).here.snd
  have g : HasDerivAt w (Lilt.slope (a:ℂ) b c (x s)) (n*(0:ℂ)+s) := by
    rwa [mul_zero,zero_add]
  apply ((g.comp 0 (line_d n s 0)).const_mul (2*(n:ℂ))).congr_deriv
  ring

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.drift_eq
#print axioms A366724.GroveWisp.velocity_deriv
end

/- WispRate -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt GroveStem
variable {a b c s T : ℝ} {n : ℤ} {x w : ℂ → ℂ}

theorem active (f : Wide a b c x w) (t : Cycle a b c (re x) (re w) T) (q : n ≠ 0)
    (e : vel w n s 0=0) : deriv (vel w n s) 0 ≠ 0 := by
  have nz : (n:ℂ) ≠ 0 := by exact_mod_cast q
  have k : w s=0 := by simpa [vel,nz] using e
  have l : Lilt.slope a b c (re x s) ≠ 0 := t.zero_slope (v:=s) (by simp [re,k])
  have b₁ : Lilt.slope (a:ℂ) b c (x s) ≠ 0 := by
    rw [← f.value]
    unfold Lilt.slope at l ⊢
    exact_mod_cast l
  rw [(velocity_deriv f n s).deriv]
  exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ nz)) b₁

theorem translated_short (f : Wide a b c x w) (t : Cycle a b c (re x) (re w) T)
    (q : n ≠ 0) (s : ℝ) : Short (drift x n s) := by
  have m := dr (f.active s).reg n
  have v := m.analyticOrderAt_deriv_add_one
  rw [analyticOrderAt_congr (drift_eq f n s)] at v
  refine ⟨m,?_⟩
  rw [← v]
  by_cases e : vel w n s 0=0
  · rw [(vel_reg f n s).analyticOrderAt_eq_one_of_zero_deriv_ne_zero e (active f t q e)]
    norm_num
  rw [analyticOrderAt_eq_zero.mpr (Or.inr e)]
  norm_num

theorem power_sign (n : ℤ) : (n.natAbs:ℂ)^2=(n:ℂ)^2 := by
  have k : ((n.natAbs:ℤ))^2=n^2 := by rw [Int.natCast_natAbs,sq_abs]
  have u := congrArg (fun a : ℤ ↦ (a:ℂ)) k
  simp only [Int.cast_pow,Int.cast_natCast] at u
  exact u

variable {A B D : ℚ}

theorem drift_point (h : Wide A B D x w) (s : ℝ) (n : ℤ) :
    ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt (drift x n s) (vel w n s z) z ∧
      HasDerivAt (vel w n s)
        (aeval (drift x n s z) (secondPoly A B D n.natAbs)) z ∧
      aeval (drift x n s z) (firstPoly A B D n.natAbs)=(vel w n s z)^2 := by
  have f := (h.active s).near
  push_cast at f
  filter_upwards [(line_shift n s).eventually f] with z t
  rw [first_apply,second_apply,power_sign]
  refine ⟨(t.fst.comp z (line_d n s z)).congr_deriv ?_,
    ((t.snd.comp z (line_d n s z)).const_mul (2*(n:ℂ))).congr_deriv ?_,?_⟩
  · unfold vel
    ring
  · unfold drift
    ring
  unfold vel drift
  rw [← t.energy]
  ring

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.translated_short
#print axioms A366724.GroveWisp.power_sign
#print axioms A366724.GroveWisp.drift_point
end

/- WispReach -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt GroveStem
variable {A B D : ℚ} {x w : ℂ → ℂ} {a b : ℤ} {T : ℝ}

theorem family_at (h : Wide A B D x w) (t : Cycle A B D (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (s r : ℝ) :
    Stream (C (firstPoly A B D b.natAbs)) ((firstPoly A B D a.natAbs).map C)
      (C (secondPoly A B D b.natAbs)) ((secondPoly A B D a.natAbs).map C)
      (drift x b s) (drift x a r) (vel w b s) (vel w a r) := by
  refine ⟨translated_short h t bn _,translated_short h t an _,vel_reg h _ _,vel_reg h _ _,?_⟩
  filter_upwards [drift_point h s b,drift_point h r a] with z i j
  refine ⟨i.1,j.1,?_,?_,?_,?_⟩
  · rw [line_C];exact i.2.1
  · rw [Lilt.line_Y];exact j.2.1
  · rw [line_C];exact i.2.2
  rw [Lilt.line_Y];exact j.2.2

theorem separate {ι : Type} (x : ℂ → ℂ) (b : ℤ) (s : ι → ℝ)
    (u : Function.Injective (fun j ↦ re x (s j))) :
    Function.Injective (fun j ↦ drift x b (s j) 0) := by
  intro i j e
  apply u
  simp only [drift,mul_zero,zero_add] at e
  exact congrArg Complex.re e

theorem many [(model A B D).IsElliptic] {ι : Type} [Fintype ι]
    (h : Wide A B D x w) (t : Cycle A B D (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (g : a.natAbs.Coprime b.natAbs)
    {d e n : ℕ} (l : Fintype.card ι+2 ≤ d) (r : Fintype.card ι+2 ≤ e)
    (k : d < a.natAbs^2 ∨ e < b.natAbs^2) (f : 12*d*e < Fintype.card ι*n)
    (s z : ι → ℝ) (distinct : Function.Injective (fun i ↦ re x (s i)) ∨
      Function.Injective (fun i ↦ re x (z i)))
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ d) (py : dy p ≤ e) (pr : Rooted p) :
    ∃ i : ι, ∃ j < n, iteratedDeriv j (line p (drift x b (s i)) (drift x a (z i))) 0 ≠ 0 := by
  have c := h.root
  push_cast at c
  exact spare (ι:=ι) (x:=fun i ↦ drift x b (s i)) (y:=fun i ↦ drift x a (z i))
    (u:=fun i ↦ vel w b (s i)) (v:=fun i ↦ vel w a (z i))
    ⟨poly_sizes _ _ _ _ _,fun i ↦ family_at h t an bn (s i) (z i),
      distinct.imp (separate x b s) (separate x a z)⟩ pn
    (avoid c g (Int.natAbs_pos.mpr an) (Int.natAbs_pos.mpr bn) k pn px py pr) px py l r f

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.family_at
#print axioms A366724.GroveWisp.many
end

/- WispSeparate -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt GroveStem
variable {a b c T : ℝ} {x w : ℝ → ℝ} {J : ℕ}

def points (J : ℕ) (s : ℝ) (i : Fin J) := ((i.val:ℝ)+1)*s

theorem meet (h : Motion a b c x w) (s : ℝ)
    (f : ¬Function.Injective (fun i ↦ x (points J s i))) :
    ∃ r : ℕ, 0 < r ∧ r ≤ 2*J ∧ x (r*s)=0 := by
  have e : ∃ i j : Fin J, i.val < j.val ∧ x (points J s j)=x (points J s i) := by
    unfold Function.Injective at f
    push Not at f
    obtain ⟨i,j,k,t⟩ := f
    rcases lt_or_gt_of_ne (show i.val ≠ j.val from fun q ↦ t (Fin.ext q)) with l|l
    · exact ⟨i,j,l,k.symm⟩
    exact ⟨j,i,l,k⟩
  obtain ⟨i,j,r,k⟩ := e
  rcases h.equal k with p|p
  · refine ⟨j.val+i.val+2,by omega,by omega,?_⟩
    rw [show ((j.val+i.val+2:ℕ):ℝ)*s=points J s j+points J s i by
      unfold points;push_cast;ring]
    exact p
  refine ⟨j.val-i.val,by omega,by omega,?_⟩
  rw [show ((j.val-i.val:ℕ):ℝ)*s=points J s j-points J s i by
    unfold points;rw [Nat.cast_sub r.le];ring]
  exact p

theorem distinguish (h : Cycle a b c x w T) (s z : ℝ) (i j : ℤ)
    (n : i*s+j*z ≠ 0) (m : 64*(J:ℝ)^2*|i*s+j*z| ≤ 1) :
    Function.Injective (fun r ↦ x (points J s r)) ∨
    Function.Injective (fun r ↦ x (points J z r)) := by
  by_contra! f
  obtain ⟨u,g,b₁,l⟩ := meet h.run s f.1
  obtain ⟨v,r,b₂,k⟩ := meet h.run z f.2
  have eq : x ((u:ℝ)*v*(i*s+j*z))=0 := by
    rw [show (u:ℝ)*v*(i*s+j*z)=(i:ℝ)*(v*(u*s))+(j:ℝ)*(u*(v*z)) by ring]
    rw [(((h.run.period k).nat_mul u).int_mul j) _,(((h.run.period l).nat_mul v).int_mul i).eq]
    exact h.run.x0
  apply h.nonzero (mul_ne_zero (by positivity) n) _ eq
  rw [abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ u*v)]
  have e : (u:ℝ)*v ≤ 4*J^2 := by
    exact_mod_cast (show u*v ≤ 4*J^2 by nlinarith only [Nat.mul_le_mul b₁ b₂])
  linarith only [mul_le_mul_of_nonneg_right e (abs_nonneg ((i:ℝ)*s+j*z)),m,h.lo]

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.meet
#print axioms A366724.GroveWisp.distinguish
end

/- WispGlobal -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section
open Lilt GroveStem

variable {A B D T : ℝ} {x w : ℂ → ℂ} {a b : ℤ} {J : ℕ}

theorem full_points {a₀ b₀ c₀ : ℚ} [(model a₀ b₀ c₀).IsElliptic]
    (f : Wide a₀ b₀ c₀ x w) (t : Cycle a₀ b₀ c₀ (re x) (re w) T)
    (an : a ≠ 0) (bn : b ≠ 0) (g : a.natAbs.Coprime b.natAbs)
    {d e n : ℕ} (l : J+2 ≤ d) (r : J+2 ≤ e)
    (k : d < a.natAbs^2 ∨ e < b.natAbs^2) (u : 12*d*e < J*n)
    {s z : ℝ} (ne : a*s+b*z ≠ 0) (m : 64*(J:ℝ)^2*|a*s+b*z| ≤ 1)
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ d) (py : dy p ≤ e) (pr : Rooted p) :
    ∃ i : Fin J, ∃ j < n, iteratedDeriv j (line p
      (drift x b (points J s i)) (drift x (-a) (points J z i))) 0 ≠ 0 := by
  have o := distinguish t s z a b ne m
  exact many (a:=-a) (b:=b) f t (neg_ne_zero.mpr an) bn
    (by rw [Int.natAbs_neg];exact g)
    (by rwa [Fintype.card_fin]) (by rwa [Fintype.card_fin])
    (by rwa [Int.natAbs_neg]) (by rwa [Fintype.card_fin]) _ _ o pn px py pr

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.full_points
end

/- WispReady -/
section
namespace A366724.GroveWisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt GroveStem

structure RealCurve (a b c : ℚ) (x w : ℂ → ℂ) (T : ℝ) : Prop where
  ellipse : (model a b c).IsElliptic
  parameters : Params a b c
  flow : Wide a b c x w
  cycle : Cycle a b c (re x) (re w) T

theorem on_data {d : Copse.Data} (f : d.chosen) :
    ∃ x w T, RealCurve d.A d.B d.C x w T := by
  obtain ⟨_,i,j,k,l,m,n⟩ := Copse.parameters f
  have p : Params d.A d.B d.C := by
    constructor
    · rcases f with rfl|rfl <;> norm_num [Copse.Data.A,Copse.rowan,Copse.briar,abs_of_neg,abs_of_pos]
    · exact_mod_cast i
    · exact_mod_cast j
    · exact_mod_cast k
    · exact_mod_cast l
    · exact_mod_cast m
    · exact_mod_cast n
  obtain ⟨x,w,v⟩ := wide p
  obtain ⟨T,t⟩ := GroveStem.cycle (v.motion p)
  exact ⟨x,w,T,Copse.elliptic f,p,v,t⟩

variable {a b c : ℚ} {x w : ℂ → ℂ} {T : ℝ}

theorem RealCurve.order_test (h : RealCurve a b c x w T)
    {ι : Type} {w₀ u v : ι → ℤ} {i j A B M : ℤ} {U X J n : ℕ}
    (z : Sprig.Two w₀ M U u v i j A B) (l : 64*X < U^2)
    (q : J+2 ≤ X*B.toNat^2) (r : J+2 ≤ X*A.toNat^2)
    (d : 12*(X*B.toNat^2)*(X*A.toNat^2) < J*n)
    {s y : ℝ} (nz : i*s+j*y ≠ 0) (small : 64*(J:ℝ)^2*|i*s+j*y| ≤ 1)
    {p : Poly} (pn : p ≠ 0) (px : dx p ≤ X*B.toNat^2) (py : dy p ≤ X*A.toNat^2)
    (good : Rooted p) : ∃ k : Fin J, ∃ t < n, iteratedDeriv t (line p
      (drift x j (points J s k)) (drift x (-i) (points J y k))) 0 ≠ 0 := by
  let := h.ellipse
  exact full_points h.flow h.cycle z.an z.bn z.pr q r (Quill.margin z l) d nz small pn px py good

end
end A366724.GroveWisp
#print axioms A366724.GroveWisp.on_data
#print axioms A366724.GroveWisp.RealCurve.order_test
end
