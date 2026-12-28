import DawnDegree
namespace A366724.Dawn
open Polynomial
noncomputable section

def integral (f : Fn) : Prop := ∀ b, ∃ z : ℤ, (b.e:ℚ)*f b=z

def possible (r : Row) : Prop := ∃ f : Fn, integral f ∧ ∀ n, Cut n f r

def height (r : Row) (n : ℕ) := ∀ i, (r i).natDegree ≤ n+i
def pure (r : Row) (n : ℕ) := ∀ j, j < n → (r 0).coeff j=0
def lead (n : ℕ) (r : Row) := (r 0).coeff n

structure Ready (n : ℕ) (r : Row) : Prop where
  represents : possible r
  size : height r n
  low : pure r n

def base : Row := constant (C 1)
def combine (a b : ℤ) (p q : Row) : Row := fun i ↦ C a*p i-C b*q i
def next (n : ℕ) (p q : Row) : Row := fun i ↦
   C (lead n q)*p (i+1)-C (lead (n+1) p)*X*q (i+1)

variable {p q : Row} {n : ℕ}

theorem initial : Ready 0 base := by
  refine ⟨⟨atU (C 1),?_,start _⟩,fun i ↦ (deferD (p:=C 1) (n:=0)
    (natDegree_C _).le i).trans (by omega),by intro j h;omega⟩
  intro b
  exact ⟨b.e,by simp [atU]⟩

theorem seeded : Ready 1 seed := by
  refine ⟨⟨Input.w,?_,expand_seed⟩,fun i ↦ (seed_deg i).trans (by omega),?_⟩
  · intro b
    refine ⟨1568*b.c,?_⟩
    have h := b.pose
    unfold Input.w
    push_cast
    field_simp
  intro j h
  rw [seed_left,coeff_C_mul,show j=0 by omega,coeff_X_zero,mul_zero]

theorem Ready.mono (p0 : Ready n p) : p 0=C (lead n p)*X^n := by
  rw [C_mul_X_pow_eq_monomial]
  ext j
  rw [coeff_monomial]
  split
  · next h => rw [← h];rfl
  next h =>
    rcases lt_or_gt_of_ne h with u|u
    · exact coeff_eq_zero_of_natDegree_lt ((p0.size 0).trans_lt (by omega))
    exact p0.low _ u

theorem possible.combine_two (hp : possible p) (hq : possible q) (a b : ℤ) :
    possible (combine a b p q) := by
  obtain ⟨f,l,x⟩ := hp
  obtain ⟨g,r,y⟩ := hq
  refine ⟨fun v ↦ atU (C a) v*f v-atU (C b) v*g v,?_,
    fun n ↦ ((x n).scale (C a)).subtract ((y n).scale (C b))⟩
  intro v
  obtain ⟨i,hi⟩ := l v
  obtain ⟨j,hj⟩ := r v
  refine ⟨a*i-b*j,?_⟩
  simp only [atU,eval₂_C,Int.coe_castRingHom,Int.cast_mul,Int.cast_sub]
  rw [← hi,← hj]
  ring

theorem Ready.step (hp : Ready (n+1) p) (hq : Ready n q) :
    possible (next n p q) := by
  obtain ⟨f,l,x⟩ := hp.represents
  obtain ⟨g,r,y⟩ := hq.represents
  let a := lead n q
  let b := lead (n+1) p
  let f0 := fun v ↦ atU (C a) v*f v-atU (C b*X) v*g v
  let S : Row := fun j ↦ C a*p j-C b*X*q j
  have z : S 0=0 := by
    unfold S a b
    rw [hp.mono,hq.mono]
    ring
  have e : ∀ k, Cut k f0 S := fun k ↦
    ((x k).scale (C a)).subtract ((y k).scale (C b*X))
  refine ⟨shift f0 S,?_,fun n ↦ (e (n+1)).2⟩
  intro v
  obtain ⟨i,hi⟩ := l v
  obtain ⟨j,hj⟩ := r v
  refine ⟨1568*(a*v.d*i-b*v.e*j),?_⟩
  have t := v.posd
  simp only [shift,z,f0,atU,eval₂_C,eval₂_X,eval₂_mul,eval₂_zero,Int.coe_castRingHom,
    Int.cast_mul,Int.cast_sub,Int.cast_ofNat,sub_zero,Input.u,Input.h]
  rw [← hi,← hj]
  field_simp

end
end A366724.Dawn
#print axioms A366724.Dawn.Ready.step
#print axioms A366724.Dawn.seeded
