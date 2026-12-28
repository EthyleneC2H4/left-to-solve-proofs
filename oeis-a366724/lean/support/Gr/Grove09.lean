import Grove08
import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.AbsMax

/- GaleLimit -/
section
/- GaleSchwarz -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open Metric Asymptotics

theorem at_order {f : ℂ → ℂ} {n : ℕ} (h : AnalyticAt ℂ f 0)
    (m : (n:ℕ∞) ≤ analyticOrderAt f 0) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ ∀ᶠ z in 𝓝 0, f z=z^n*g z := by
  by_cases v : ∀ᶠ z in 𝓝 0, f z=0
  · exact ⟨fun _ ↦ 0,analyticAt_const,by simpa using v⟩
  obtain ⟨i,g,a,b,c⟩ := h.exists_eventuallyEq_pow_smul_nonzero_iff.mpr v
  have k : n ≤ i := ENat.natCast_le_natCast.mp
    (m.trans_eq (h.analyticOrderAt_eq_natCast.mpr ⟨g,a,b,c⟩))
  refine ⟨fun z ↦ z^(i-n)*g z,(analyticAt_id.pow _).mul a,?_⟩
  filter_upwards [c] with z e
  rw [e,sub_zero,smul_eq_mul,← mul_assoc,← pow_add,Nat.add_sub_of_le k]

theorem schwarz {f : ℂ → ℂ} {R H : ℝ} {n : ℕ} {z : ℂ}
    (p : 0 < R) (a : ∀ t, ‖t‖ < R → AnalyticAt ℂ f t)
    (b : ∀ t, ‖t‖ < R → ‖f t‖ ≤ H) (h : 0 < n)
    (m : (n:ℕ∞) ≤ analyticOrderAt f 0) (l : ‖z‖ < R) :
    ‖f z‖ ≤ H*(‖z‖/R)^n := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero h.ne'
  obtain ⟨g,r,e⟩ := at_order (a 0 (by simpa)) m
  have f₀ : f 0=0 := by simpa using e.self_of_nhds
  have u : DifferentiableOn ℂ f (ball 0 R) :=
    fun t q ↦ (a _ (by simpa using q)).differentiableAt.differentiableWithinAt
  have w : Set.MapsTo f (ball 0 R) (closedBall (f 0) H) := by
    intro t q
    simpa [f₀] using b t (by simpa using q)
  have near : (fun z ↦ f z-f 0) =o[𝓝 0] (fun z : ℂ ↦ ‖z-(0:ℂ)‖^j) := by
    rw [isLittleO_iff]
    intro c d
    have y : ∀ᶠ t in 𝓝 (0:ℂ), ‖t‖*‖g t‖ < c :=
      (continuousAt_id.norm.mul r.continuousAt.norm).eventually (gt_mem_nhds (by simpa))
    filter_upwards [e,y] with t s i
    rw [f₀,sub_zero,sub_zero,s,norm_mul,norm_pow,pow_succ,Real.norm_eq_abs,
      abs_of_nonneg (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right i.le (by positivity : 0 ≤ ‖t‖^j)]
  simpa [f₀] using Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO u w near
    (show z ∈ ball (0:ℂ) R by simpa)

theorem circle {f : ℂ → ℂ} {R U : ℝ} {c : ℂ} (p : 0 < R)
    (a : ∀ t, ‖t-c‖ ≤ R → AnalyticAt ℂ f t)
    (h : ∀ t, ‖t-c‖ ≤ R → ‖f t‖ ≤ U) (n : ℕ) :
    ‖iteratedDeriv n f c‖ ≤ n.factorial*U/R^n := by
  apply Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le n p
  · apply DifferentiableOn.diffContOnCl
    intro z k
    have y := closure_ball_subset_closedBall k
    rw [mem_closedBall,dist_eq_norm] at y
    exact (a z y).differentiableAt.differentiableWithinAt
  intro z k
  rw [mem_sphere,dist_eq_norm] at k
  exact h z k.le

end
end A366724.GroveGale
#print axioms A366724.GroveGale.at_order
#print axioms A366724.GroveGale.schwarz
#print axioms A366724.GroveGale.circle
end

/- GaleTransfer -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open Metric
variable {H R S X r : ℝ} {n K : ℕ}

structure Pair (F : ℂ → ℂ → ℂ) (H R S : ℝ) : Prop where
  bound : ∀ u t, ‖u‖ < S → ‖t‖ < R → ‖F u t‖ ≤ H
  first : ∀ u t, ‖u‖ < S → ‖t‖ < R → AnalyticAt ℂ (fun v ↦ F v t) u
  second : ∀ u t, ‖u‖ < S → ‖t‖ < R → AnalyticAt ℂ (F u) t

variable {F : ℂ → ℂ → ℂ}

theorem Pair.move (f : Pair F H R S) (s : 1 < S) {t : ℂ} (q : ‖t‖ < R) :
    ‖F 1 t-F 0 t‖ ≤ 2*H/S := by
  let g := fun z ↦ F z t
  have h : DifferentiableOn ℂ g (ball 0 S) :=
    fun u e ↦ (f.first u t (by simpa using e) q).differentiableAt.differentiableWithinAt
  have a : Set.MapsTo g (ball 0 S) (closedBall (g 0) (2*H)) := by
    intro z l
    have b := f.bound _ t (by simpa using l : ‖z‖ < S) q
    have c := f.bound 0 t (by rw [norm_zero];linarith) q
    rw [mem_closedBall,dist_eq_norm,two_mul]
    exact (norm_sub_le _ _).trans (add_le_add b c)
  have k : (1:ℂ) ∈ ball 0 S := by simpa
  have e := Complex.dist_le_div_mul_dist_of_mapsTo_ball h a k
  rwa [dist_eq_norm,dist_zero_right,norm_one,mul_one] at e

theorem Pair.boundary (f : Pair F H R S) (s : 1 < S) (R₀ : 0 < R) (H₀ : 0 ≤ H)
    (k : 0 < K) (m : (K:ℕ∞) ≤ analyticOrderAt (F 0) 0)
    (b : X < R) {t : ℂ} (a : ‖t‖ ≤ X) :
    ‖F 1 t‖ ≤ H*(X/R)^K+2*H/S := by
  have l : ‖(0:ℂ)‖ < S := by rw [norm_zero];linarith only [s]
  have e := schwarz R₀ (fun _ u ↦ f.second _ _ l u) (fun _ u ↦ f.bound _ _ l u)
    k m (a.trans_lt b)
  have v := e.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by positivity) (div_le_div_of_nonneg_right a R₀.le) K) H₀)
  linarith only [norm_sub_norm_le (F 1 t) (F 0 t),v,f.move s (a.trans_lt b)]

theorem Pair.transfer (f : Pair F H R S) (s : 1 < S) (R₀ : 0 < R) (H₀ : 0 ≤ H)
    (k : 0 < K) (m : (K:ℕ∞) ≤ analyticOrderAt (F 0) 0)
    (b : X < R) {c : ℂ} (v : 0 < r) (a : r+‖c‖ ≤ X) (n : ℕ) :
    ‖iteratedDeriv n (F 1) c‖ ≤ n.factorial*(H*(X/R)^K+2*H/S)/r^n := by
  have g (t) (l : ‖t-c‖ ≤ r) : ‖t‖ ≤ X := by
    simpa using (norm_add_le (t-c) c).trans ((add_le_add_left l _).trans a)
  apply circle v
  · intro t l
    exact f.second _ _ (by simpa using s : ‖(1:ℂ)‖ < S) ((g t l).trans_lt b)
  exact fun t l ↦ f.boundary s R₀ H₀ k m b (g t l)

end
end A366724.GroveGale
#print axioms A366724.GroveGale.Pair.move
#print axioms A366724.GroveGale.Pair.boundary
#print axioms A366724.GroveGale.Pair.transfer
end

/- GaleCylinder -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveStem GroveWisp

def arg (j : ℤ) (e : ℝ) (u t : ℂ) := j*t+e*u
def lift (p : ℂ → ℂ) (j : ℤ) (e : ℝ) (u t : ℂ) := p (arg j e u t)

structure Path (j : ℤ) (e : ℝ) (R S U : ℝ) (p : ℂ → ℂ) : Prop where
  norm : ∀ u t, ‖u‖ < S → ‖t‖ < R → ‖lift p j e u t‖ ≤ U
  regular : ∀ u t, ‖u‖ < S → ‖t‖ < R → AnalyticAt ℂ p (arg j e u t)

variable {j : ℤ} {e R S U : ℝ} {p : ℂ → ℂ} {u t : ℂ}

theorem Path.one (h : Path j e R S U p) (g : ‖u‖ < S) (k : ‖t‖ < R) :
    AnalyticAt ℂ (fun v ↦ lift p j e v t) u := by
  exact AnalyticAt.comp (g:=p) (f:=fun v ↦ arg j e v t) (x:=u) (h.regular u t g k)
    (analyticAt_const.add (analyticAt_const.mul analyticAt_id))

theorem Path.two (h : Path j e R S U p) (g : ‖u‖ < S) (k : ‖t‖ < R) :
    AnalyticAt ℂ (lift p j e u) t := by
  exact AnalyticAt.comp (g:=p) (f:=arg j e u) (x:=t) (h.regular u t g k)
    ((analyticAt_const.mul analyticAt_id).add analyticAt_const)

def form (p : Poly) (d f : ℕ) (P Q M N : ℂ → ℂ) (i j : ℤ) (r s : ℝ) (u : ℂ) :=
  GroveYard.lift p d f (lift P j r u) (lift Q j r u) (lift M (-i) s u) (lift N (-i) s u)

theorem pair {p : Poly} {H V : ℝ} (d f : ℕ) (h : GroveMyrtle.box p H)
    {P Q M N : ℂ → ℂ} {i j : ℤ} {r s : ℝ}
    (a : Path j r R S U P) (b : Path j r R S U Q)
    (c : Path (-i) s R S V M) (k : Path (-i) s R S V N) :
    Pair (form p d f P Q M N i j r s) (GroveYard.totalBound d f H U V) R S := by
  constructor
  · intro u t l m
    exact GroveYard.norm_form d f h (a.norm u t l m) (b.norm u t l m)
      (c.norm u t l m) (k.norm u t l m)
  · intro u t l m
    exact GroveYard.regular_lift p d f (a.one l m) (b.one l m) (c.one l m) (k.one l m)
  intro u t l m
  exact GroveYard.regular_lift p d f (a.two l m) (b.two l m) (c.two l m) (k.two l m)

theorem Pair.raise {F : ℂ → ℂ → ℂ} {V : ℝ} (a : Pair F U R S) (b : U ≤ V) :
    Pair F V R S :=
  ⟨fun u t l m ↦ (a.bound u t l m).trans b,a.first,a.second⟩

end
end A366724.GroveGale
#print axioms A366724.GroveGale.Path.one
#print axioms A366724.GroveGale.Path.two
#print axioms A366724.GroveGale.pair
#print axioms A366724.GroveGale.Pair.raise
end

/- GaleLift -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveStem GroveWisp
open scoped ComplexConjugate

def moved (p : ℂ → ℂ) (j : ℤ) (s : ℝ) (t : ℂ) := p (j*t+s)
structure Lifts (j : ℤ) (e R S U : ℝ) (x p q : ℂ → ℂ) : Prop where
  pth : Path j e R S U p
  qth : Path j e R S U q
  origin : lift p j e 0 =ᶠ[𝓝 0] lift q j e 0 * GroveRind.track x j
  finite : ∀ c : ℝ, |c| < R → 1 ≤ ‖q ((j*c+e:ℝ):ℂ)‖
  analytic : ∀ c : ℝ, |c| < R → AnalyticAt ℂ (moved q j (j*c+e)) 0
  value : ∀ c : ℝ, |c| < R →
    moved p j (j*c+e) =ᶠ[𝓝 0] moved q j (j*c+e)*drift x j (j*c+e)

variable {a b c T R S U e : ℝ} {x p q : ℂ → ℂ} {j : ℤ}

theorem region {u t : ℂ} (m : |(j:ℝ)| * R+|e| * S < T) (l : ‖u‖ < S) (r : ‖t‖ < R) :
    ‖arg j e u t‖ < T := by
  apply lt_of_le_of_lt _ m
  apply (norm_add_le _ _).trans
  rw [norm_mul,norm_mul,Complex.norm_intCast,Complex.norm_real,Real.norm_eq_abs]
  exact add_le_add (mul_le_mul_of_nonneg_left r.le (abs_nonneg _))
    (mul_le_mul_of_nonneg_left l.le (abs_nonneg _))

theorem source (v : Patch a b c x T p q)
    (z : ∀ t, ‖t‖ < T → q t ≠ 0 → x t=p t/q t)
    (m : |(j:ℝ)| * R+|e| * S < T) (s : 1 < S)
    (b : 2*Real.exp (1024*T^2) ≤ U) : Lifts j e R S U x p q := by
  have near (u t) (l : ‖u‖ < S) (r : ‖t‖ < R) :
      ‖p (arg j e u t)‖ ≤ U ∧ ‖q (arg j e u t)‖ ≤ U := by
    have k := region m l r
    have h := (v.small _ k).all (sq_nonneg _)
    have y : 2*Real.exp (1024*‖arg j e u t‖^2) ≤ U := by
      apply le_trans _ b
      gcongr
    exact ⟨h.1.trans y,h.2.trans y⟩
  have k (t : ℝ) (lt : |t| < R) : ‖((j*t+e:ℝ):ℂ)‖ < T := by
    have h := region m (by simpa using s : ‖(1:ℂ)‖ < S)
      (by simpa using lt : ‖(t:ℂ)‖ < R)
    simpa [arg] using h
  refine ⟨⟨fun u t l r ↦ (near u t l r).1,fun _ _ l r ↦ v.ap _ (region m l r)⟩,
    ⟨fun u t l r ↦ (near u t l r).2,fun _ _ l r ↦ v.aq _ (region m l r)⟩,?_,?_,?_,?_⟩
  · have t : Tendsto (fun u : ℂ ↦ j*u) (𝓝 0) (𝓝 0) := by
      have y : ContinuousAt (fun u : ℂ ↦ j*u) 0 := continuousAt_const.mul continuousAt_id
      simpa using y.tendsto
    filter_upwards [t.eventually v.agree] with l i
    simp only [lift,arg,mul_zero,add_zero,Pi.mul_apply,GroveRind.track,i]
    rw [mul_comm]
  · exact fun t e ↦ (v.real _ (k t e) (by simp)).norm
  · exact fun t e ↦ dr (v.aq _ (k t e)) _
  intro t l
  have g := k t l
  have y := (v.aq _ g).continuousAt.eventually_ne (v.denom g)
  have h : ∀ᶠ u : ℂ in 𝓝 ((j*t+e:ℝ):ℂ), ‖u‖ < T :=
    continuousAt_id.norm.eventually (gt_mem_nhds g)
  filter_upwards [(line_shift j (j*t+e)).eventually (h.and y)] with u b
  exact (mul_div_cancel₀ _ b.2).symm.trans
    (congrArg (fun w ↦ q _*w) (z _ b.1 b.2).symm)

theorem lifts (f : Full a b c x) (t : 0 < T)
    (m : |(j:ℝ)| * R+|e| * S < T) (s : 1 < S)
    (b : 2*Real.exp (1024*T^2) ≤ U) :
    ∃ p q, Lifts j e R S U x p q := by
  obtain ⟨p,q,v,l⟩ := f.plane T t
  exact ⟨p,q,source v l m s b⟩

end
end A366724.GroveGale
#print axioms A366724.GroveGale.region
#print axioms A366724.GroveGale.source
#print axioms A366724.GroveGale.lifts
end

/- GaleTranslate -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveStem
variable {P Q M N x : ℂ → ℂ} {i j : ℤ} {e g r s c R S U V : ℝ}
    {p : Poly} {d f n : ℕ}

theorem shift_arg {j : ℤ} {e c s : ℝ} (eq : (j:ℝ)*c+e=s) (p : ℂ → ℂ) (t : ℂ) :
    lift p j e 1 (t+c)=moved p j s t := by
  rw [lift,moved,arg,← eq]
  push_cast
  congr 1
  ring

theorem change_source (p : Poly) (P Q M N : ℂ → ℂ) (d f : ℕ)
    (a : (j:ℝ)*c+e=r) (b : ((-i:ℤ):ℝ)*c+g=s) :
    (fun t ↦ form p d f P Q M N i j e g 1 (t+c))=
    GroveYard.lift p d f (moved P j r) (moved Q j r) (moved M (-i) s) (moved N (-i) s) := by
  ext1 t
  simp only [form,GroveYard.lift,shift_arg a,shift_arg b]

theorem variation {a b c₀ : ℝ} {w : ℂ → ℂ} (h : Wide a b c₀ x w)
    (k : dx p ≤ d) (l : dy p ≤ f) (p₁ : Lifts j e R S U x P Q)
    (p₂ : Lifts (-i) g R S V x M N) (v : |c| < R)
    (y : (j:ℝ)*c+e=r) (z : ((-i:ℤ):ℝ)*c+g=s)
    (low : ∀ t < n, iteratedDeriv t (GroveKite.ray x p i j r s) 0=0) :
    ‖iteratedDeriv n (GroveKite.ray x p i j r s) 0‖ ≤
      ‖iteratedDeriv n (form p d f P Q M N i j e g 1) c‖ := by
  have a₁ := p₁.analytic c v
  have a₂ := p₂.analytic c v
  have b₁ := p₁.value c v
  have b₂ := p₂.value c v
  have c₁ := p₁.finite c v
  have c₂ := p₂.finite c v
  rw [y] at a₁ b₁ c₁
  rw [z] at a₂ b₂ c₂
  have v₁ := GroveYard.lead k l (dr (h.active r).reg j) (dr (h.active s).reg (-i))
    a₁ a₂ b₁ b₂ low
  rw [← change_source _ _ _ _ _ _ _ y z] at v₁
  simp only [iteratedDeriv_comp_add_const,zero_add] at v₁
  rw [v₁,norm_mul,norm_mul,norm_pow,norm_pow]
  apply le_mul_of_one_le_right (norm_nonneg _)
  simp only [moved,mul_zero,zero_add]
  exact one_le_mul_of_one_le_of_one_le (one_le_pow₀ c₁) (one_le_pow₀ c₂)

theorem central {a b c₀ : ℝ} {w : ℂ → ℂ} (h : Wide a b c₀ x w)
    (k : dx p ≤ d) (l : dy p ≤ f) (p₁ : Lifts j e R S U x P Q)
    (p₂ : Lifts (-i) g R S V x M N) (rp : 0 < R) (sp : 1 < S) :
    analyticOrderAt (line p (track x j) (track x (-i))) 0 ≤
      analyticOrderAt (form p d f P Q M N i j e g 0) 0 := by
  have a₁ : ‖(0:ℂ)‖ < S := by rw [norm_zero];linarith only [sp]
  have a₂ : ‖(0:ℂ)‖ < R := by rwa [norm_zero]
  exact GroveYard.order k l (reg_track h.root.reg _) (reg_track h.root.reg _)
    (p₁.qth.two a₁ a₂) (p₂.qth.two a₁ a₂) p₁.origin p₂.origin

end
end A366724.GroveGale
#print axioms A366724.GroveGale.change_source
#print axioms A366724.GroveGale.variation
#print axioms A366724.GroveGale.central
end

/- GaleUpper -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveStem GroveWisp
variable {a b v : ℝ} {x w : ℂ → ℂ} {p : Poly} {d e k n : ℕ}
    {i j : ℤ} {X R S D U V H L r s c F G A B : ℝ}

theorem upper (h : Wide a b v x w) (o : dx p ≤ d) (l : dy p ≤ e)
    (m : (k:ℕ∞) ≤ analyticOrderAt (line p (track x j) (track x (-i))) 0)
    (low : ∀ t < n, iteratedDeriv t (GroveKite.ray x p i j r s) 0=0)
    (pk : 0 < k) (box : GroveMyrtle.box p L) (size : GroveYard.totalBound d e L U V ≤ H)
    (pa : 0 < A) (pb : 0 < B)
    (ua : 2*Real.exp (1024*A^2) ≤ U) (ub : 2*Real.exp (1024*B^2) ≤ V)
    (s₁ : 1 < S) (r₁ : 0 < R) (h₁ : 0 ≤ H)
    (da : |(j:ℝ)| * R+|F| * S < A) (db : |(i:ℝ)| * R+|G| * S < B)
    (y : (j:ℝ)*c+F=r) (z : -(i:ℝ)*c+G=s)
    (cd : D+|c| ≤ X) (dp : 0 < D) (br : X < R) :
    ‖iteratedDeriv n (GroveKite.ray x p i j r s) 0‖ ≤
      n.factorial*(H*(X/R)^k+2*H/S)/D^n := by
  obtain ⟨P,Q,f⟩ := lifts h.full pa da s₁ ua
  obtain ⟨M,N,g⟩ := lifts h.full pb
    (j:=-i) (e:=G) (R:=R) (by rwa [Int.cast_neg,abs_neg]) s₁ ub
  have t := (pair d e box f.pth f.qth g.pth g.qth).raise size
  have a₁ := m.trans (central h o l f g r₁ s₁)
  have k₁ : |c| < R := by linarith only [cd,dp,br]
  have k₂ : D+‖(c:ℂ)‖ ≤ X := by rwa [Complex.norm_real,Real.norm_eq_abs]
  exact (variation h o l f g k₁ y (by rw [Int.cast_neg];exact z) low).trans
    (t.transfer s₁ r₁ h₁ pk a₁ br dp k₂ n)

end
end A366724.GroveGale
#print axioms A366724.GroveGale.upper
end

/- GaleSize -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite GroveYard
def radius (Z A : ℕ) : ℝ := 6*(Z:ℝ)^5*A
def price (Z A : ℕ) := 131072*Z^10*A^2
def major (Z A : ℕ) : ℝ := (Z:ℝ)^price Z A
variable {Z M T A B q d e : ℕ}

theorem price_bound (m : 1048576 ≤ Z) (p : 0 < A) :
    2*Real.exp (1024*radius Z A^2) ≤ major Z A := by
  let W := Z^10*A^2
  have z : 2 ≤ Z := by omega
  have w : 0 < W := Nat.mul_pos (pow_pos (by omega) _) (pow_pos p _)
  have k : 1024*radius Z A^2=(((36864*W:ℕ):ℝ))*1 := by
    unfold radius W
    push_cast
    ring
  rw [k,Real.exp_nat_mul]
  have h : Real.exp 1 ≤ 2^2 := by linarith only [Real.exp_one_lt_three]
  have a := pow_le_pow_left₀ (Real.exp_nonneg 1) h (36864*W)
  apply (mul_le_mul_of_nonneg_left a (by norm_num : (0:ℝ) ≤ 2)).trans
  rw [← pow_mul,← pow_succ']
  have l : 2*(36864*W)+1 ≤ price Z A := by
    unfold price W at *
    rw [mul_assoc 131072]
    omega
  exact (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) l).trans
    (pow_le_pow_left₀ (by norm_num) (show (2:ℝ) ≤ Z by exact_mod_cast z) _)

theorem paid (s : Bands Z T M) (A B : ℕ) :
    price Z A*side Z B+price Z B*side Z A ≤ chip Z A B := by
  have l : (2:ℕ)^39 ≤ Z^4 := le_trans (by decide +kernel) (Nat.pow_le_pow_left s.big 4)
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 2097152)
  rw [← s.exact,GroveKite.product]
  have t := Nat.mul_le_mul_right (Z^24*(A*B)^2) l
  unfold side price
  linarith only [t]

theorem upper_cost (s : Supply Z M q d e) (u : price Z A*d+price Z B*e ≤ q) :
    totalBound d e ((Z:ℝ)^(2*q)) (major Z A) (major Z B) ≤ (Z:ℝ)^(4*q) := by
  have m : Cut Z (major Z A) (price Z A) := ⟨by unfold major;positivity,le_rfl⟩
  have n : Cut Z (major Z B) (price Z B) := ⟨by unfold major;positivity,le_rfl⟩
  have b : Cut Z ((Z:ℝ)^(2*q)) (2*q) := ⟨by positivity,le_rfl⟩
  have l : Cut Z ((d+1:ℝ)*(e+1:ℝ)) 270 := ⟨by positivity,by exact_mod_cast s.other⟩
  have g := (l.product (b.product ((m.power d).product (n.power e)))).bump s.real_base
    (show 270+(2*q+(price Z A*d+price Z B*e)) ≤ 4*q by have := s.spare;omega)
  rw [totalBound,mul_left_comm,← mul_assoc]
  exact g.hi

end
end A366724.GroveGale
#print axioms A366724.GroveGale.price_bound
#print axioms A366724.GroveGale.paid
#print axioms A366724.GroveGale.upper_cost
end

/- GaleDecay -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveYard GroveKite
variable {Z M d e q N a b n : ℕ} {R X g L : ℝ}

theorem gain (h : 1048576 ≤ Z) (v : 0 < R) (u : 0 ≤ X) (l : X*(Z:ℝ)^2 ≤ 1024*R) :
    (X/R)^(32*q)*(Z:ℝ)^(48*q) ≤ 1 := by
  have k : (1024:ℝ)^2 ≤ Z := by exact_mod_cast (show 1024^2 ≤ Z from h)
  have p : 0 < (Z:ℝ) := by linarith
  have w : (X/R)^2*(Z:ℝ)^3 ≤ 1 := by
    rw [div_pow,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
    apply le_of_mul_le_mul_left _ p
    linarith only [pow_le_pow_left₀ (by positivity) l 2,
      mul_le_mul_of_nonneg_right k (sq_nonneg R)]
  have r := pow_le_one₀ (by positivity) w (n:=16*q)
  rwa [mul_pow,← pow_mul,← pow_mul,← mul_assoc 2,← mul_assoc 3] at r

theorem attenuate (h : 1048576 ≤ Z) (v : 0 < R) (u : 0 ≤ X)
    (l : X*(Z:ℝ)^2 ≤ 1024*R) (q : ℕ) :
    ((Z:ℝ)^(4*q)*(X/R)^(32*q)+2*(Z:ℝ)^(4*q)/Z^(40*q))*Z^(30*q) ≤ 3 := by
  have z : 1 ≤ (Z:ℝ) := by exact_mod_cast (show 1 ≤ Z by omega)
  have p : 0 < (Z:ℝ) := zero_lt_one.trans_le z
  have j : (Z:ℝ)^(4*q)*(X/R)^(32*q)*Z^(30*q) ≤ 1 := by
    rw [mul_comm _ ((X/R)^(32*q)),mul_assoc,← pow_add]
    exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ z
      (show 4*q+30*q ≤ 48*q by omega)) (by positivity)).trans (gain h v u l)
  have k : 2*(Z:ℝ)^(4*q)/Z^(40*q)*Z^(30*q) ≤ 2 := by
    rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity),mul_assoc,← pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ z (by omega)) (by norm_num)
  rw [add_mul]
  linarith only [j,k]

theorem cheap (h : Bill Z M q d e N a b) (l : n ≤ N) :
    n.factorial*(M:ℝ)^n ≤ (Z:ℝ)^q := by
  have j : Cut Z (M:ℝ) 68 := ⟨by positivity,by exact_mod_cast h.supply.scale⟩
  have k := h.cheap
  exact (((h.fac l).product (j.power n)).bump h.supply.real_base (by omega)).hi

theorem finish (h : Bill Z M q d e N a b) (l : n ≤ N)
    (r : 0 < R) (x : 0 ≤ X) (e₀ : X*(Z:ℝ)^2 ≤ 1024*R)
    (s : 1 ≤ g*(Z:ℝ)^(22*q))
    (v : g ≤ n.factorial*((Z:ℝ)^(4*q)*(X/R)^(32*q)+2*(Z:ℝ)^(4*q)/Z^(40*q))/(1/M)^n) :
    False := by
  let E := (Z:ℝ)^(4*q)*(X/R)^(32*q)+2*(Z:ℝ)^(4*q)/Z^(40*q)
  have k : 0 ≤ E := by unfold E;positivity
  have z : 3 < (Z:ℝ) := by exact_mod_cast (show 3 < Z by have := h.supply.z;omega)
  have p : 0 < (Z:ℝ) := by linarith
  have w : g ≤ (Z:ℝ)^q*E := by
    apply v.trans
    rw [one_div,inv_pow,div_inv_eq_mul,mul_right_comm]
    exact mul_le_mul_of_nonneg_right (cheap h l) k
  have b := mul_le_mul_of_nonneg_right w (show 0 ≤ (Z:ℝ)^(22*q) by positivity)
  rw [mul_right_comm _ E,← pow_add] at b
  have y := mul_le_mul_of_nonneg_right (s.trans b) (show 0 ≤ (Z:ℝ)^(30*q) by positivity)
  rw [one_mul,mul_assoc] at y
  have t := h.supply.qpos
  have u : 3*(Z:ℝ)^(q+22*q) < (Z:ℝ)^(30*q) := by
    apply lt_of_lt_of_le (mul_lt_mul_of_pos_right z (by positivity : 0 < (Z:ℝ)^(q+22*q)))
    rw [← pow_succ']
    exact pow_le_pow_right₀ h.supply.real_base (by omega)
  apply u.not_ge
  rw [mul_comm 3]
  exact y.trans (mul_le_mul_of_nonneg_left (attenuate h.supply.z r x e₀ q) (by positivity))

end
end A366724.GroveGale
#print axioms A366724.GroveGale.gain
#print axioms A366724.GroveGale.attenuate
#print axioms A366724.GroveGale.cheap
#print axioms A366724.GroveGale.finish
end

/- GaleOffsets -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

variable {i j : ℤ} {σ ρ A B M J S : ℝ}

theorem close_amount (j : ℤ) (n : j ≠ 0) : 1 ≤ |(j:ℝ)| := by
  exact_mod_cast (show (1:ℤ) ≤ |j| from Int.add_one_le_iff.mpr (abs_pos.mpr n))

theorem center_size {σ J M A B u : ℝ} (m : 0 ≤ J) (mp : 0 < M)
    (a : 0 < A) (b : 0 < B) (v : |σ| ≤ 400*A) (w : M ≤ 2*|u| * B) :
    |J*σ/u| ≤ 800*J*(A*B/M) := by
  have y : 0 < |u| := pos_of_mul_pos_left (show 0 < |u| * B by linarith only [mp,w]) b.le
  rw [abs_div,abs_mul,abs_of_nonneg m]
  rw [div_le_iff₀ y,← mul_div_assoc,div_mul_eq_mul_div,le_div_iff₀ mp]
  linarith only [mul_le_mul_of_nonneg_left v (show 0 ≤ J*M by positivity),
    mul_le_mul_of_nonneg_left w (show 0 ≤ J*A by positivity)]

theorem miss {j : ℤ} {z : ℝ} (n : j ≠ 0) (m : 0 ≤ J) (_sp : 0 ≤ S)
    (g : J*S*|z| ≤ 1) : |J*z/j| * S ≤ 1 := by
  have l := close_amount j n
  rw [abs_div,abs_mul,abs_of_nonneg m,div_mul_eq_mul_div,div_le_iff₀ (zero_lt_one.trans_le l)]
  linarith only [g,l]

theorem place (mp : 0 < M) (a : 0 < A) (b : 0 < B)
    (f : |σ| ≤ 400*A) (r : |ρ| ≤ 400*B) (m : 0 ≤ J) (sp : 0 ≤ S)
    (ni : i ≠ 0) (nj : j ≠ 0) (m₁ : M ≤ |(i:ℝ)| * A+|(j:ℝ)| * B)
    (g : J*S*|i*σ+j*ρ| ≤ 1) :
    ∃ c F G : ℝ, (j:ℝ)*c+F=J*σ ∧ -(i:ℝ)*c+G=J*ρ ∧
      |F| * S ≤ 1 ∧ |G| * S ≤ 1 ∧ |c| ≤ 800*J*(A*B/M) := by
  by_cases l : M ≤ 2*|(j:ℝ)| * B
  · have v : (j:ℝ) ≠ 0 := by exact_mod_cast nj
    refine ⟨J*σ/j,0,J*(i*σ+j*ρ)/j,?_,?_,by simp,miss nj m sp g,center_size m mp a b f l⟩
    · rw [mul_div_cancel₀ _ v,add_zero]
    field_simp
    ring
  have u : (i:ℝ) ≠ 0 := by exact_mod_cast ni
  refine ⟨-(J*ρ/i),J*(i*σ+j*ρ)/i,0,?_,?_,miss ni m sp g,by simp,?_⟩
  · field_simp
    ring
  · rw [neg_mul_neg,mul_div_cancel₀ _ u,add_zero]
  rw [abs_neg,mul_comm A B]
  exact center_size m mp b a r (by linarith only [m₁,l])

end
end A366724.GroveGale
#print axioms A366724.GroveGale.center_size
#print axioms A366724.GroveGale.miss
#print axioms A366724.GroveGale.place
end

/- GaleScale -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite GroveYard

def outer (Z A B M : ℕ) := (Z:ℝ)^5*(A*B/(M:ℝ))
def inner (Z A B M : ℕ) := 1024*(Z:ℝ)^3*(A*B/(M:ℝ))
def height (Z q : ℕ) := (Z:ℝ)^(4*q)
def span (Z q : ℕ) := (Z:ℝ)^(40*q)
def count (Z A B : ℕ) := (Z:ℝ)^3*span Z (chip Z A B)

variable {Z T M A B j q : ℕ}

theorem weight (z : 1048576 ≤ Z) (q₀ : 0 < q) :
    1 < span Z q ∧ 64*((Z^3:ℕ):ℝ)^2 ≤ (Z:ℝ)^3*span Z q := by
  have h : 1 < (Z:ℝ) := by exact_mod_cast (show 1 < Z by omega)
  have g : 64 ≤ (Z:ℝ) := by exact_mod_cast (show 64 ≤ Z by omega)
  refine ⟨one_lt_pow₀ h (by omega : 40*q ≠ 0),?_⟩
  rw [span,← pow_add,Nat.cast_pow,← pow_mul]
  exact (mul_le_mul_of_nonneg_right g (by positivity)).trans (by
    rw [← pow_succ']
    exact pow_le_pow_right₀ h.le (by omega))

theorem scale_arguments (z : 1048576 ≤ Z) (m : 0 < M) (a : 0 < A) (b : 0 < B) :
    0 < outer Z A B M ∧ 0 ≤ inner Z A B M ∧ inner Z A B M < outer Z A B M ∧
    inner Z A B M*(Z:ℝ)^2 ≤ 1024*outer Z A B M := by
  have z₀ : 0 < Z := by omega
  have k : (1024:ℝ) < Z := by exact_mod_cast (show 1024 < Z by omega)
  unfold outer inner
  refine ⟨by positivity,by positivity,?_,le_of_eq (by ring)⟩
  apply mul_lt_mul_of_pos_right _ (by positivity)
  rw [show 5=2+3 from rfl,pow_add]
  apply mul_lt_mul_of_pos_right _ (by positivity)
  nlinarith only [k]

theorem headroom (z : 1048576 ≤ Z) (m : 0 < M) (a : 0 < A) (b : 0 < B)
    {c : ℝ} (u : j ≤ Z^3)
    (e : |c| ≤ 800*j*((A:ℝ)*B/M)) :
    1/(M:ℝ)+|c| ≤ inner Z A B M := by
  have l : (1:ℝ) ≤ Z := by exact_mod_cast (show 1 ≤ Z by omega)
  have v : (j:ℝ) ≤ (Z:ℝ)^3 := by exact_mod_cast u
  have r : 1 ≤ (Z:ℝ)^3*(A*B) := one_le_mul_of_one_le_of_one_le (one_le_pow₀ l)
    (one_le_mul_of_one_le_of_one_le (by exact_mod_cast (show 1 ≤ A from a))
      (by exact_mod_cast (show 1 ≤ B from b)))
  unfold inner
  apply (add_le_add_right e _).trans
  rw [← mul_div_assoc,← add_div,← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (by positivity)
  linarith only [r,mul_le_mul_of_nonneg_right v (show 0 ≤ (A:ℝ)*B by positivity)]

theorem length (z : 1048576 ≤ Z) (m : 0 < M) (a : 0 < A)
    {i : ℤ} (l : |(i:ℝ)| * B ≤ 4*M) {v S : ℝ} (w : |v| * S ≤ 1) :
    |(i:ℝ)| * outer Z A B M+|v| * S < radius Z A := by
  have z₀ : (1:ℝ) ≤ Z := by exact_mod_cast (show 1 ≤ Z by omega)
  have y : (1:ℝ) ≤ (Z:ℝ)^5*A :=
    one_le_mul_of_one_le_of_one_le (one_le_pow₀ z₀) (by exact_mod_cast (show 1 ≤ A from a))
  have k : |(i:ℝ)| * outer Z A B M ≤ 4*((Z:ℝ)^5*A) := by
    unfold outer
    rw [← mul_div_assoc,← mul_div_assoc]
    apply (div_le_iff₀ (by positivity : 0 < (M:ℝ))).mpr
    linarith only [mul_le_mul_of_nonneg_left l (show 0 ≤ (Z:ℝ)^5*A by positivity)]
  unfold radius
  linarith only [w,k,y]

end
end A366724.GroveGale
#print axioms A366724.GroveGale.weight
#print axioms A366724.GroveGale.scale_arguments
#print axioms A366724.GroveGale.headroom
#print axioms A366724.GroveGale.length
end

/- GaleConflict -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite GroveWisp GroveYard
variable {Z T M A B : ℕ} {i j : ℤ} {a b c : ℚ} {r s t : ℝ} {x w : ℂ → ℂ} {p : Poly}
    {m n : ℕ}

theorem side_contradiction (h : Bands Z T M) (a₀ : 0 < A) (b₀ : 0 < B)
    (area : T*A*B ≤ 4*M) (f : RealCurve a b c x w r)
    (u : |(i:ℝ)| * A ≤ 4*M) (v : |(j:ℝ)| * B ≤ 4*M)
    (l : (M:ℝ) ≤ |(i:ℝ)| * A+|(j:ℝ)| * B)
    (sa : |s| ≤ 400*A) (tb : |t| ≤ 400*B)
    (eps : GroveGale.count Z A B * |i*s+j*t| ≤ 1)
    (sel : Sample x p i j s t Z A B m n)
    (ni : i ≠ 0) (nj : j ≠ 0)
    (low : 1 ≤ ‖iteratedDeriv n (ray x p i j (m*s) (m*t)) 0‖ * (Z:ℝ)^(22*chip Z A B)) :
    False := by
  have supply := h.supply a₀ b₀ area
  have q₀ := supply.qpos
  have z₀ := h.one
  have mp : 0 < M := lt_of_lt_of_le (pow_pos (by omega) _) h.lower
  have g : 0 < (M:ℝ) := by exact_mod_cast mp
  have sp := (weight h.big q₀).1
  have s₀ := zero_lt_one.trans sp
  have step : (m:ℝ) ≤ (Z:ℝ)^3 := by exact_mod_cast sel.height
  have lm : m*span Z (chip Z A B)*|i*s+j*t| ≤ 1 :=
    le_trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right step s₀.le)
      (abs_nonneg _)) eps
  obtain ⟨z,F,G,ef,eg,bf,bg,k⟩ := place g (by positivity) (by positivity)
    sa tb (Nat.cast_nonneg m) s₀.le ni nj l lm
  obtain ⟨w₀,bx,xy,zz⟩ := scale_arguments h.big mp a₀ b₀
  have t₀ := headroom h.big mp a₀ b₀ sel.height k
  have ea := length h.big mp a₀ v bf
  have eb := length h.big mp b₀ u bg
  rw [show outer Z B A M=outer Z A B M by unfold outer;rw [mul_comm (B:ℝ)]] at eb
  have cost := upper_cost supply (paid h A B)
  have growth : 0 ≤ (Z:ℝ)^(4*chip Z A B) := by positivity
  have kw := upper f.flow sel.px sel.py sel.center sel.prior (by positivity) sel.box cost
    (by unfold radius;positivity) (by unfold radius;positivity)
    (price_bound h.big a₀) (price_bound h.big b₀) sp w₀ growth ea eb ef eg t₀
    (by positivity) xy
  exact finish (bill h a₀ b₀ area) sel.index.le w₀ bx zz low kw

end
end A366724.GroveGale
#print axioms A366724.GroveGale.side_contradiction
end

/- GaleLinear -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite GroveWisp GroveYard GroveSeam

variable {ι : Type} {w₀ u v : ι → ℤ} {i j M A B : ℤ} {Z T : ℕ} {a b c : ℚ}
    {r σ ρ : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}

theorem natural (g : Ready w₀ u v i j M A B Z T) :
    |(i:ℝ)| * A.toNat ≤ 4*M.toNat ∧ |(j:ℝ)| * B.toNat ≤ 4*M.toNat ∧
    (M.toNat:ℝ) ≤ |(i:ℝ)| * A.toNat+|(j:ℝ)| * B.toNat := by
  have l := g.pair.up
  have f := g.pair.vp
  have t : 0 ≤ M := by have := g.bands.lower;have := g.bands.one;have k := g.bands.window;omega
  have e (i : ℤ) (h : 0 ≤ i) : (i.toNat:ℝ)=i := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg h]
  rw [e A l.le,e B f.le,e M t]
  exact ⟨by exact_mod_cast g.pair.first,by exact_mod_cast g.pair.second,
    by exact_mod_cast g.pair.lower⟩

theorem pair_gap (g : Ready w₀ u v i j M A B Z T)
    (h : RealCurve a b c x w r) (mod : GroveRind.Model a b c) (zero : z 0=1)
    (p : Small z A.toNat x w σ) (q : Small z B.toNat x w ρ)
    (f : |σ| ≤ 400*A.toNat) (s : |ρ| ≤ 400*B.toNat) (n : i*σ+j*ρ ≠ 0) :
    1 < GroveGale.count Z A.toNat B.toNat*|i*σ+j*ρ| := by
  by_contra! low
  obtain ⟨a₀,b₀,l,_⟩ := g.control
  have k := (g.bands.supply a₀ b₀ l).qpos
  have u := (weight g.bands.big k).2
  obtain ⟨P,m,j₀,d⟩ := g.get mod h n ((mul_le_mul_of_nonneg_right u (abs_nonneg _)).trans low)
  have w := from_sample g mod h zero d p q
  obtain ⟨x,y,t⟩ := natural g
  exact side_contradiction g.bands a₀ b₀ l h x y t f s low d g.pair.an g.pair.bn w

theorem total_bound [Fintype ι] {f : ι → ℝ} (card : Fintype.card ι ≤ 5)
    (b : ∀ i, |f i| ≤ 80) (p : Sprig.Peak u A) (a : 0 < A) :
    |total u f| ≤ 400*A.toNat := by
  unfold GroveYard.total
  apply (abs_sum_le_sum_abs _ _).trans
  have e (i) : |(u i:ℝ)*f i| ≤ (A.toNat:ℝ)*80 := by
    rw [abs_mul]
    have l := p.bound i
    have k : |u i| ≤ (A.toNat:ℤ) := by rw [Int.toNat_of_nonneg a.le];exact l
    exact mul_le_mul (by exact_mod_cast k) (b i) (abs_nonneg _) (by positivity)
  apply (sum_le_card_nsmul univ _ _ (fun i _ ↦ e i)).trans
  rw [card_univ,nsmul_eq_mul]
  have c : (Fintype.card ι:ℝ) ≤ 5 := by exact_mod_cast card
  linarith only [mul_le_mul_of_nonneg_right c (Nat.cast_nonneg A.toNat : 0 ≤ (A.toNat:ℝ))]

theorem compression [Fintype ι] (g : Ready w₀ u v i j M A B Z T) (f : ι → ℝ) :
    total w₀ f=i*(total u f)+j*(total v f) := by
  unfold GroveYard.total
  rw [mul_sum,mul_sum,← sum_add_distrib]
  apply sum_congr rfl
  intro n _
  rw [g.pair.form n]
  push_cast
  ring

end
end A366724.GroveGale
#print axioms A366724.GroveGale.natural
#print axioms A366724.GroveGale.pair_gap
#print axioms A366724.GroveGale.total_bound
#print axioms A366724.GroveGale.compression
end

/- GaleScaleGap -/
section
namespace A366724.GroveGale
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite

variable {Z T M A B : ℕ}

theorem count_budget (s : Bands Z T M) (p : 0 < A) (q : 0 < B) (r : T*A*B ≤ 4*M) :
    Z*(3+40*chip Z A B) ≤ M^2/2^60 := by
  have g := (s.supply p q r).qpos
  have v := Nat.pow_le_pow_left (s.area r) 2
  rw [mul_pow,← pow_mul,show 16*2=4+28 from rfl,pow_add,mul_assoc (Z^4),
    ← GroveKite.product,s.exact] at v
  have l : (2:ℕ)^60 ≤ Z^3 :=
    le_trans (by decide +kernel : 2^60 ≤ (1048576:ℕ)^3) (Nat.pow_le_pow_left s.big 3)
  have t : 3+40*chip Z A B ≤ 43*chip Z A B := by omega
  rw [Nat.le_div_iff_mul_le (by decide)]
  have y := Nat.mul_le_mul_right (Z*chip Z A B) l
  have x := Nat.mul_le_mul_left Z t
  linarith only [x,y,v,Nat.zero_le (Z*chip Z A B)]

theorem count_limit (s : Bands Z T M) (p : 0 < A) (q : 0 < B) (r : T*A*B ≤ 4*M) :
    count Z A B ≤ (2:ℝ)^(M^2/2^60) := by
  have u : (Z:ℝ) ≤ 2^Z := by exact_mod_cast (Nat.lt_two_pow_self (n:=Z)).le
  rw [count,span,← pow_add]
  apply (pow_le_pow_left₀ (by positivity) u _).trans
  rw [← pow_mul]
  exact pow_le_pow_right₀ (by norm_num) (count_budget s p q r)

open GroveWisp GroveSeam GroveYard

theorem linear {ι : Type} [Fintype ι] {x w : ℂ → ℂ} {r : ℝ} {a b c : ℚ}
    {z : GroveRind.Basis} (card : Fintype.card ι ≤ 5)
    (h : RealCurve a b c x w r) (d : GroveRind.Model a b c) (e : z 0=1)
    (f : ι → ℝ) (small : ∀ i, |f i| ≤ 80)
    (size : ∀ i, Height z (2^65536) (x (f i)) (w (f i)))
    {m : ℤ} (v : ι → ℤ) (p : Sprig.Peak v m) (u : ∃ i, |v i|=1)
    (t : 2^1280 ≤ m.toNat) (n : GroveYard.total v f ≠ 0) :
    1 < (2:ℝ)^(m.toNat^2/2^60)*|GroveYard.total v f| := by
  obtain ⟨l,g,i,j,A,B,Z,T,q⟩ := prepare card p u t
  have ht := total_small card q.pair.pa q.pair.up d h size
  have kt := total_small card q.pair.pb q.pair.vp d h size
  have sx := total_bound card small q.pair.pa q.pair.up
  have sy := total_bound card small q.pair.pb q.pair.vp
  rw [compression q] at n ⊢
  obtain ⟨a₀,b₀,r₀,_⟩ := q.control
  exact (pair_gap q h d e ht kt sx sy n).trans_le (mul_le_mul_of_nonneg_right
    (count_limit q.bands a₀ b₀ r₀) (abs_nonneg _))

end
end A366724.GroveGale
#print axioms A366724.GroveGale.count_budget
#print axioms A366724.GroveGale.count_limit
#print axioms A366724.GroveGale.linear
end


#check @A366724.GroveGale.linear
end
