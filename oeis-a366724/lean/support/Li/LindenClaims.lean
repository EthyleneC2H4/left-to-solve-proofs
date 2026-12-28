import LindenPath

/- LindenPrimitive -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}
variable {a b d c z : ℕ}

theorem cubic_cost {N : ℕ} (n : 0<N) (bp : 0<b)
    (h : N < 4*((b*a).sqrt+b^2)) : 4*N^3 < 27*(a+N*b)^2 := by
  rcases le_or_gt N (4*b^2) with p|p
  · have q : N*b ≤ a+N*b := by omega
    linarith only [Nat.mul_le_mul_right (N^2) p, Nat.pow_le_pow_left q 2,
      show 0 < N^2*b^2 by positivity]
  have k : (N:ℤ)-4*b^2<4*(b*a).sqrt := by
    have k := Int.ofNat_lt.mpr h
    push_cast at k
    linarith only [k]
  have k₀ : (0:ℤ)<N-4*b^2 := by exact sub_pos.mpr (by exact_mod_cast p)
  have k₁ := pow_lt_pow_left₀ k k₀.le (by decide : 2≠0)
  have k₂ : (((b*a).sqrt:ℤ))^2 ≤ b*a := by
    rw [pow_two];exact_mod_cast Nat.sqrt_le (b*a)
  have k₃ : ((N:ℤ)+4*b^2)^2 < 16*b*(a+N*b:ℤ) := by
    linarith only [k₁,k₂]
  have k₄ := pow_lt_pow_left₀ k₃ (sq_nonneg _) (by decide : 2≠0)
  have j : (0:ℤ) ≤ ((N:ℤ)-12*b^2)^2*(27*(N:ℤ)^2+56*N*b^2+48*b^4) := by positivity
  apply Int.ofNat_lt.mp
  push_cast
  apply lt_of_mul_lt_mul_right _ (show (0:ℤ) ≤ (b:ℤ)^2 by positivity)
  linarith only [j,k₄]

theorem primitive_size (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (bp : 0<b) (eq : b*(x+1)=a*m) :
    4*(v+1)^3 < 27*(a+(v+1)*b)^2 :=
  cubic_cost (by omega) bp (any_fraction t h hm p bp eq).1

theorem scale (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (b₀ : 0<d) (q : d ∣ x+1) (z : d ∣ m) :
    256*(v+1)^3*d^2 < 3*(u (v+1)+2)^8 := by
  obtain ⟨a,f⟩ := q
  obtain ⟨b,g⟩ := z
  have q : 0<b := Nat.pos_of_ne_zero (by intro e;rw [e,mul_zero] at g;omega)
  have r := primitive_size t h hm p q (a:=a) (by rw [f,g];ring)
  have y : 24*d*(a+(v+1)*b)<(u (v+1)+2)^4 := by
    have e := upper (p (v+1) le_rfl)
    unfold stamp at e
    rw [add_right_comm x,g,f] at e
    exact lt_of_eq_of_lt (by ring) e
  linarith only [Nat.mul_lt_mul_of_pos_right r (by positivity : 0<d^2),
    Nat.pow_lt_pow_left y (by decide : 2≠0)]

theorem common (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    256*(v+1)^3*(Nat.gcd (x+1) m)^2 < 3*(u (v+1)+2)^8 :=
  scale t h hm p (Nat.gcd_pos_of_pos_left _ (by omega))
    (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)

end
end A366724.Linden
#print axioms A366724.Linden.cubic_cost
#print axioms A366724.Linden.primitive_size
#print axioms A366724.Linden.scale
#print axioms A366724.Linden.common
end

/- LindenSummary -/
section
namespace A366724.Linden
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l i j m r s K : ℕ} {u : ℕ → ℕ}
variable {a b d c z : ℕ}

def Conditions (v x m : ℕ) (u : ℕ → ℕ) :=
  let K := u (v+1)
  let N := v+1
  256*N^3*(Nat.gcd (x+1) m)^2 < 3*(K+2)^8 ∧
  (∀ a b : ℕ, 0<b → b*(x+1)=a*m →
    4*N^3 < 27*(a+N*b)^2 ∧ N < 4*((b*a).sqrt+b^2) ∧ N^N < (2621440*b^2)^N*K ∧
    ∀ d c : ℕ, 0<d → a ≡ d*c^2 [MOD b] →
      N < 4*((d*a).sqrt+d*b) ∧ N^N < (2621440*d*b)^N*K) ∧
  (∀ i j : ℕ, i < j → j ≤ N →
    ¬aligned (x+i*m) (x+j*m) (u i) (u j) ∧
    (∀ r s : ℕ, 0<s → s<r → r ≤ N → r^2*date x m i ≠ s^2*date x m j) ∧
    (0 < i → ∀ r, r^2*date x m i ≠ date x m j) ∧
    ∀ r s : ℕ, 0<s → s<r → r.Coprime s → r^2*date x m i=s^2*date x m j →
      u i < 2*r*err v ∧ N<r ∧
      j*s^2*N^6 < r^6 ∧ i*(4*N)^4 < r^4 ∧
      j*s^2*K^4 < N*r^6*price v^4 ∧ i*K^4 < N*r^4*price v^4 ∧
      j*s^2*(Nat.gcd (date x m i) (date x m j))^3 < N*price v^4*K^8 ∧
      (0 < i → 4*N<r ∧ 16*i*N<s^2 ∧ K < 4*N*err v*r ∧
        Nat.gcd (date x m i) (date x m j) < (4*N*err v)^2*K^2))

theorem summary (t : Rhea.Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    Conditions v x m u := by
  refine ⟨common t h hm p,?_,?_⟩
  · intro a b bp e
    obtain ⟨l,g⟩ := any_fraction t h hm p bp e
    exact ⟨primitive_size t h hm p bp e,l,g,fun d c dp e₀ ↦
      ⟨limitation t h hm p bp dp e e₀,force t h hm p bp dp e e₀⟩⟩
  intro i j f y
  obtain ⟨k,_,z⟩ := Vine.stages h hm p
  have g := (show (start v:ℤ) ≤ (u (v+1):ℤ) by exact_mod_cast base h hm p).trans
    (Elmwood.capacity h p rfl k.le z (by omega) y)
  have e : x+i*m<x+j*m := Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_right f hm) _
  refine ⟨apart t h (p i (f.le.trans y)) (p j y) e g,
    fun _ _ ↦ small_ratio t h hm p f y,
    fun z _ ↦ no_integer_square t h hm p z f y,?_⟩
  intro r s sp l c w
  obtain ⟨a,b⟩ := size t h hm p f y sp l c w
  obtain ⟨j,k⟩ := charge t h hm p f y sp l c w
  obtain ⟨d,r'⟩ := numerator t h hm p f y sp l c w
  exact ⟨Rhea.forced t h hm p f y sp l c w,d,a,b,j,k,common_cube t h hm p f y sp l c w,
    fun ip ↦ ⟨r' ip,denom t h hm p f y sp l c w ip,Rhea.uncommon t h hm p ip f y sp l c w⟩⟩

end
end A366724.Linden
#print axioms A366724.Linden.summary
end
