import HawkCore

/- CrestLaw -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}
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
end A366724.Crest
#print axioms A366724.Crest.equations
#print axioms A366724.Crest.choose
end

/- CrestTimes -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}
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
end A366724.Crest
#print axioms A366724.Crest.natural
#print axioms A366724.Crest.integral
#print axioms A366724.Crest.append
end

/- CrestApply -/
section
namespace A366724.Crest
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : Rind.Basis}
    {m i j l : ℤ} {n : ℕ}
    {G : Type} [AddCommGroup G] {V : G → ℝ} {P Q L : G}

theorem exclude (h : RealCurve a b c x w r) (f : Rind.Model a b c) (d : View a b c V)
    (p₀ : z 0=1) (g : Hawk.Code i j l n) (v : Tier m n)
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
end A366724.Crest
#print axioms A366724.Crest.exclude
end
