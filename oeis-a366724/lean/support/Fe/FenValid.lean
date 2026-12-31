import FenLimit

/- FenPrimitive -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem Reduced.primitive {a b k l m x y : ℤ} (h : Reduced A B a b k l m)
    (g : Eider.good x y) :
    ∃ b' k' l' m' : ℤ, Reduced A B (V a b k l m x y) b' k' l' m' ∧
      U a b k l m x y = b'^2 - V a b k l m x y*(4*k'-1) := by
  obtain ⟨i,j,s⟩ := g
  by_cases e : y=0
  · subst y
    simp only [zero_mul,sub_zero] at s
    rcases Int.eq_one_or_neg_one_of_mul_eq_one s with h₁|h₁ <;>
      exact ⟨b,k,l,m,by simpa [V,h₁] using h,by simp [U,V,h₁]⟩
  have w : (x%y).natAbs < y.natAbs := by
    have t := Int.emod_nonneg x e
    have u := Int.emod_lt x e
    omega
  have f : Eider.good y (x%y) := by
    refine ⟨-j,-i+j*(x/y),?_⟩
    linear_combination s+j*(Int.emod_add_mul_ediv x y)
  have u := Reduced.primitive (h.slide (x/y)).turn f
  rw [stepV,stepU,Int.emod_add_mul_ediv] at u
  exact u
termination_by y.natAbs

def Possible (A B u a : ℤ) :=
  ∃ b k l m : ℤ, Reduced A B a b k l m ∧ u=b^2-a*(4*k-1)

theorem Possible.short (h : Possible A B u a) (e : a ≠ 0) :
    ∃ b k l m : ℤ, 0≤b ∧ b<2*|a| ∧ Reduced A B a b k l m ∧ u=b^2-a*(4*k-1) := by
  obtain ⟨b,k,l,m,g,q⟩ := h
  let t := -(b/(2*a))
  have p : 2*a ≠ 0 := by omega
  have i : slideB a b t=b%(2*a) := by
    unfold slideB t
    linear_combination -(Int.emod_add_mul_ediv b (2*a))
  refine ⟨_,_,_,_,?_,?_,g.slide t,?_⟩
  · rw [i];exact Int.emod_nonneg _ p
  · rw [i]
    simpa [← Int.abs_eq_natAbs,abs_mul] using Int.emod_lt b p
  unfold slideB slideK
  linear_combination q

end
end A366724.Fen
#print axioms A366724.Fen.Reduced.primitive
#print axioms A366724.Fen.Possible.short
end

/- FenCommon -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

def disc (A B : ℤ) := A^2-4*A^3+4*B-27*B^2-18*A*B
def dx (A k : ℤ) := 12*k^2-4*k+A
def atK (A B k : ℤ) := 8*k^3-4*k^2+2*k*A+B

theorem shift_disc (A B k : ℤ) :
    disc A B = dx A k^2*((6*k-1)^2-4*dx A k) +
      atK A B k*(18*(6*k-1)*dx A k-4*(6*k-1)^3-27*atK A B k) := by
  unfold disc dx atK
  ring

theorem Possible.common (h : Possible A B u a) (g : t ∣ u) (e : t ∣ a) : t ∣ disc A B := by
  obtain ⟨b,k,l,m,f,i⟩ := h
  have y : atK A B k= u*(4*m)+a*(4*l^2-8*k*m) := by
    unfold atK
    linear_combination 2*k*f.left-f.right-4*m*i
  have x : dx A k=4*b*l-4*a*m := by
    unfold dx
    linear_combination f.left
  have s : dx A k^2 = u*(16*l^2)+a*(16*l^2*(4*k-1)-32*b*l*m+16*a*m^2) := by
    rw [x]
    linear_combination -16*l^2*i
  rw [shift_disc A B k,s,y]
  exact dvd_add (dvd_mul_of_dvd_left (dvd_add (dvd_mul_of_dvd_left g _)
    (dvd_mul_of_dvd_left e _)) _) (dvd_mul_of_dvd_left (dvd_add (dvd_mul_of_dvd_left g _)
    (dvd_mul_of_dvd_left e _)) _)

theorem Possible.test (h : Possible X7 Y7 u a) :
    (Int.gcd u a:ℤ) ∣ (-246040124363931067609136548)*240^2 := by
  rw [show (-246040124363931067609136548:ℤ)*240^2=disc X7 Y7 by decide]
  exact h.common (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

end
end A366724.Fen
#print axioms A366724.Fen.shift_disc
#print axioms A366724.Fen.Possible.common
#print axioms A366724.Fen.Possible.test
end

/- FenSol -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

def Sol (a b k l m : ℤ) :=
  ∃ i j q : ℤ, V a b k l m i j=q^2 ∧
    IsCoprime (V a b k l m i j) (U a b k l m i j)

theorem Sol.turn (h : Sol a b k l m) : Sol m l k b a := by
  obtain ⟨i,j,q,e,f⟩ := h
  refine ⟨j,i,q,?_⟩
  rw [show V m l k b a j i=V a b k l m i j by unfold V;ring,
    show U m l k b a j i=U a b k l m i j by unfold U;ring]
  exact ⟨e,f⟩

theorem Sol.next (h : Sol a b k l m) (t : ℤ) :
    Sol (V a b k l m t 1) (slideL a b k l t) (slideK a b k t) (slideB a b t) a := by
  obtain ⟨i,j,q,e,f⟩ := h
  refine ⟨j,i-j*t,q,?_⟩
  rw [stepV,stepU,sub_add_cancel]
  exact ⟨e,f⟩

theorem Frame.sol (h : Frame (-1) A B u a w b (4*k-1) (4*l) (16*m))
    (p : IsCoprime a u) (e : a=q^2) : Sol a b k l m := by
  refine ⟨1,0,q,?_⟩
  simpa [V,U,h.base] using And.intro e p

theorem Reduced.soluble {a b k l m x y : ℤ} (h : Reduced A B a b k l m)
    (p : Sol a b k l m) (g : Eider.good x y) :
    ∃ b' k' l' m' : ℤ, Reduced A B (V a b k l m x y) b' k' l' m' ∧
      Sol (V a b k l m x y) b' k' l' m' ∧ U a b k l m x y = b'^2 - V a b k l m x y*(4*k'-1) := by
  obtain ⟨i,j,s⟩ := g
  by_cases e : y=0
  · subst y
    simp only [zero_mul,sub_zero] at s
    rcases Int.eq_one_or_neg_one_of_mul_eq_one s with h₁|h₁ <;>
      exact ⟨b,k,l,m,by simpa [V,h₁] using h,by simpa [V,h₁] using p,by simp [U,V,h₁]⟩
  have w : (x%y).natAbs < y.natAbs := by
    have t := Int.emod_nonneg x e
    have u := Int.emod_lt x e
    omega
  have f : Eider.good y (x%y) := by
    refine ⟨-j,-i+j*(x/y),?_⟩
    linear_combination s+j*(Int.emod_add_mul_ediv x y)
  have u := Reduced.soluble (h.slide (x/y)).turn (p.next _) f
  rw [stepV,stepU,Int.emod_add_mul_ediv] at u
  exact u
termination_by y.natAbs

end
end A366724.Fen
#print axioms A366724.Fen.Sol.turn
#print axioms A366724.Fen.Sol.next
#print axioms A366724.Fen.Frame.sol
#print axioms A366724.Fen.Reduced.soluble
end

/- FenLive -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

def Live (u a : ℤ) :=
  ∃ b k l m : ℤ, Reduced X7 Y7 a b k l m ∧ Sol a b k l m ∧ u=b^2-a*(4*k-1)

theorem Live.possible (h : Live u a) : Possible X7 Y7 u a := by
  obtain ⟨b,k,l,m,g,_,e⟩ := h
  exact ⟨b,k,l,m,g,e⟩

theorem Live.res (h : Live u a) :
    ∃ w b k : ℤ, w^2=cubic (-1) X7 Y7 u a ∧ u=b^2-a*(4*k-1) := by
  obtain ⟨b,k,l,m,g,_,e⟩ := h
  exact ⟨_,b,k,by rw [e];exact g.eval,e⟩

theorem Live.small (h : Live u a) (e : a ≠ 0) :
    ∃ b k l m : ℤ, 0≤b ∧ b<2*|a| ∧ Reduced X7 Y7 a b k l m ∧ Sol a b k l m ∧
      u=b^2-a*(4*k-1) := by
  obtain ⟨b,k,l,m,g,y,q⟩ := h
  let t := -(b/(2*a))
  have p : 2*a ≠ 0 := by omega
  have i : slideB a b t=b%(2*a) := by
    unfold slideB t
    linear_combination -(Int.emod_add_mul_ediv b (2*a))
  refine ⟨_,_,_,_,?_,?_,g.slide t,(y.next t).turn,?_⟩
  · rw [i];exact Int.emod_nonneg _ p
  · rw [i]
    simpa [← Int.abs_eq_natAbs,abs_mul] using Int.emod_lt b p
  unfold slideB slideK
  linear_combination q

theorem Live.range {r : ℝ} (e : Root r) (h : Band X7 r u a) :
    ∃ m : ℝ, 0 ≤ m ∧ 3*m ≤ 1 ∧
      (u:ℝ)=r*a+der X7 r*m ∧ 9*((a:ℝ)+139378*m)^2+3*22557300000*m ≤ 22557800000 := by
  obtain ⟨t,m,p,q,j⟩ := h.normalize e
  have w : 3*m ≤ 1 := by linarith only [p.2,sq_nonneg t]
  have i : 0 ≤ (139378-tr r/2)*m := by
    exact mul_nonneg (by linarith [e.range.2.2.2.1]) p.1
  have k : (139378-tr r/2)*m ≤ 1/2 := by
    have s : 139378-tr r/2 ≤ 3/2 := by linarith [e.range.2.2.1]
    linarith only [w,mul_le_mul_of_nonneg_right s p.1]
  refine ⟨m,p.1,w,?_,?_⟩
  · linear_combination j-r*q
  have a₁ : (a:ℝ)+139378*m-t ≤ 1/2 := by linarith only [q,k]
  have a₂ : 0 ≤ (a:ℝ)+139378*m-t := by linarith only [q,i]
  have a₃ : (a:ℝ)+139378*m+t ≤ 100129 := by linarith only [a₁,p.norm.2]
  linarith only [p.2,mul_le_mul_of_nonneg_left a₃ a₂,a₁]

end
end A366724.Fen
#print axioms A366724.Fen.Live.possible
#print axioms A366724.Fen.Live.res
#print axioms A366724.Fen.Live.small
#print axioms A366724.Fen.Live.range
end
