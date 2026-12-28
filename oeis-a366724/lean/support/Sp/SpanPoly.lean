import SpanBias
namespace A366724.Span
open A366724.Differences Finset
open scoped fwdDiff

theorem reverse_poly (n i : ℕ) (x a b : ℝ) (f : ℝ → ℝ) :
    diff (fun j ↦ a*f (x-j)+b) (n+1) i =
      a*(-1)^(n+1)*((fwdDiff (1:ℝ))^[n+1] f) (x-i-(n+1:ℝ)) := by
  induction n generalizing i with
  | zero =>
    rw [diff_rec,Function.iterate_one]
    simp only [diff,fwdDiff,Nat.cast_add,Nat.cast_zero,Nat.cast_one,zero_add]
    rw [show x-(i:ℝ)-1+1=x-i by ring,show x-((i:ℝ)+1)=x-i-1 by ring]
    ring
  | succ n ih =>
    rw [diff_rec,ih (i+1),ih i,Function.iterate_succ_apply' _ (n+1)]
    simp only [fwdDiff,Nat.cast_add,Nat.cast_one]
    rw [show x-(i:ℝ)-(n+1+1)+1=x-i-(n+1) by ring,
        show x-((i:ℝ)+1)-(n+1)=x-i-(n+1+1) by ring,pow_succ (-1:ℝ) (n+1)]
    ring

noncomputable def local_poly (v : ℕ) (a δ b : ℝ) (i : ℕ) :=
  a*Powers.head Powers.quarter (v+1) (((v:ℝ)+1-i)*δ)+b

theorem vanish (v : ℕ) (a δ b : ℝ) : diff (local_poly v a δ b) (v+1) 0=0 := by
  let W (j : ℕ) := Powers.c Powers.quarter j*δ^j
  let F (r : ℝ) := ∑ j ∈ range (v+1), W j*r^j
  have e : local_poly v a δ b = (fun i : ℕ ↦ a*F ((v:ℝ)+1-i)+b) := by
    ext i
    unfold local_poly Powers.head F
    congr 2
    apply sum_congr rfl
    intro j _
    unfold W
    rw [mul_pow]
    ring
  have f : (fwdDiff (1:ℝ))^[v+1] F=0 := fwdDiff_iter_sum_mul_pow_eq_zero W
  rw [e,reverse_poly,f]
  simp

theorem close_diff {f g : ℕ → ℝ} {n i L : ℕ} {B : ℝ}
    (h : ∀ j ≤ L, |f j-g j| ≤ B) (k : i+n ≤ L) :
    |diff f n i-diff g n i| ≤ 2^n*B := by
  induction n generalizing i with
  | zero => simpa [diff] using h i (by omega)
  | succ n ih =>
    have l := ih (i:=i+1) (by omega)
    have r := ih (i:=i) (by omega)
    rw [diff_rec,diff_rec,pow_succ,
      show ∀ a b c d : ℝ, a-b-(c-d)=a-c-(b-d) by intros;ring]
    exact (abs_sub _ _).trans (by linarith only [l,r])

theorem require_error {f : ℕ → ℝ} {v : ℕ} {a δ b B : ℝ}
    (p : 1 ≤ Differences.drop f v 0)
    (h : ∀ i ≤ v+1, |f i-local_poly v a δ b i| ≤ B) : 1 ≤ 2^(v+1)*B := by
  have t := close_diff (i:=0) (n:=v+1) h (by omega)
  rw [vanish,sub_zero] at t
  exact (p.trans (neg_le_abs _)).trans t

end A366724.Span
#print axioms A366724.Span.vanish
#print axioms A366724.Span.require_error
