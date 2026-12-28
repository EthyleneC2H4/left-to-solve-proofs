import AtlasShape
namespace A366724.Atlas
open Finset

theorem split_factor (f : ℕ → ℕ) {n : ℕ} {s : Finset ℕ} (cap : s.card ≤ n+1)
    (pr : ∀ p ∈ s, Nat.Prime p) :
    ∃ p k : ℕ, ∃ t : Finset ℕ, p.Prime ∧ t.card ≤ n ∧ (∀ p ∈ t, Nat.Prime p) ∧
      (∏ q ∈ s,q^f q)=p^k*(∏ q ∈ t,q^f q) := by
  rcases s.eq_empty_or_nonempty with rfl|⟨p,hp⟩
  · exact ⟨2,0,∅,Nat.prime_two,by simp,by simp,by simp⟩
  refine ⟨p,f p,s.erase p,pr p hp,?_,fun q h ↦ pr q (mem_of_mem_erase h),?_⟩
  · rw [card_erase_of_mem hp]
    omega
  exact (mul_prod_erase s (fun q ↦ q^f q) hp).symm

theorem at_most_four (W : ℕ) (wp : W ≠ 0) (c : W.primeFactors.card ≤ 4) :
    ∃ p q r t i j k l : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ t.Prime ∧ W=p^i*q^j*r^k*t^l := by
  let f := fun x ↦ W.factorization x
  have n : (∏ x ∈ W.primeFactors,x^f x)=W := by
    rw [← Nat.support_factorization]
    exact Nat.prod_factorization_pow_eq_self wp
  obtain ⟨p,i,a,P,A,e,k₁⟩ := split_factor f (n:=3) c (fun _ h ↦ (Nat.mem_primeFactors.mp h).1)
  obtain ⟨q,j,b,Q,B,g,k₂⟩ := split_factor f (n:=2) A e
  obtain ⟨r,k,c,R,C,m,k₃⟩ := split_factor f (n:=1) B g
  obtain ⟨t,l,d,T,D,_,k₄⟩ := split_factor f (n:=0) C m
  have ep := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero D)
  refine ⟨p,q,r,t,i,j,k,l,P,Q,R,T,?_⟩
  rw [k₁,k₂,k₃,k₄,ep,prod_empty] at n
  exact n.symm.trans (by ring)

end A366724.Atlas
#print axioms A366724.Atlas.at_most_four
