import Grove04
import Grove03
import Grove05
import SprigWindow
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Order.Archimedean.Basic

/- RindSource -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open Filter
open scoped Topology

variable {z : Basis} {K : ℕ} {B L : ℝ} {i : ℤ} {a b c : ℚ}
def track (x : ℂ → ℂ) (i : ℤ) (t : ℂ) := x (i*t)

def acc (a b c : ℚ) (x : ℂ → ℂ) (i : ℤ) (t : ℂ) :=
  i*((den:ℂ)+2*(den*(a:ℂ))*x t+3*(den*(b:ℂ))*x t^2+4*(den*(c:ℂ))*x t^3)

theorem Jet.speed {u : ℂ → ℂ} (h : Jet z den K L 1 u) (l : |(i:ℝ)| ≤ B) :
    Jet z den K L ((2:ℝ)*den*B) (fun t ↦ 2*(den:ℂ)*i*u t) := by
  have k := (Stamp.int z i).mono l
  have n := ((Stamp.natural z 2).times (Stamp.natural z den)).times k
  have y := h.smul n
  simpa only [Nat.cast_ofNat,mul_one] using y

theorem Jet.accel {x : ℂ → ℂ} (h : Jet z den K L 1 x) (m : Model a b c)
    (l : |(i:ℝ)| ≤ B) : Jet z den K L (rate K B) (acc a b c x i) := by
  have e := Jet.const den K h.scale (Stamp.natural z den)
  have u := h.smul ((Stamp.natural z 2).times (placed m.a0 z))
  have v := (h.power 2).smul ((Stamp.natural z 3).times (placed m.b0 z))
  have w := (h.power 3).smul ((Stamp.natural z 4).times (placed m.c0 z))
  have f := (((e.add u).add v).add w).smul ((Stamp.int z i).mono l)
  simp only [Nat.cast_ofNat,mul_one] at f
  apply f.weaken
  have g := (abs_nonneg _).trans l
  let k : ℝ := (K:ℝ)+1
  have p : 1 ≤ k := by unfold k;simp
  have r : k^2 ≤ k^3 := pow_le_pow_right₀ p (by decide)
  have q : 1 ≤ k^3 := one_le_pow₀ p
  unfold rate
  change B*((den:ℝ)+2*(den:ℝ)+3*(den:ℝ)*k^2+4*(den:ℝ)*k^3) ≤ (10:ℝ)*den*B*k^3
  linarith only [mul_le_mul_of_nonneg_left q (by positivity : 0 ≤ B*den),
    mul_le_mul_of_nonneg_left r (by positivity : 0 ≤ B*den)]

theorem rate_step (u : 0 ≤ B) {n : ℕ} (l : n ≤ K) : rate n B ≤ rate K B := by
  unfold rate
  gcongr

theorem rate_min (u : 0 ≤ B) (K : ℕ) : (2:ℝ)*den*B ≤ rate K B := by
  unfold rate
  have v : (1:ℝ) ≤ K+1 := by simp
  have e := mul_le_mul_of_nonneg_left (one_le_pow₀ (n:=3) v) (by positivity : 0 ≤ (den:ℝ)*B)
  linarith only [e,show 0 ≤ (den:ℝ)*B by positivity]

end
end A366724.GroveRind
#print axioms A366724.GroveRind.Jet.speed
#print axioms A366724.GroveRind.Jet.accel
#print axioms A366724.GroveRind.rate_min
end

/- RindTower -/
section
namespace A366724.GroveRind
open Finset
noncomputable section

open Filter Lilt
open scoped Topology
variable {z : GroveRind.Basis} {K : ℕ} {B L : ℝ} {i : ℤ} {a b c : ℚ} {x w : ℂ → ℂ}

theorem initial {f : ℂ → ℂ} (h : AnalyticAt ℂ f 0) (e : f 0=0) (l : 0 ≤ L) :
    Jet z den 0 L 1 f := by
  refine ⟨h,l,zero_le_one,?_⟩
  intro n p
  rw [Nat.eq_zero_of_le_zero p]
  simpa [term,quota,e] using (stamp_zero z).mono zero_le_one

theorem reg_track {f : ℂ → ℂ} (p : AnalyticAt ℂ f 0) (i : ℤ) :
    AnalyticAt ℂ (track f i) 0 :=
  AnalyticAt.comp (f:=fun z : ℂ ↦ i*z) (g:=f) (x:=(0:ℂ)) (by simpa using p)
    (analyticAt_const.mul analyticAt_id)

theorem law (p : Seed a b c x w) (i : ℤ) :
    ((fun t ↦ (den:ℂ)*deriv (track x i) t) =ᶠ[𝓝 0] fun t ↦ 2*(den:ℂ)*i*track w i t) ∧
    ((fun t ↦ (den:ℂ)*deriv (track w i) t) =ᶠ[𝓝 0] acc a b c (track x i) i) := by
  have h : Tendsto (fun t : ℂ ↦ i*t) (𝓝 0) (𝓝 0) := by
    have z : ContinuousAt (fun t : ℂ ↦ i*t) 0 := continuousAt_const.mul continuousAt_id
    simpa using z.tendsto
  have k (t : ℂ) := (hasDerivAt_id' t).const_mul (i:ℂ)
  constructor
  · filter_upwards [h.eventually p.near] with t l
    change (den:ℂ)*deriv (x ∘ (fun t ↦ (i:ℂ)*t)) t=_
    rw [(l.fst.comp t (k t)).deriv,track]
    ring
  filter_upwards [h.eventually p.near] with t l
  change (den:ℂ)*deriv (w ∘ (fun t ↦ (i:ℂ)*t)) t=_
  rw [(l.snd.comp t (k t)).deriv,acc,track]
  unfold Lilt.slope
  ring

theorem system (m : Model a b c) (p : Seed a b c x w) (l : |(i:ℝ)| ≤ B) (z : GroveRind.Basis)
    (K : ℕ) :
    Jet z den K (rate K B) 1 (track x i) ∧ Jet z den K (rate K B) 1 (track w i) := by
  have lx := reg_track p.reg i
  have lw := reg_track p.vel i
  have ex : track x i 0=0 := by simp [track,p.x0]
  have ew : track w i 0=0 := by simp [track,p.w0]
  have k := (abs_nonneg _).trans l
  obtain ⟨h₁,h₂⟩ := law p i
  suffices ∀ n, n ≤ K →
      Jet z den n (rate K B) 1 (track x i) ∧ Jet z den n (rate K B) 1 (track w i) from
    this K le_rfl
  intro n
  induction n with
  | zero => exact fun _ ↦ ⟨initial lx ex (rate_pos K k),initial lw ew (rate_pos K k)⟩
  | succ n ih =>
    intro r
    have q : n ≤ K := by omega
    obtain ⟨α,β⟩ := ih q
    exact ⟨from_next lx ex (β.speed l) h₁ (rate_min k K),
      from_next lw ew (α.accel m l) h₂ (rate_step k q)⟩

end
end A366724.GroveRind
#print axioms A366724.GroveRind.law
#print axioms A366724.GroveRind.system
end

/- SeamSpan -/
section
/- SeamPlane -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind

variable {z : GroveRind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

theorem Signed.power (h : Signed z p H x w) {i n : ℕ} (e : i ≤ n) :
    Raw z (p^n) (H^n) (x^i) := by
  have l := (h.num.pow i).lift (show Raw z (p^(n-i)) (H^(n-i)) 1 by
    simpa only [one_pow] using h.one.pow (n-i))
  rwa [← pow_add,← pow_add,Nat.add_sub_of_le e] at l

theorem Table.denominator (t : Table z q K a b c y u) (h : Signed z p H x w) :
    Raw z (block q*p^2) (3*height K*H^2) (base (a:ℂ) b c x y) := by
  rw [bottom,qterm]
  have q₀ := t.zero.lift h.one2
  have q₁ := t.d1.mul h.linear
  have q₂ := t.d2.mul (h.num.pow 2)
  exact ((q₀.add q₁).add q₂).widen (le_of_eq (by ring))

theorem Table.numerator (t : Table z q K a b c y u) (h : Signed z p H x w) :
    Raw z (block q*p^2) (5*height K*H^2) (Lilt.shift (a:ℂ) b c x w y u) := by
  rw [top,pterm,mul_right_comm (2:ℂ) w]
  have q₀ := t.n0.lift h.one2
  have q₁ := t.n1.mul h.linear
  have q₂ := t.n2.mul (h.num.pow 2)
  have q₃ := t.shift.twice.mul h.vel
  exact (((q₀.add q₁).add q₂).add q₃).widen (le_of_eq (by ring))

theorem Raw.mix {d x y u v : ℂ} (a : Raw z d K x) (b : Raw z d K y)
    (e : Raw z d K u) (f : Raw z d K v) : Raw z (d^2) (2*K^2) (x*y-u*v) :=
  ((a.mul b).sub (e.mul f)).fit (by ring) (le_of_eq (by ring))

theorem Table.skew_bound (t : Table z q K a b c y u) (h : Signed z p H x w) :
    Raw z (block q^2*p^2) (8*height K^2*H^2)
      (skew x y (GroveSeam.d1 (b:ℂ) c y) (GroveSeam.d2 (a:ℂ) b c y) (GroveSeam.n1 (a:ℂ) b y) (GroveSeam.n2 (b:ℂ) c y)) := by
  have e := t.n1.mix t.zero t.n0 t.d1
  have f := t.n2.mix t.zero t.n0 t.d2
  have g := t.n2.mix t.d1 t.n1 t.d2
  rw [mul_one] at e f
  exact (((e.lift h.one2).add (f.twice.mul h.linear)).add (g.mul (h.num.pow 2))).widen
    (le_of_eq (by ring))

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.Signed.power
#print axioms A366724.GroveSeam.Table.denominator
#print axioms A366724.GroveSeam.Table.numerator
#print axioms A366724.GroveSeam.Table.skew_bound
end

/- SeamFine -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind
variable {z : GroveRind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

theorem middle {y : ℂ} {a : ℚ} (e : cleared a) (h : Raw z p H y) :
    Raw z ((den:ℂ)^2*p) ((den:ℝ)^2*H) ((a:ℂ)*y) := by
  have l : Raw z den den (a:ℂ) := placed e z
  have r : Raw z ((den:ℂ)^2) ((den:ℝ)^2) (a:ℂ) := by
    simpa only [sq] using l.lift (seedD z)
  exact r.mul h

theorem middle0 (h : Raw z p H y) :
    Raw z ((den:ℂ)^2*p) ((den:ℝ)^2*H) y := by
  simpa only [one_mul] using (seedD2 z).mul h

theorem Table.fine_bound (t : Table z q K a b c y u) (h : Signed z p H x w)
    (m : Model a b c) :
    Raw z ((den:ℂ)^2*block q*p^4) (20*(den:ℝ)^2*height K*H^4)
      (fine (a:ℂ) b c x (GroveSeam.d1 (b:ℂ) c y) (GroveSeam.d2 (a:ℂ) b c y)) := by
  have z₀ := middle0 t.zero
  have A := middle m.a0 t.zero
  have B := middle m.b0 t.zero
  have C := middle m.c0 t.zero
  rw [mul_one] at A B C
  have t₁ := A.twice.sub (middle0 t.d1)
  have t₂ := (B.sub (middle0 t.d2)).triple
  have t₃ := (C.four.add (middle m.b0 t.d1)).sub (middle m.a0 t.d2).twice
  have t₄ := (middle m.c0 t.d1).twice.sub (middle m.b0 t.d2)
  have p₀ := z₀.lift (show Raw z (p^4) (H^4) 1 by simpa only [one_pow] using h.one.pow 4)
  have p₁ := t₁.mul (show Raw z (p^4) (H^4) x by
    simpa only [pow_one] using h.power (by decide : 1 ≤ 4))
  have p₂ := t₂.mul (h.power (by decide : 2 ≤ 4))
  have p₃ := t₃.mul (h.power (by decide : 3 ≤ 4))
  have p₄ := t₄.mul (h.num.pow 4)
  rw [fine,mul_assoc (2:ℂ) (a:ℂ) (GroveSeam.d2 (a:ℂ) b c y),
    mul_assoc (2:ℂ) (c:ℂ) (GroveSeam.d1 (b:ℂ) c y)]
  exact ((((p₀.add p₁).add p₂).add p₃).add p₄).widen (le_of_eq (by ring))

theorem Table.addition_bound (t : Table z q K a b c y u)
    (f : Signed z p H x w) (g : Signed z q K y u) (m : Model a b c) :
    Raw z ((block q*p^2)^2) ((8*height K*H^2)^2) (addition (a:ℂ) b c x w y u) := by
  have l := f.vel.mul (t.skew_bound f)
  have r := g.vel.mul (t.fine_bound f m)
  have e : p^2*(block q^2*p^2)=(block q*p^2)^2 := by ring
  have h : q^2*((den:ℂ)^2*block q*p^4)=(block q*p^2)^2 := by unfold block;ring
  rw [e] at l
  rw [h] at r
  apply (l.add r).widen
  unfold height
  linarith only [show 0 ≤ (den:ℝ)^4*K^4*H^4 by positivity]

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.Table.fine_bound
#print axioms A366724.GroveSeam.Table.addition_bound
end

/- SeamAdd -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind GroveStem
variable {z : GroveRind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

theorem block_nonzero (n : q ≠ 0) : block q ≠ 0 := by
  have t : den ≠ 0 := by have := den_bounds.1;omega
  unfold block
  exact mul_ne_zero (pow_ne_zero _ (by exact_mod_cast t)) (pow_ne_zero _ n)

theorem height_big (k : 1 ≤ K) : 1 ≤ height K := by
  have d : (1:ℝ) ≤ den := by exact_mod_cast den_bounds.1
  exact one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ d)) (one_le_pow₀ k)

theorem combine_cost {r s : ℂ} (f : Signed z p H x w) (g : Signed z q K y u)
    (m : Model a b c) (nz : base (a:ℂ) b c x y ≠ 0)
    (j : base (a:ℂ) b c x y*r=Lilt.shift (a:ℂ) b c x w y u)
    (k : base (a:ℂ) b c x y^2*s=addition (a:ℂ) b c x w y u) :
    Height z (8*height K*H^2) r s := by
  have t := Table.make m g
  have r₀ := height_big g.bound
  have e := zero_le_one.trans r₀
  have a₀ : 0 ≤ height K*H^2 := by positivity
  let C := block q*p^2
  let B := base (a:ℂ) b c x y
  refine ⟨C*B,one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le (by norm_num) r₀) (one_le_pow₀ f.bound),
    mul_ne_zero (mul_ne_zero (block_nonzero g.nz) (pow_ne_zero _ f.nz)) nz,?_,?_,?_⟩
  · rw [Raw,mul_one]
    exact Stamp.mono (t.denominator f) (by linarith only [a₀])
  · rw [Raw,mul_assoc,show B*r=_ from j]
    exact Stamp.mono (t.numerator f) (by linarith only [a₀])
  rw [Raw,mul_pow,mul_assoc,show B^2*s=_ from k]
  exact t.addition_bound f g m

theorem combine_exp (m n : ℕ) : 8*height (2^n)*(2^m)^2 ≤ (2:ℝ)^(2*m+2*n+136) := by
  have h : (den:ℝ) ≤ 2^64 := by exact_mod_cast den_bounds.2
  unfold height
  apply le_trans (b:=(8:ℝ)*(16*(2^64)^2*(2^n)^2)*(2^m)^2)
  · gcongr
  rw [pow_add (2:ℝ) (2*m+2*n),pow_add (2:ℝ) (2*m) (2*n),mul_comm 2 m,
    mul_comm 2 n,pow_mul,pow_mul]
  have p : (0:ℝ) ≤ (2^m)^2*(2^n)^2 := by positivity
  norm_num
  linarith only [p]

theorem Height.weaken (f : Height z H x w) (h : H ≤ K) : Height z K x w := by
  obtain ⟨q,s⟩ := f
  exact ⟨q,s.raise h⟩

variable {X W : ℂ → ℂ}

theorem add_cost (h : Wide a b c X W) (d : Params a b c) (m : Model a b c)
    {l r : ℕ} {s t : ℝ} (u : Height z (2^l) (X s) (W s))
    (v : Height z (2^r) (X t) (W t)) :
    Height z (2^(2*l+2*r+136)) (X ((s+t:ℝ):ℂ)) (W ((s+t:ℝ):ℂ)) := by
  obtain ⟨p,f⟩ := u
  obtain ⟨q,g⟩ := v
  obtain ⟨i,j,k⟩ := normalized h d s t
  exact (combine_cost f g m i j k).weaken (combine_exp _ _)

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.block_nonzero
#print axioms A366724.GroveSeam.combine_cost
#print axioms A366724.GroveSeam.add_cost
end

/- SeamMultiple -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind GroveStem

variable {z : GroveRind.Basis} {p : ℂ} {H : ℝ} {x w : ℂ}
theorem Signed.neg (h : Signed z p H x w) : Signed z p H x (-w) :=
  ⟨h.bound,h.nz,h.one,h.num,h.vel.neg⟩

variable {a b c : ℚ} {X W : ℂ → ℂ} {t : ℝ} {L : ℕ}

theorem divide (L n j k i l : ℕ) (v : 136 ≤ L) (eq : n=i+l) (f : i ≤ l)
    (g : l ≤ i+1) (p : j+L ≤ 2*L*i^2) (q : k+L ≤ 2*L*l^2) :
    2*j+2*k+136+L ≤ 2*L*n^2 := by
  rcases (show l=i ∨ l=i+1 by omega) with m|m <;> subst l <;> subst n <;>
    linarith only [p,q,v]

theorem multiple (h : Wide a b c X W) (d : Params a b c) (m : GroveRind.Model a b c)
    (v : 136 ≤ L) (u : Height z (2^L) (X t) (W t)) (n : ℕ) (p : 0 < n) :
    ∃ e : ℕ, e+L ≤ 2*L*n^2 ∧ Height z (2^e) (X ((n*t:ℝ):ℂ)) (W ((n*t:ℝ):ℂ)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases l : n=1
    · subst n
      exact ⟨L,by rw [one_pow,mul_one];omega,by simpa using u⟩
    let r := n/2
    let s := n-r
    have nr : r < n := by unfold r;omega
    have ns : s < n := by unfold s r;omega
    obtain ⟨i,f,y⟩ := ih r nr (by unfold r;omega)
    obtain ⟨j,g,w⟩ := ih s ns (by unfold s r;omega)
    have eq : n=r+s := by unfold s;omega
    refine ⟨_,divide L n i j r s v eq (by unfold s r;omega) (by unfold s r;omega) f g,?_⟩
    have e : (n:ℝ)*t=r*t+s*t := by rw [eq,Nat.cast_add,add_mul]
    rw [e]
    exact add_cost h d m y w

theorem nsmul (h : Wide a b c X W) (d : Params a b c) (m : GroveRind.Model a b c)
    (v : 136 ≤ L) (u : Height z (2^L) (X t) (W t)) (n : ℕ) :
    Height z (2^(2*L*n^2)) (X ((n*t:ℝ):ℂ)) (W ((n*t:ℝ):ℂ)) := by
  rcases Nat.eq_zero_or_pos n with e|p
  · subst n
    simpa [h.root.x0,h.root.w0] using tiny z
  obtain ⟨k,l,t⟩ := multiple h d m v u n p
  exact t.weaken (pow_le_pow_right₀ (by norm_num) (by omega))

theorem signed (h : Wide a b c X W) (d : Params a b c) (m : GroveRind.Model a b c)
    (v : 136 ≤ L) (u : Height z (2^L) (X t) (W t)) (n : ℤ) :
    Height z (2^(2*L*n.natAbs^2)) (X ((n*t:ℝ):ℂ)) (W ((n*t:ℝ):ℂ)) := by
  have q := nsmul h d m v u n.natAbs
  rcases le_total 0 n with l|l
  · have e : (n:ℝ)=n.natAbs := by
      have j := congrArg (fun u : ℤ ↦ (u:ℝ)) (show n=(n.natAbs:ℤ) by rw [Int.natCast_natAbs,abs_of_nonneg l])
      simpa only [Int.cast_natCast] using j
    rw [e];exact q
  have e : (n:ℝ)= -(n.natAbs:ℝ) := by
    have j := congrArg (fun u : ℤ ↦ (u:ℝ)) (show n= -(n.natAbs:ℤ) by
      rw [Int.natCast_natAbs,abs_of_nonpos l,neg_neg])
    simp only [Int.cast_neg,Int.cast_natCast] at j
    exact j
  rw [e,neg_mul,(h.neg _).1,(h.neg _).2]
  obtain ⟨p,r⟩ := q
  exact ⟨p,r.neg⟩

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.divide
#print axioms A366724.GroveSeam.multiple
#print axioms A366724.GroveSeam.signed
end

/- SeamSum -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind GroveStem Finset
variable {z : GroveRind.Basis} {X W : ℂ → ℂ} {a b c : ℚ}

theorem list_height {ι : Type} [DecidableEq ι] (f : ι → ℝ) (h : Wide a b c X W)
    (d : Params a b c) (u : Model a b c) (L : ℕ) (p : 136 ≤ L) (s : Finset ι)
    (m : ∀ i ∈ s, Height z (2^L) (X (f i)) (W (f i))) :
    Height z (2^(5^s.card*L)) (X ((∑ i ∈ s, f i:ℝ):ℂ)) (W ((∑ i ∈ s, f i:ℝ):ℂ)) := by
  induction s using Finset.induction_on with
  | empty =>
    rw [sum_empty,Complex.ofReal_zero,h.root.x0,h.root.w0]
    exact (tiny _).weaken (one_le_pow₀ (by norm_num))
  | @insert i s e ih =>
    have w := ih fun j k ↦ m _ (mem_insert_of_mem k)
    have y := m i (mem_insert_self _ _)
    rw [sum_insert e,card_insert_of_notMem e,pow_succ' 5]
    apply (add_cost h d u y w).weaken
    apply pow_le_pow_right₀ (by norm_num)
    have k := Nat.le_mul_of_pos_left L (by positivity : 0 < 5^s.card)
    linarith only [k,p]

theorem combine_five (h : Wide a b c X W) (d : Params a b c) (u : Model a b c)
    {ι : Type} [Fintype ι] (card : Fintype.card ι ≤ 5) {v : ι → ℤ} {A : ℕ}
    (p : 0 < A) (l : ∀ i, (v i).natAbs ≤ A) (f : ι → ℝ)
    (m : ∀ i, Height z (2^65536) (X (f i)) (W (f i))) :
    Height z (2^(536870912*A^2))
      (X ((∑ i, v i*f i:ℝ):ℂ)) (W ((∑ i, v i*f i:ℝ):ℂ)) := by
  classical
  have c : 136 ≤ 2*65536*A^2 := by
    have r : 1 ≤ A^2 := one_le_pow₀ p
    omega
  have g (i : ι) (_ : i ∈ univ) : Height z (2^(2*65536*A^2))
      (X ((v i*f i:ℝ):ℂ)) (W ((v i*f i:ℝ):ℂ)) := by
    apply (signed h d u (L:=65536) (by decide) (m i) (v i)).weaken
    exact pow_le_pow_right₀ (by norm_num) (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (l i) 2))
  apply (list_height (fun i ↦ v i*f i) h d u _ c univ g).weaken
  apply pow_le_pow_right₀ (by norm_num)
  rw [card_univ,← mul_assoc]
  apply Nat.mul_le_mul_right
  have y := Nat.pow_le_pow_right (by decide : 0 < 5) card
  exact le_trans (Nat.mul_le_mul_right _ y) (by decide)

theorem resample (h : Wide a b c X W) (d : Params a b c) (u : Model a b c)
    {A J n : ℕ} (p : 0 < A) (l : n ≤ J) {σ : ℝ}
    (t : Height z (2^(536870912*A^2)) (X σ) (W σ)) :
    Height z (2^(1073741824*A^2*J^2)) (X ((n*σ:ℝ):ℂ)) (W ((n*σ:ℝ):ℂ)) := by
  have g : 136 ≤ 536870912*A^2 := by have : 1 ≤ A^2 := one_le_pow₀ p;omega
  apply (nsmul h d u g t n).weaken
  apply pow_le_pow_right₀ (by norm_num)
  rw [← mul_assoc 2]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left l 2)

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.list_height
#print axioms A366724.GroveSeam.combine_five
#print axioms A366724.GroveSeam.resample
end

/- SeamJet -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind GroveWisp GroveStem Filter
open scoped Topology

def fromX (a b c : ℚ) (q y : ℂ) (x : ℂ → ℂ) (t : ℂ) :=
  block q*base (a:ℂ) b c (x t) y

def fromY (a b c : ℚ) (q y u : ℂ) (x w : ℂ → ℂ) (t : ℂ) :=
  block q*Lilt.shift (a:ℂ) b c (x t) (w t) y u

def quota2 (N : ℕ) (K : ℝ) := 8*height K*((N:ℝ)+1)^2

variable {z : GroveRind.Basis} {a b c : ℚ} {Q y u : ℂ} {K L : ℝ} {N : ℕ}
    {x w : ℂ → ℂ}

theorem Table.jet_bottom (p : Table z Q K a b c y u) (f : Jet z den N L 1 x) :
    Jet z den N L (quota2 N K) (fromX a b c Q y x) := by
  have α := Jet.const den N f.scale (show Stamp z _ _ from p.zero)
  have β := f.smul (show Stamp z _ _ from p.d1)
  have γ := (f.power 2).smul (show Stamp z _ _ from p.d2)
  have e : 0 ≤ height K := Stamp.pos p.zero
  refine (((α.add β).add γ).weaken ?_).congr ?_
  · unfold quota2
    linarith only [e,mul_nonneg e (Nat.cast_nonneg N : 0 ≤ (N:ℝ)),
      mul_nonneg e (sq_nonneg (N:ℝ))]
  exact Eventually.of_forall fun t ↦ by simp only [fromX,bottom,qterm,Pi.add_apply,Pi.pow_apply];ring

theorem Table.jet_top (p : Table z Q K a b c y u) (f : Jet z den N L 1 x)
    (g : Jet z den N L 1 w) :
    Jet z den N L (quota2 N K) (fromY a b c Q y u x w) := by
  have α := Jet.const den N f.scale (show Stamp z _ _ from p.n0)
  have β := f.smul (show Stamp z _ _ from p.n1)
  have γ := (f.power 2).smul (show Stamp z _ _ from p.n2)
  have δ := g.smul (show Stamp z _ _ from p.shift.twice)
  have e : 0 ≤ height K := Stamp.pos p.zero
  refine ((((α.add β).add γ).add δ).weaken ?_).congr ?_
  · unfold quota2
    linarith only [e,mul_nonneg e (Nat.cast_nonneg N : 0 ≤ (N:ℝ)),
      mul_nonneg e (sq_nonneg (N:ℝ))]
  exact Eventually.of_forall fun t ↦ by simp only [fromY,top,pterm,Pi.add_apply,Pi.pow_apply];ring

theorem local_cover (h : Wide a b c x w) (i : ℤ) (s : ℝ) (q : ℂ) :
    fromY a b c q (x s) (w s) (track x i) (track w i) =ᶠ[𝓝 0]
    fromX a b c q (x s) (track x i)*drift x i s := by
  have v := h.add s 0
  rw [Complex.ofReal_zero] at v
  unfold pairL pairR at v
  push_cast at v
  have k : Tendsto (fun t : ℂ ↦ i*t) (𝓝 0) (𝓝 0) := by
    have z : ContinuousAt (fun t : ℂ ↦ i*t) 0 := continuousAt_const.mul continuousAt_id
    simpa using z.tendsto
  filter_upwards [k.eventually v] with t eq
  simp only [fromY,fromX,Pi.mul_apply,drift,track,mul_assoc,eq]

theorem init_cover (h : Wide a b c x w) (i : ℤ) (s : ℝ) (q : ℂ) :
    fromX a b c q (x s) (track x i) 0=block q := by
  simp [fromX,track,h.root.x0,start_base]

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.Table.jet_bottom
#print axioms A366724.GroveSeam.Table.jet_top
#print axioms A366724.GroveSeam.local_cover
#print axioms A366724.GroveSeam.init_cover
end

/- SeamCover -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section

open GroveRind GroveWisp GroveStem Filter
open scoped Topology

structure Cover (z : GroveRind.Basis) (N : ℕ) (L H : ℝ) (f : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ f 0
  pair : ∃ p q, Jet z den N L H p ∧ Jet z den N L H q ∧
    q 0 ≠ 0 ∧ p =ᶠ[𝓝 0] q*f

variable {z : GroveRind.Basis} {a b c : ℚ} {i : ℤ} {s t K B : ℝ} {x w : ℂ → ℂ}
    {N : ℕ}

theorem cover (h : Wide a b c x w) (m : Model a b c)
    (l : |(i:ℝ)| ≤ B) (v : Height z K (x s) (w s)) (N : ℕ) :
    Cover z N (rate N B) (quota2 N K) (drift x i s) := by
  have p := h.root
  push_cast at p
  obtain ⟨q,e⟩ := v
  have d := Table.make m e
  obtain ⟨α,β⟩ := GroveRind.system m p l z N
  refine ⟨dr (h.active s).reg _,_,_,d.jet_top α β,d.jet_bottom α,?_,local_cover h i s q⟩
  rw [init_cover h]
  exact block_nonzero e.nz

theorem norm_cover {L H : ℝ} {f : ℂ → ℂ} (p : Cover z N L H f) (u : z 0=1) :
    ∃ a b, Jet z den N L H a ∧ Jet z den N L H b ∧ b 0 ≠ 0 ∧ ‖b 0‖ ≤ H ∧
      a =ᶠ[𝓝 0] b*f := by
  obtain ⟨a,b,c,d,e,v⟩ := p.pair
  refine ⟨a,b,c,d,e,?_,v⟩
  simpa [term,quota] using (d.coef 0 (Nat.zero_le _)).small u

theorem height_zero {a b c : ℚ} (h : RealCurve a b c x w t) (n : ℕ) :
    Height z (2^n) (x (2*t:ℝ)) (w (2*t:ℝ)) := by
  have e : re x (2*t)=0 := h.cycle.run.twice h.cycle.turn
  have r := h.cycle.run.energy (2*t)
  rw [e,rhs,zero_mul] at r
  have l := sq_eq_zero_iff.mp r
  rw [← h.flow.value,← h.flow.speed,e,l,Complex.ofReal_zero]
  exact (tiny z).weaken (one_le_pow₀ (by norm_num))

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.cover
#print axioms A366724.GroveSeam.norm_cover
#print axioms A366724.GroveSeam.height_zero
end
end

/- KiteBox -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

variable {ι : Type} [Fintype ι]
abbrev digit (H : ℕ) (ι : Type) := ι → Fin (H+1)

def dot {K H : ℕ} (f : Fin K → ι → ℤ) (x : digit H ι) (j : Fin K) :=
  ∑ i, f j i*(x i).val

theorem small_dot {K H S : ℕ} {f : Fin K → ι → ℤ} (b : ∀ j i, |f j i| ≤ S)
    (x : digit H ι) (j : Fin K) : |dot f x j| ≤ (Fintype.card ι:ℤ)*S*H := by
  unfold dot
  apply (abs_sum_le_sum_abs _ _).trans
  rw [mul_assoc]
  have h (i : ι) : |f j i * (x i).val| ≤ (S:ℤ)*H := by
    rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ ((x i).val:ℤ))]
    exact mul_le_mul (b j i) (by omega) (by positivity) (by positivity)
  simpa only [card_univ,nsmul_eq_mul] using sum_le_card_nsmul univ _ _ (fun i _ ↦ h i)

theorem choose {K H S : ℕ} {f : Fin K → ι → ℤ} (b : ∀ j i, |f j i| ≤ S)
    (l : (2*(Fintype.card ι*S*H)+1)^K < (H+1)^Fintype.card ι) :
    ∃ x : ι → ℤ, x ≠ 0 ∧ (∀ i, |x i| ≤ H) ∧ (∀ j, (∑ i, f j i*x i)=0) := by
  classical
  let D := Fintype.card ι*S*H
  let g := fun (x : digit H ι) (j : Fin K) ↦
    (⟨(dot f x j+D).toNat,by
        have h := (abs_le.mp (small_dot b x j)).2
        have k : dot f x j ≤ D := by unfold D;push_cast;exact h
        omega⟩ : Fin (2*D+1))
  have count : Fintype.card (Fin K → Fin (2*D+1)) < Fintype.card (digit H ι) := by
    unfold digit
    simpa only [Fintype.card_fun,Fintype.card_fin] using l
  obtain ⟨y,z,n,e⟩ := Fintype.exists_ne_map_eq_of_card_lt g count
  refine ⟨fun i ↦ ((y i).val:ℤ)-(z i).val,?_,?_,?_⟩
  · intro m
    exact n (funext fun i ↦ Fin.ext (by
      have u := congrFun m i
      dsimp only [Pi.zero_apply] at u
      omega))
  · intro i
    change |((y i).val:ℤ)-(z i).val| ≤ H
    rw [abs_le]
    omega
  intro j
  have t := congrArg Fin.val (congrFun e j)
  change (dot f y j+D).toNat=(dot f z j+D).toNat at t
  have p (x : digit H ι) : -(D:ℤ) ≤ dot f x j := by
    unfold D
    push_cast
    exact (abs_le.mp (small_dot b x j)).1
  have eq : dot f y j=dot f z j := by have := p y;have := p z;omega
  simp only [mul_sub,sum_sub_distrib,sub_eq_zero]
  exact eq

end
end A366724.GroveKite
#print axioms A366724.GroveKite.small_dot
#print axioms A366724.GroveKite.choose
end

/- KiteSupply -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

structure Supply (Z M q d e : ℕ) : Prop where
  z : 1048576 ≤ Z
  scale : M ≤ Z^68
  core : d*e=2097152*q
  area : d*e ≤ Z^134
  big : Z^14 ≤ d
  wide : Z^14 ≤ e

namespace Supply
variable {Z M q d e : ℕ}

theorem one (s : Supply Z M q d e) : 1 < Z := by have := s.z;omega
theorem base (s : Supply Z M q d e) : 1 ≤ Z := s.one.le

theorem spare (s : Supply Z M q d e) : d+e+270 ≤ q := by
  have h : 8388608 ≤ Z^14 := by
    have l := Nat.pow_le_pow_right s.base (by decide : 2 ≤ 14)
    exact le_trans (by decide : 8388608 ≤ (1048576:ℕ)^2) ((Nat.pow_le_pow_left s.z _).trans l)
  have a := h.trans s.big
  have b := h.trans s.wide
  have l := Nat.mul_le_mul_left d b
  have k := Nat.mul_le_mul_right e a
  have := s.core
  omega

theorem qpos (s : Supply Z M q d e) : 0 < q := by have := s.spare;omega

theorem space (s : Supply Z M q d e) : 32*q+1 ≤ Z^135 := by
  have u := s.core
  have v := s.area
  have h : 32*q+1 ≤ d*e := by have := s.qpos;omega
  exact h.trans (v.trans (Nat.pow_le_pow_right s.base (by decide)))

theorem other (s : Supply Z M q d e) : (d+1)*(e+1) ≤ Z^270 := by
  have l := s.spare
  have v := s.space
  rw [show 270=135+135 from rfl,pow_add]
  exact Nat.mul_le_mul (by omega) (by omega)

theorem stored (s : Supply Z M q d e) :
    2*( (d+1)*(e+1)*Z^(800*(32*q))*Z^q )+1 ≤ Z^(1000*(32*q)) := by
  have u : 1 ≤ (d+1)*(e+1)*Z^(800*(32*q))*Z^q :=
    Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos s.base _)) (pow_pos s.base _)
  refine le_trans (b:=Z*(Z^270*Z^(800*(32*q))*Z^q)) ?_ ?_
  · refine le_trans (b:=3*((d+1)*(e+1)*Z^(800*(32*q))*Z^q)) (by omega) ?_
    exact Nat.mul_le_mul (by have := s.z;omega)
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ s.other))
  rw [← pow_add,← pow_add,← pow_succ']
  exact Nat.pow_le_pow_right s.base (by have := s.qpos;omega)

theorem holds (s : Supply Z M q d e) :
    (2*((d+1)*(e+1)*Z^(800*(32*q))*Z^q)+1)^(32*q) <
      (Z^q+1)^((d+1)*(e+1)) := by
  apply lt_of_le_of_lt (Nat.pow_le_pow_left s.stored _)
  apply lt_of_lt_of_le _ (Nat.pow_le_pow_left (Nat.le_succ (Z^q)) _)
  rw [← pow_mul,← pow_mul]
  apply pow_lt_pow_right₀ s.one
  have t : d*e ≤ (d+1)*(e+1) := Nat.mul_le_mul (Nat.le_succ _) (Nat.le_succ _)
  have r := Nat.mul_le_mul_left q t
  rw [s.core] at r
  nlinarith only [r,show 0 < q^2 from pow_pos s.qpos _]

end Supply

end
end A366724.GroveKite
#print axioms A366724.GroveKite.Supply.spare
#print axioms A366724.GroveKite.Supply.space
#print axioms A366724.GroveKite.Supply.holds
end

/- KiteBand -/
section
namespace A366724.GroveKite
open Finset
noncomputable section

variable {Z T M A B : ℕ}

structure Bands (Z T M : ℕ) : Prop where
  even : 2 ∣ Z
  big : 1048576 ≤ Z
  lower : Z^64 ≤ M
  scale : M ≤ Z^68
  half : 2*T=Z^16

theorem pick_band (m : 2^1280 ≤ M) : ∃ Z T : ℕ, Bands Z T M := by
  have b : 1 ≤ M := le_trans (one_le_pow₀ (by decide)) m
  obtain ⟨k,l,u⟩ := exists_nat_pow_near b (by decide : (1:ℕ) < 2^64)
  have x : 20 ≤ k := by
    by_contra! h
    have y := Nat.pow_le_pow_right (by decide : 0 < 2^64) (show k+1 ≤ 20 by omega)
    have e : (2:ℕ)^1280=(2^64)^20 := by decide +kernel
    exact (u.trans_le y).not_ge (e.symm.trans_le m)
  have y : 2 ∣ 2^k := dvd_pow_self 2 (by omega)
  obtain ⟨t,e⟩ := (y.trans (dvd_pow_self _ (by decide : 16 ≠ 0)))
  refine ⟨2^k,t,y,?_,?_,?_,e.symm⟩
  · exact le_trans (by decide : 1048576 ≤ (2:ℕ)^20) (Nat.pow_le_pow_right (by decide) x)
  · rw [← pow_mul,mul_comm k]
    rwa [← pow_mul] at l
  apply u.le.trans
  rw [← pow_mul,← pow_mul]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem Bands.one (h : Bands Z T M) : 1 < Z := by have := h.big;omega

theorem Bands.window (h : Bands Z T M) : 4 < T ∧ T^4 < M ∧ 64*Z^14 < T^2 := by
  have s := h.one
  have z := h.big
  have p : Z ≤ Z^16 := Nat.le_self_pow (by decide) Z
  have k := h.half
  have l : 4 < T := by omega
  refine ⟨l,?_,?_⟩
  · apply lt_of_lt_of_le _ h.lower
    rw [show 64=16*4 from rfl,pow_mul,← k]
    exact Nat.pow_lt_pow_left (by omega) (by decide)
  have f : 256 < Z^18 := lt_of_lt_of_le (by omega : 256 < Z) (Nat.le_self_pow (by decide) Z)
  have t : 0 < Z^14 := pow_pos (by omega) _
  have v := Nat.mul_lt_mul_of_pos_left f t
  rw [← pow_add,show 14+18=16*2 from rfl,pow_mul,← k] at v
  nlinarith only [v]

end
end A366724.GroveKite
#print axioms A366724.GroveKite.pick_band
#print axioms A366724.GroveKite.Bands.window
end

/- KiteGrid -/
section
namespace A366724.GroveKite
open Finset
noncomputable section
variable {Z T M A B : ℕ}
def side (Z A : ℕ) := Z^14*A^2
def chip (Z A B : ℕ) := side Z B*side Z A/2097152
def jets (Z A B : ℕ) := 16*Z^25*(A*B)^2

theorem product (Z A B : ℕ) : side Z B*side Z A=Z^28*(A*B)^2 := by
  unfold side
  ring

theorem Bands.exact (s : Bands Z T M) (A B : ℕ) :
    side Z B*side Z A=2097152*chip Z A B := by
  have d : 2097152 ∣ side Z B*side Z A := by
    rw [product]
    apply dvd_mul_of_dvd_left
    have v : 2^21 ∣ Z^21 := pow_dvd_pow_of_dvd s.even _
    exact v.trans (pow_dvd_pow _ (by decide))
  exact (Nat.mul_div_cancel' d).symm

theorem Bands.area (s : Bands Z T M) (r : T*A*B ≤ 4*M) :
    Z^16*(A*B) ≤ 8*M := by
  rw [← s.half]
  linarith only [r]

theorem Bands.supply (s : Bands Z T M) (p : 0 < A) (q : 0 < B)
    (r : T*A*B ≤ 4*M) :
    Supply Z M (chip Z A B) (side Z B) (side Z A) := by
  refine ⟨s.big,s.scale,s.exact _ _,?_,Nat.le_mul_of_pos_right _ (pow_pos q _),
    Nat.le_mul_of_pos_right _ (pow_pos p _)⟩
  have k : A*B ≤ 8*Z^52 := by
    apply Nat.le_of_mul_le_mul_left _ (pow_pos (show 0 < Z by have := s.one;omega) 16)
    rw [mul_left_comm (Z^16) 8,← pow_add]
    exact (s.area r).trans (Nat.mul_le_mul_left 8 s.scale)
  have b : 8*Z^52 ≤ Z^53 := by
    rw [show 53=52+1 from rfl,pow_succ' Z 52]
    exact Nat.mul_le_mul_right _ (by have := s.big;omega)
  rw [product]
  apply (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (k.trans b) 2)).trans
  rw [← pow_mul,← pow_add]

theorem Bands.ample (s : Bands Z T M) {A : ℕ} (p : 0 < A) :
    Z^3+2 ≤ side Z A := by
  have e : Z^3 ≤ Z^13 := Nat.pow_le_pow_right s.one.le (by decide)
  unfold side
  apply le_trans _ (Nat.le_mul_of_pos_right _ (pow_pos p 2))
  rw [show 14=13+1 from rfl,pow_succ' Z 13]
  have z := Nat.mul_le_mul_right (Z^13) (show 3 ≤ Z by have := s.big;omega)
  have l : 1 ≤ Z^13 := one_le_pow₀ s.one.le
  omega

theorem Bands.total (s : Bands Z T M) (p : 0 < A) (q : 0 < B) :
    12*side Z B*side Z A < Z^3*jets Z A B := by
  rw [mul_assoc,product,jets,mul_assoc 16,mul_left_comm (Z^3) 16,← mul_assoc (Z^3),← pow_add]
  exact Nat.mul_lt_mul_of_pos_right (by decide)
    (mul_pos (pow_pos (by have := s.one;omega) _) (by positivity))

end
end A366724.GroveKite
#print axioms A366724.GroveKite.Bands.supply
#print axioms A366724.GroveKite.Bands.ample
#print axioms A366724.GroveKite.Bands.total
end
