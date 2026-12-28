import Grove10

/- CrestGroup -/
section
/- CrestLaw -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
    {m i j l : ℤ} {n : ℕ}
    {G : Type} [AddCommGroup G] {V : G → ℝ} {P Q L : G}

structure View (a b c : ℝ) (V : G → ℝ) : Prop where
  null : V 0=0
  neg : ∀ P : G, V (-P)=V P
  prod : ∀ P Q : G,
    base a b c (V P) (V Q)*(V (P+Q)*V (P-Q))=(V P-V Q)^2
  sum : ∀ P Q : G,
    base a b c (V P) (V Q)*(V (P+Q)+V (P-Q))=2*mix a b c (V P) (V Q)

theorem equations (h : RealCurve a b c x w r) (d : View a b c V)
    (u : re x p=V P) (v : re x q=V Q) :
    re x (p+q) + re x (p-q) = V (P+Q)+V (P-Q) ∧
    re x (p+q) * re x (p-q) = V (P+Q)*V (P-Q) := by
  have z := h.cycle.run
  constructor <;> apply mul_left_cancel₀ (z.base_pos p q).ne'
  · have e := z.add p (-q)
    rw [(z.neg _).1,(z.neg _).2,← sub_eq_add_neg] at e
    rw [mul_add,z.add,e,u,v,d.sum]
    unfold shift
    ring
  rw [z.product,u,v,d.prod]

theorem choose (h : RealCurve a b c x w r) (d : View a b c V)
    (u : re x p=V P) (v : re x q=V Q) :
    re x (p+q) = V (P+Q) ∨ re x (p-q) = V (P+Q) := by
  obtain ⟨e,f⟩ := equations h d u v
  rw [← sub_eq_zero,← sub_eq_zero (a:=re x (p-q)),← mul_eq_zero]
  linear_combination f - V (P+Q) * e

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.equations
#print axioms A366724.GroveCrest.choose
end

/- CrestTimes -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
    {m i j l : ℤ} {n : ℕ}
    {G : Type} [AddCommGroup G] {V : G → ℝ} {P Q L : G}

theorem natural (h : RealCurve a b c x w r) (d : View a b c V)
    (u : re x p=V P) (k : ℕ) : re x (k*p) = V (k • P) := by
  induction k using Nat.twoStepInduction with
  | zero => simp [h.cycle.run.x0,d.null]
  | one => simpa using u
  | more k f g =>
    have e := (equations h d g u).1
    rw [show ((k+1:ℕ):ℝ)*p-p=k*p by push_cast;ring,
        show (k+1) • P-P=k • P by rw [succ_nsmul,add_sub_cancel_right],f] at e
    rw [show ((k+2:ℕ):ℝ)*p=((k+1:ℕ):ℝ)*p+p by push_cast;ring,succ_nsmul]
    exact add_right_cancel e

theorem integral (h : RealCurve a b c x w r) (d : View a b c V)
    (u : re x p=V P) (k : ℤ) : re x (k*p)=V (k • P) := by
  cases k with
  | ofNat t => simpa using natural h d u t
  | negSucc t =>
    rw [Int.negSucc_eq,Int.cast_neg,neg_mul,(h.cycle.run.neg _).1,neg_smul,d.neg]
    rw [← Nat.cast_add_one,natCast_zsmul,Int.cast_natCast]
    exact natural h d u (t+1)

theorem append (h : RealCurve a b c x w r) (d : View a b c V)
    (u : re x p=V P) (v : Target z x w (V Q)) (k : ℤ) :
    ∃ y, Pin z x w y ∧ re x (p+k*y)=V (P+k • Q) := by
  obtain ⟨q,v,r⟩ := v
  rcases choose h d u (integral h d r k) with e|e
  · exact ⟨q,v,e⟩
  exact ⟨-q,v.neg h,by rwa [mul_neg,← sub_eq_add_neg]⟩

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.natural
#print axioms A366724.GroveCrest.integral
#print axioms A366724.GroveCrest.append
end

/- CrestApply -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
    {m i j l : ℤ} {n : ℕ}
    {G : Type} [AddCommGroup G] {V : G → ℝ} {P Q L : G}

theorem exclude (h : RealCurve a b c x w r) (f : GroveRind.Model a b c) (d : View a b c V)
    (p₀ : z 0=1) (g : GroveHawk.Code i j l n) (v : Tier m n)
    (p₁ : Target z x w (V P)) (p₂ : Target z x w (V Q))
    (p₃ : Target z x w (V L)) (ut : Target z x w t)
    (nz : V (i • P+j • Q+l • L) ≠ t)
    (bound : |V (i • P+j • Q+l • L)-t| * m ≤ 2^255) : False := by
  obtain ⟨p,hp,vp⟩ := p₁
  obtain ⟨q,hq,vq⟩ := append h d (integral h d vp i) p₂ j
  obtain ⟨s,hs,vs⟩ := append h d vq p₃ l
  apply separate h f p₀ g v hp hq hs ut
  · rwa [combo,vs]
  rwa [combo,vs]

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.exclude
end
end

/- CrestPoints -/
section
/- CrestHeight -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}

theorem realize (h : RealCurve a b c x w r) (i : t ∈ Set.Icc 0 r)
    (e : re x t=v) (p : 0 < d) (d₀ : Cost z d H) (v₀ : Cost z (d*v) H)
    (w₀ : Cost z (d^2*re w t) (H^2)) (l : 1 ≤ H) (b' : H ≤ 2^65536) :
    Target z x w v := by
  refine ⟨t,⟨?_,Height.weaken (H:=H) ?_ b'⟩,e⟩
  · rw [abs_of_nonneg i.1]
    linarith only [i.2,h.cycle.hi]
  refine ⟨(d:ℂ),l,Complex.ofReal_ne_zero.mpr p.ne',?_,?_,?_⟩
  · exact ⟨d,mul_one _,d₀⟩
  · exact ⟨d*v,by rw [← h.flow.value,e,Complex.ofReal_mul],v₀⟩
  exact ⟨d^2*re w t,by rw [Complex.ofReal_mul,Complex.ofReal_pow,h.flow.speed],w₀⟩

theorem sign_cost {y a : ℝ} (e : y^2=a^2) (u : Cost z a H) : Cost z y H := by
  rcases eq_or_eq_neg_of_sq_eq_sq _ _ e with k|k
  · rwa [k]
  rw [k]
  exact u.minus

theorem rational (h : RealCurve a b c x w r) (z : GroveRind.Basis)
    (p d y : ℤ) (dp : 0 < d) (pp : 0 ≤ p)
    (dl : d ≤ 2^64) (pl : p ≤ 2^64) (yl : |y| ≤ 2^128)
    (e : (d:ℝ)^4*rhs (a:ℝ) b c (p/d) = (y:ℝ)^2) :
    Target z x w ((p:ℝ)/d) := by
  have u : (0:ℝ) < d := by exact_mod_cast dp
  have g : (0:ℝ) ≤ p := by exact_mod_cast pp
  have k : 0 ≤ rhs (a:ℝ) b c (p/d) := by
    apply nonneg_of_mul_nonneg_right _ (pow_pos u 4)
    rw [e]
    exact sq_nonneg _
  obtain ⟨t,i,v⟩ := h.cycle.range (div_nonneg g u.le) k
  apply realize (H:=2^64) h i v u _ _ _ (one_le_pow₀ (by norm_num))
    (pow_le_pow_right₀ (by norm_num) (by decide))
  · apply (integer z d).weak
    rw [abs_of_pos u]
    exact_mod_cast dl
  · rw [mul_div_cancel₀ _ u.ne']
    apply (integer z p).weak
    rw [abs_of_nonneg g]
    exact_mod_cast pl
  apply sign_cost (a:=(y:ℝ))
  · rw [mul_pow,← pow_mul,h.cycle.run.energy,v]
    exact e
  apply (integer z y).weak
  rw [← pow_mul]
  exact_mod_cast yl

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.realize
#print axioms A366724.GroveCrest.sign_cost
#print axioms A366724.GroveCrest.rational
end

/- CrestTable -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {θ η H : ℝ} {l m : ℤ}

def six (θ η : ℝ) : GroveRind.Basis := ![1,θ,θ^2,η,η*θ,η*θ^2]

theorem first (θ η : ℝ) : six θ η 0=1 := rfl

set_option maxHeartbeats 600000 in
theorem cubic (e : θ^3=l*θ+m) (p : 0 ≤ l) (q : 0 ≤ m) (b : l+m ≤ 2048)
    (η : ℝ) : Cost (six θ η) θ 2048 := by
  have u : |(l:ℝ)|+|(m:ℝ)| ≤ 2048 := by
    rw [abs_of_nonneg (by exact_mod_cast p : (0:ℝ) ≤ l),
        abs_of_nonneg (by exact_mod_cast q : (0:ℝ) ≤ m)]
    exact_mod_cast b
  refine ⟨by norm_num,?_⟩
  intro i
  fin_cases i
  · exact ⟨![0,1,0,0,0,0],by simp [six,value,Fin.sum_univ_succ],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · exact ⟨![0,0,1,0,0,0],by simp [six,value,Fin.sum_univ_succ,sq],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![m,l,0,0,0,0],?_,?_⟩
    · simp [six,value,Fin.sum_univ_succ]
      linear_combination e
    simpa [amount,Fin.sum_univ_succ,add_comm] using u
  · exact ⟨![0,0,0,0,1,0],by simp [six,value,Fin.sum_univ_succ,mul_comm],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![0,0,0,0,0,1],?_,by norm_num [amount,Fin.sum_univ_succ]⟩
    simp [six,value,Fin.sum_univ_succ]
    ring
  refine ⟨![0,0,0,m,l,0],?_,?_⟩
  · simp [six,value,Fin.sum_univ_succ]
    linear_combination η * e
  simpa [amount,Fin.sum_univ_succ,add_comm] using u

theorem paired (s : Cost (six θ η) (η^2) H) (h : 1 ≤ H) : Cost (six θ η) η H := by
  have step (i j : Fin 6) (e : six θ η i=η*six θ η j) :
      ∃ r, η*six θ η i=value (six θ η) r ∧ amount r ≤ H := by
    obtain ⟨r,g,v⟩ := s.act j
    exact ⟨r,by rw [e,← g,sq,mul_assoc],v⟩
  refine ⟨s.bound,?_⟩
  intro i
  fin_cases i
  · exact ⟨![0,0,0,1,0,0],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact ⟨![0,0,0,0,1,0],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact ⟨![0,0,0,0,0,1],by simp [six,value,Fin.sum_univ_succ],
      by simpa [amount,Fin.sum_univ_succ] using h⟩
  · exact step 3 0 (by simp [six])
  · exact step 4 1 rfl
  exact step 5 2 rfl

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.first
#print axioms A366724.GroveCrest.cubic
#print axioms A366724.GroveCrest.paired
end
end

/- CrestResult -/
section
/- CrestAlgebra -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
variable {f : Copse.Data} {θ η R S : ℝ}

theorem numbers (b : f.chosen) (z : GroveRind.Basis) :
    (0:ℝ) < f.q ∧ Cost z f.q 128 ∧ Cost z f.a (2^40) ∧
    Cost z f.b (2^40) ∧ Cost z f.c (2^40) := by
  refine ⟨?_,(integer z f.q).weak ?_,(integer z f.a).weak ?_,
    (integer z f.b).weak ?_,(integer z f.c).weak ?_⟩ <;>
    rcases b with rfl|rfl <;> norm_num [Copse.rowan,Copse.briar]

def pol (f : Copse.Data) (R S : ℝ) :=
  (f.q:ℝ)^2*(R*S^3+f.a*R^2*S^2+f.b*R^3*S+f.c*R^4)

theorem derived (p : f.chosen) (s : 0 < S)
    (e : η^2=rhs (f.A:ℝ) f.B f.C ((f.q:ℝ)^2*R/S)) :
    (S^2*η)^2=pol f R S := by
  have g := (numbers p (six 0 0)).1
  rw [mul_pow,e]
  unfold rhs curve pol Copse.Data.A Copse.Data.B Copse.Data.C
  push_cast
  field_simp

set_option exponentiation.threshold 512 in
theorem expense (p : f.chosen) (c : Cost z R (2^100)) (d : Cost z S (2^100)) :
    Cost z ((f.q:ℝ)^2*R) (2^256) ∧ Cost z (pol f R S) ((2^256)^2) := by
  obtain ⟨_,q,a,b,y⟩ := numbers p z
  have k := (((c.times (d.pow 3)).plus ((a.times (c.pow 2)).times (d.pow 2))).plus
    ((b.times (c.pow 3)).times d)).plus (y.times (c.pow 4))
  exact ⟨((q.pow 2).times c).weak (by norm_num),
    ((q.pow 2).times k).weak (by norm_num)⟩

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.numbers
#print axioms A366724.GroveCrest.derived
#print axioms A366724.GroveCrest.expense
end

/- CrestGet -/
section
namespace A366724.GroveCrest
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem Lilt GroveHawk
variable {a b c : ℚ} {r t u v d H : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
variable {f : Copse.Data} {θ η R S : ℝ}

theorem get (h : RealCurve f.A f.B f.C x w r) (p : f.chosen)
    (s : 0 < S) (rp : 0 ≤ R) (e : 0 ≤ rhs (f.A:ℝ) f.B f.C ((f.q:ℝ)^2*R/S))
    (t : ∀ η, Cost (six θ η) R (2^100) ∧ Cost (six θ η) S (2^100)) :
    ∃ z : GroveRind.Basis, z 0=1 ∧ Target z x w ((f.q:ℝ)^2*R/S) := by
  obtain ⟨a,i,v⟩ := h.cycle.range (by positivity) e
  have l := h.cycle.run.energy a
  rw [v] at l
  obtain ⟨b,c⟩ := t (S^2*re w a)
  obtain ⟨m,n⟩ := expense p b c
  refine ⟨_,first θ (S^2*re w a),?_⟩
  apply realize (H:=2^256) h i v s (c.weak (pow_le_pow_right₀ (by norm_num) (by decide)))
    _ _ (one_le_pow₀ (by norm_num)) (pow_le_pow_right₀ (by norm_num) (by decide))
  · rwa [mul_div_cancel₀ _ s.ne']
  apply paired _ (one_le_pow₀ (one_le_pow₀ (by norm_num)))
  rw [derived p s l]
  exact n

end
end A366724.GroveCrest
#print axioms A366724.GroveCrest.get
end
end
