import FenCore

/- EiderSmall -/
section
namespace A366724.Eider
open Finset 
noncomputable section

variable {a b c d e f g t p q r s u v : ℝ} {x y i j : ℤ}

def L (a b c d : ℝ) (x y : ℤ) :=
  (a*x+b*y)^2+(c*x+d*y)^2

def good (x y : ℤ) := ∃ i j : ℤ, x*j-y*i=1

theorem bounds (h : a*d-b*c ≠ 0) (z : L a b c d x y ≤ L a b c d 1 0) :
    (x:ℝ)^2+(y:ℝ)^2 ≤ (a^2+b^2+c^2+d^2)*(a^2+c^2)/(a*d-b*c)^2 := by
  rw [le_div_iff₀ (sq_pos_of_ne_zero h)]
  simp only [L,Int.cast_one,Int.cast_zero,mul_zero,mul_one,add_zero] at z
  apply le_trans _ (mul_le_mul_of_nonneg_left z (by positivity : 0 ≤ a^2+b^2+c^2+d^2))
  have e := sq_nonneg (b*(a*x+b*y)+d*(c*x+d*y))
  have f := sq_nonneg (a*(a*x+b*y)+c*(c*x+d*y))
  linarith only [e,f]

theorem smallest (h : a*d-b*c ≠ 0) :
    ∃ x y : ℤ, good x y ∧ ∀ i j, good i j → L a b c d x y ≤ L a b c d i j := by
  classical
  obtain ⟨n,z⟩ := exists_int_ge ((a^2+b^2+c^2+d^2)*(a^2+c^2)/(a*d-b*c)^2+1)
  let I := Icc (-n) n
  let S := (I ×ˢ I).filter (fun p ↦ good p.1 p.2)
  have g : ∀ i j : ℤ, good i j → L a b c d i j ≤ L a b c d 1 0 → (i,j) ∈ S := by
    intro i j e u
    have w := bounds h u
    have v : (i:ℝ)^2+(j:ℝ)^2+1 ≤ n := by linarith
    have u₀ : -(n:ℝ) ≤ i ∧ (i:ℝ) ≤ n := by
      constructor <;> linarith [sq_nonneg ((i:ℝ)+1),sq_nonneg ((i:ℝ)-1),sq_nonneg (j:ℝ)]
    have u₁ : -(n:ℝ) ≤ j ∧ (j:ℝ) ≤ n := by
      constructor <;> linarith [sq_nonneg ((j:ℝ)+1),sq_nonneg ((j:ℝ)-1),sq_nonneg (i:ℝ)]
    exact mem_filter.mpr ⟨mem_product.mpr ⟨mem_Icc.mpr (by dsimp;exact_mod_cast u₀),
      mem_Icc.mpr (by dsimp;exact_mod_cast u₁)⟩,e⟩
  have i := g 1 0 ⟨0,1,by decide⟩ le_rfl
  obtain ⟨⟨x,y⟩,k,m⟩ := exists_min_image S (fun p ↦ L a b c d p.1 p.2) ⟨_,i⟩
  refine ⟨x,y,(mem_filter.mp k).2,?_⟩
  intro r s e
  rcases le_total (L a b c d r s) (L a b c d 1 0) with u|u
  · exact m _ (g r s e u)
  exact (m _ i).trans u

end
end A366724.Eider
#print axioms A366724.Eider.bounds
#print axioms A366724.Eider.smallest
end

/- EiderHermite -/
section
namespace A366724.Eider
open Finset 
noncomputable section

variable {a b c d e f g t p q r s u v : ℝ} {x y i j : ℤ}

theorem near (p : 0 < s) (t : ℝ) : ∃ n : ℤ, 4*(t-n*s)^2 ≤ s^2 := by
  let n := ⌊t/s+1/2⌋
  have a : (n:ℝ)-1/2 ≤ t/s := by linarith [Int.floor_le (t/s+1/2)]
  have b : t/s < (n:ℝ)+1/2 := by linarith [Int.lt_floor_add_one (t/s+1/2)]
  rw [le_div_iff₀ p] at a
  rw [div_lt_iff₀ p] at b
  have m : 0 ≤ s+2*(t-n*s) := by linarith
  have l : 0 ≤ s-2*(t-n*s) := by linarith
  exact ⟨n,by linarith only [mul_nonneg m l]⟩

theorem short (z : ∀ n : ℤ, p^2+q^2 ≤ (r-n*p)^2+(s-n*q)^2) :
    3*(p^2+q^2)^2 ≤ 4*(p*s-q*r)^2 := by
  rcases (show 0 ≤ p^2+q^2 by positivity).eq_or_lt with c|c
  · rw [← c];simp;positivity
  obtain ⟨n,h⟩ := near c (p*r+q*s)
  linarith only [h,mul_le_mul_of_nonneg_left (z n) c.le]

theorem hermite (h : a*d-b*c ≠ 0) :
    ∃ x y : ℤ, good x y ∧ 3*((a*x+b*y)^2+(c*x+d*y)^2)^2 ≤ 4*(a*d-b*c)^2 := by
  obtain ⟨x,y,g,s⟩ := smallest h
  refine ⟨x,y,g,?_⟩
  obtain ⟨i,j,e⟩ := g
  have f : (x:ℝ)*j-y*i = 1 := by exact_mod_cast e
  have w : (a*x+b*y)*(c*i+d*j)-(c*x+d*y)*(a*i+b*j)=a*d-b*c := by
    linear_combination (a*d-b*c)*f
  rw [← w]
  apply short
  intro n
  have k := s (i-n*x) (j-n*y) ⟨-x,-y,by linear_combination e⟩
  unfold L at k
  push_cast at k
  linear_combination k

end
end A366724.Eider
#print axioms A366724.Eider.near
#print axioms A366724.Eider.short
#print axioms A366724.Eider.hermite
end

/- EiderQuartic -/
section
namespace A366724.Eider
open Finset 
noncomputable section

variable {a b c d e f g t p q r s u v : ℝ} {x y i j : ℤ}

theorem four (t : ℝ) : ∃ r : ℝ, r^4=|t| ∧ 0 ≤ r := by
  refine ⟨√(√|t|),?_,Real.sqrt_nonneg _⟩
  rw [show (4:ℕ)=2*2 by rfl,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),
    Real.sq_sqrt (abs_nonneg _)]

theorem wave (h : 3*(p^2+q^2)^2 ≤ 4*s) :
    9*(p^4-q^4)^2 ≤ 16*s*(s-3*p^2*q^2) := by
  have v : 3*(p^2-q^2)^2 ≤ 4*(s-3*p^2*q^2) := by linarith
  have u := mul_le_mul h v (by positivity) (by linarith [sq_nonneg (p^2+q^2)])
  linarith only [u]

theorem paired {A B : ℝ} (z : A*B<0) (h : a*d-b*c ≠ 0) :
    ∃ x y : ℤ, good x y ∧
      9*(A*(a*x+b*y)^4+B*(c*x+d*y)^4)^2 ≤
        16*(-A*B)*(a*d-b*c)^2*((a*d-b*c)^2-3*(a*x+b*y)^2*(c*x+d*y)^2) := by
  obtain ⟨p,i,_⟩ := four A
  obtain ⟨q,j,_⟩ := four B
  have k : p^4*q^4= -A*B := by rw [i,j,← abs_mul,abs_of_neg z,neg_mul]
  have t : p*q≠0 := by
    intro r
    rw [← mul_pow,r,zero_pow (by decide),neg_mul] at k
    linarith
  have f : p*a*(q*d)-p*b*(q*c) ≠ 0 := by
    rw [show p*a*(q*d)-p*b*(q*c)=p*q*(a*d-b*c) by ring]
    exact mul_ne_zero t h
  obtain ⟨x,y,u,g⟩ := hermite f
  rw [show p*a*x+p*b*y=p*(a*x+b*y) by ring,
    show q*c*x+q*d*y=q*(c*x+d*y) by ring,
    show p*a*(q*d)-p*b*(q*c)=p*q*(a*d-b*c) by ring] at g
  have l := wave g
  rw [show 16*(p*q*(a*d-b*c))^2*((p*q*(a*d-b*c))^2-
      3*(p*(a*x+b*y))^2*(q*(c*x+d*y))^2) =
      16*(p^4*q^4)*(a*d-b*c)^2*((a*d-b*c)^2-3*(a*x+b*y)^2*(c*x+d*y)^2) by ring,
    k,mul_pow,mul_pow,i,j] at l
  refine ⟨x,y,u,?_⟩
  rcases mul_neg_iff.mp z with ⟨d,e⟩|⟨d,e⟩
  · rw [abs_of_pos d,abs_of_neg e] at l
    linear_combination l
  rw [abs_of_neg d,abs_of_pos e] at l
  linear_combination l

end
end A366724.Eider
#print axioms A366724.Eider.four
#print axioms A366724.Eider.wave
#print axioms A366724.Eider.paired
end
