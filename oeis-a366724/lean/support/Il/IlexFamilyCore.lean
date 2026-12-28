import IlexFinal
import LyricRangeCore

/- IlexEncode -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {k m p n : ℕ} {f : ℤ[X]} {s : Lyric.Stencil} {P : Series.Poly}

open Series

theorem power_encode (a : ℤ) (n : ℕ) (B : ℤ) :
    Lyric.digit B (mon n a)=a*B^n := by
  induction n with
  | zero => simp [mon,Lyric.digit]
  | succ n ih =>
    rw [show mon (n+1) a=0::mon n a by simp [mon,List.replicate_succ],
      Lyric.digit,ih,pow_succ]
    ring

theorem encode (f : ℤ[X]) : ∃ P : Series.Poly, ∀ B : ℤ, Lyric.digit B P=eval B f := by
  induction f using Polynomial.induction_on' with
  | monomial n a => exact ⟨mon n a,fun B ↦ by rw [power_encode,eval_monomial]⟩
  | add f g a b =>
    obtain ⟨p,h⟩ := a
    obtain ⟨q,k⟩ := b
    exact ⟨p +ₚ q,fun B ↦ by rw [Lyric.digit_add,h,k,eval_add]⟩

theorem first_zero (u : Lyric.digit 0 P=0) : zeroTo 1 P=true := by
  cases P with
  | nil => rfl
  | cons a P =>
    simp only [Lyric.digit,zero_mul,add_zero] at u
    rw [u];rfl

theorem meets (h : Root n f) (g : ∀ B : ℤ, Lyric.digit B P=eval B f)
    (l : 2*k+2 ≤ n) : zeroTo 1 (P +ₚ [-1])=true ∧
    ∀ B : ℤ, B^(2*k+2) ∣ Lyric.digit B P^4-1-8*B := by
  obtain ⟨s,q,t⟩ := h
  constructor
  · apply first_zero
    rw [Lyric.digit_add,g,← coeff_zero_eq_eval_zero,s]
    simp [Lyric.digit]
  intro B
  apply dvd_trans (pow_dvd_pow B l)
  refine ⟨eval B q,?_⟩
  have y := congrArg (eval B) t
  rw [eval_sub,eval_pow,eval_add,eval_one,eval_mul,eval_X,eval_mul,eval_pow,eval_X,
    show eval B (8:ℤ[X])=8 by norm_num] at y
  rw [g]
  linear_combination y

theorem represent (p : ℕ) (w : block p → ℤ) (S : Finset (block p)) :
    ∃ s : Lyric.Stencil, Lyric.scope (2*p-1) s=true ∧ ∀ f : ℕ → ℕ → ℤ,
      Lyric.act f s=∑ i ∈ S, w i*f i.1.val i.2.val := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨[],rfl,fun _ ↦ by rw [sum_empty];rfl⟩
  | @insert i s t ih =>
    obtain ⟨a,b,g⟩ := ih
    refine ⟨(i.1.val,i.2.val,w i)::a,?_,?_⟩
    · have h := i.1.isLt
      have q := i.2.isLt
      simp [Lyric.scope,b];omega
    intro f
    rw [Lyric.act,g,sum_insert t,Int.cast_id]

theorem read_act (s : Lyric.Stencil) (B : ℤ) :
    Lyric.read B P s=Lyric.act (fun i j ↦ Lyric.digit (i*B) P*Lyric.digit (j*B) P) s := by
  induction s with
  | nil => rfl
  | cons h t ih =>
    obtain ⟨i,j,a⟩ := h
    rw [Lyric.read,Lyric.act,ih,Int.cast_id]

end
end A366724.Ilex
#print axioms A366724.Ilex.encode
#print axioms A366724.Ilex.meets
#print axioms A366724.Ilex.represent
#print axioms A366724.Ilex.read_act
end

/- IlexBracket -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {k m p n : ℕ} {f : ℤ[X]} {s : Lyric.Stencil} {P : Series.Poly}

def bracket (f : ℤ[X]) (w : block p → ℤ) :=
  ∑ j, C (w j)*fibre false f j.1.val j.2.val

theorem bracket_order {w : block p → ℤ} (h : ∀ i < n, ∑ s, w s*signal f i s=0) :
    X^n∣bracket f w := by
  apply X_pow_dvd_iff.mpr
  intro i k
  simp only [bracket,finsetSum_coeff,coeff_C_mul]
  exact h i k

theorem ray_eval (x B : ℤ) : eval B (ray f x)=eval (x*B) f := by
  rw [ray,eval_comp,eval_mul,eval_C,eval_X]

theorem bracket_eval {w : block p → ℤ} (h : ∀ B : ℤ, Lyric.digit B P=eval B f)
    (q : ∀ f : ℕ → ℕ → ℤ, Lyric.act f s=∑ i, w i*f i.1.val i.2.val) (B : ℤ) :
    Lyric.read B P s=eval B (bracket f w) := by
  rw [read_act,q,bracket,eval_finsetSum]
  apply Finset.sum_congr rfl
  intro i _
  rw [h,h,fibre,twist,if_neg (by decide : ¬ false=true),eval_mul,eval_C,eval_mul,ray_eval,ray_eval]

theorem evidence (t : Root n f) (w : block p → ℤ)
    (g : 0 < ∑ i, w i*cost i) (h : ∀ i < n, ∑ s, w s*signal f i s=0)
    (u : 2*k+2 ≤ n) :
    ∃ (P : Series.Poly) (s : Lyric.Stencil), Lyric.scope (2*p-1) s=true ∧
      1 ≤ Lyric.dist s ∧ Series.zeroTo 1 (P +ₚ [-1])=true ∧
      (∀ B : ℤ, B^(2*k+2) ∣ Lyric.digit B P^4-1-8*B) ∧
      (∀ B : ℤ, B^(2*k+2) ∣ Lyric.read B P s) := by
  obtain ⟨P,i⟩ := encode f
  obtain ⟨j,r⟩ := meets t i u
  obtain ⟨s,a,b⟩ := represent p w univ
  refine ⟨P,s,a,?_,j,r,?_⟩
  · rw [Lyric.dist,b]
    exact g
  intro B
  rw [bracket_eval i b]
  obtain ⟨F,y⟩ := bracket_order h
  rw [y,eval_mul,eval_pow,eval_X]
  exact dvd_mul_of_dvd_left (pow_dvd_pow _ u) _

end
end A366724.Ilex
#print axioms A366724.Ilex.bracket_order
#print axioms A366724.Ilex.ray_eval
#print axioms A366724.Ilex.bracket_eval
#print axioms A366724.Ilex.evidence
end

/- IlexFamily -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {k m p n : ℕ} {f : ℤ[X]} {s : Lyric.Stencil} {P : Series.Poly}

def power (p m : ℕ) := (p*m-2)/2

theorem package (u : 1 ≤ k) (a : Lyric.scope n s=true) (d : 1 ≤ Lyric.dist s)
    (z : Series.zeroTo 1 (P +ₚ [-1])=true)
    (e : ∀ B : ℤ, B^(2*k+2) ∣ Lyric.digit B P^4-1-8*B)
    (q : ∀ B : ℤ, B^(2*k+2) ∣ Lyric.read B P s) :
    ∃ H, Lyric.Fits k n H s := by
  let B : ℕ := Lyric.cost P s+(Series.weight P)^4+10
  let t : ℕ := Lyric.total s
  let H := 10^24+(Lyric.dist s).natAbs+t+Series.weight (P +ₚ [-1])+(1+4*t)*B
  have i : 1 ≤ H := by unfold H;omega
  refine ⟨H,B,P,a,d,?_,?_,z,?_,?_,u,?_,?_,?_,e _,q _⟩
  · have x : Lyric.dist s ≤ ((Lyric.dist s).natAbs:ℤ) := Int.le_natAbs
    unfold H;omega
  · unfold H t;omega
  · unfold H;omega
  · unfold H;omega
  · exact_mod_cast (show Lyric.cost P s < B by unfold B;omega)
  · exact_mod_cast (show Series.weight P^4+9 < B by unfold B;omega)
  rw [Int.toNat_natCast]
  apply le_trans _ (le_self_pow₀ i (by omega : 2*k≠0))
  unfold H t;omega

theorem moment_family [Fact p.Prime] (e : p=4*m+1) (u : 1 ≤ k) (l : 2*k+2 ≤ p*m) :
    ∃ (H : ℕ) (s : Lyric.Stencil), Lyric.Fits k (2*p-1) H s := by
  obtain ⟨f,w,t,g,h⟩ := integer_forms e
  obtain ⟨P,s,v,r,j,a,b⟩ := evidence t w g h l
  obtain ⟨H,z⟩ := package u v r j a b
  exact ⟨H,s,z⟩

theorem power_size [Fact p.Prime] (e : p=4*m+1) :
    1 ≤ power p m ∧ 2*power p m+2 ≤ p*m := by
  have l := prime_size e
  have : p ≤ p*m := Nat.le_mul_of_pos_right p l
  unfold power;omega

theorem quadratic [Fact p.Prime] (e : p=4*m+1) :
    ∃ (H : ℕ) (s : Lyric.Stencil), Lyric.Fits (power p m) (2*p-1) H s :=
  moment_family e (power_size e).1 (power_size e).2

end
end A366724.Ilex
#print axioms A366724.Ilex.package
#print axioms A366724.Ilex.moment_family
#print axioms A366724.Ilex.power_size
#print axioms A366724.Ilex.quadratic
end
