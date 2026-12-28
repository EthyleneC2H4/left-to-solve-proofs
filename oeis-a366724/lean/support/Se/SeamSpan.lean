import SeamMove
import SeamCoeff
import WispReady
import RindTower

/- SeamPlane -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind

variable {z : Rind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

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
      (skew x y (Seam.d1 (b:ℂ) c y) (Seam.d2 (a:ℂ) b c y) (Seam.n1 (a:ℂ) b y) (Seam.n2 (b:ℂ) c y)) := by
  have e := t.n1.mix t.zero t.n0 t.d1
  have f := t.n2.mix t.zero t.n0 t.d2
  have g := t.n2.mix t.d1 t.n1 t.d2
  rw [mul_one] at e f
  exact (((e.lift h.one2).add (f.twice.mul h.linear)).add (g.mul (h.num.pow 2))).widen
    (le_of_eq (by ring))

end
end A366724.Seam
#print axioms A366724.Seam.Signed.power
#print axioms A366724.Seam.Table.denominator
#print axioms A366724.Seam.Table.numerator
#print axioms A366724.Seam.Table.skew_bound
end

/- SeamFine -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind
variable {z : Rind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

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
      (fine (a:ℂ) b c x (Seam.d1 (b:ℂ) c y) (Seam.d2 (a:ℂ) b c y)) := by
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
  rw [fine,mul_assoc (2:ℂ) (a:ℂ) (Seam.d2 (a:ℂ) b c y),
    mul_assoc (2:ℂ) (c:ℂ) (Seam.d1 (b:ℂ) c y)]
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
end A366724.Seam
#print axioms A366724.Seam.Table.fine_bound
#print axioms A366724.Seam.Table.addition_bound
end

/- SeamAdd -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind Stem
variable {z : Rind.Basis} {a b c : ℚ} {p q x w y u : ℂ} {H K : ℝ}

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
end A366724.Seam
#print axioms A366724.Seam.block_nonzero
#print axioms A366724.Seam.combine_cost
#print axioms A366724.Seam.add_cost
end

/- SeamMultiple -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind Stem

variable {z : Rind.Basis} {p : ℂ} {H : ℝ} {x w : ℂ}
theorem Signed.neg (h : Signed z p H x w) : Signed z p H x (-w) :=
  ⟨h.bound,h.nz,h.one,h.num,h.vel.neg⟩

variable {a b c : ℚ} {X W : ℂ → ℂ} {t : ℝ} {L : ℕ}

theorem divide (L n j k i l : ℕ) (v : 136 ≤ L) (eq : n=i+l) (f : i ≤ l)
    (g : l ≤ i+1) (p : j+L ≤ 2*L*i^2) (q : k+L ≤ 2*L*l^2) :
    2*j+2*k+136+L ≤ 2*L*n^2 := by
  rcases (show l=i ∨ l=i+1 by omega) with m|m <;> subst l <;> subst n <;>
    linarith only [p,q,v]

theorem multiple (h : Wide a b c X W) (d : Params a b c) (m : Rind.Model a b c)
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

theorem nsmul (h : Wide a b c X W) (d : Params a b c) (m : Rind.Model a b c)
    (v : 136 ≤ L) (u : Height z (2^L) (X t) (W t)) (n : ℕ) :
    Height z (2^(2*L*n^2)) (X ((n*t:ℝ):ℂ)) (W ((n*t:ℝ):ℂ)) := by
  rcases Nat.eq_zero_or_pos n with e|p
  · subst n
    simpa [h.root.x0,h.root.w0] using tiny z
  obtain ⟨k,l,t⟩ := multiple h d m v u n p
  exact t.weaken (pow_le_pow_right₀ (by norm_num) (by omega))

theorem signed (h : Wide a b c X W) (d : Params a b c) (m : Rind.Model a b c)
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
end A366724.Seam
#print axioms A366724.Seam.divide
#print axioms A366724.Seam.multiple
#print axioms A366724.Seam.signed
end

/- SeamSum -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind Stem Finset
variable {z : Rind.Basis} {X W : ℂ → ℂ} {a b c : ℚ}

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
end A366724.Seam
#print axioms A366724.Seam.list_height
#print axioms A366724.Seam.combine_five
#print axioms A366724.Seam.resample
end

/- SeamJet -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind Wisp Stem Filter
open scoped Topology

def fromX (a b c : ℚ) (q y : ℂ) (x : ℂ → ℂ) (t : ℂ) :=
  block q*base (a:ℂ) b c (x t) y

def fromY (a b c : ℚ) (q y u : ℂ) (x w : ℂ → ℂ) (t : ℂ) :=
  block q*Lilt.shift (a:ℂ) b c (x t) (w t) y u

def quota2 (N : ℕ) (K : ℝ) := 8*height K*((N:ℝ)+1)^2

variable {z : Rind.Basis} {a b c : ℚ} {Q y u : ℂ} {K L : ℝ} {N : ℕ}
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
end A366724.Seam
#print axioms A366724.Seam.Table.jet_bottom
#print axioms A366724.Seam.Table.jet_top
#print axioms A366724.Seam.local_cover
#print axioms A366724.Seam.init_cover
end

/- SeamCover -/
section
namespace A366724.Seam
open Lilt
noncomputable section

open Rind Wisp Stem Filter
open scoped Topology

structure Cover (z : Rind.Basis) (N : ℕ) (L H : ℝ) (f : ℂ → ℂ) : Prop where
  reg : AnalyticAt ℂ f 0
  pair : ∃ p q, Jet z den N L H p ∧ Jet z den N L H q ∧
    q 0 ≠ 0 ∧ p =ᶠ[𝓝 0] q*f

variable {z : Rind.Basis} {a b c : ℚ} {i : ℤ} {s t K B : ℝ} {x w : ℂ → ℂ}
    {N : ℕ}

theorem cover (h : Wide a b c x w) (m : Model a b c)
    (l : |(i:ℝ)| ≤ B) (v : Height z K (x s) (w s)) (N : ℕ) :
    Cover z N (rate N B) (quota2 N K) (drift x i s) := by
  have p := h.root
  push_cast at p
  obtain ⟨q,e⟩ := v
  have d := Table.make m e
  obtain ⟨α,β⟩ := Rind.system m p l z N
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
end A366724.Seam
#print axioms A366724.Seam.cover
#print axioms A366724.Seam.norm_cover
#print axioms A366724.Seam.height_zero
end
