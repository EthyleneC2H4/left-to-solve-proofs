import Top2
namespace A366724.Rigid
open Quartic

/-- Compare the final uncovered gap with the whole length of the progression.
The integer shift by seven leaves an error of the right sign. -/
theorem root_gap {v K : ℕ} (vk : v < K) (close : K ≤ 2*v+1) (high : 70 ≤ K)
    (q : ((v:ℤ)+1)*distance K v ≤ P K+W v K-P v) : (K-7)^2 < 3*v^2 := by
  by_contra! bad
  have vb : (35:ℤ) ≤ v := by omega
  have c : 3*(v:ℤ)^2 ≤ ((K:ℤ)-7)^2 := by
    have t := Int.ofNat_le.mpr bad
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_pow,Nat.cast_sub (by omega)] at t
    push_cast at t
    exact t
  let a : ℤ := 2*v+1-(K:ℤ)
  have g : 0 ≤ a := by unfold a;omega
  have e : (K:ℤ)=2*v+1-a := by unfold a;ring
  unfold distance P W at q
  rw [e] at q c
  by_cases z : a=0
  · rw [z] at q
    let u : ℤ := v-35
    have u0 : 0 ≤ u := by unfold u;omega
    rw [show (v:ℤ)=35+u by unfold u;ring] at q
    have r : 0 < u^4+118*u^3+5027*u^2+89750*u+541800 := by positivity
    linarith only [q,r]
  have u := sq_nonneg a
  have t : a ≤ (v:ℤ) := by unfold a;omega
  have gq : 0 ≤ -a^2+8*a+(v:ℤ)^2+2*v-1 := by
    linarith only [pow_le_pow_left₀ g t 2,g,vb]
  have err := mul_nonneg gq (sub_nonneg.mpr c)
  have res : 0 < 6*a^3+(6*(v:ℤ)-46)*a^2+(42*(v:ℤ)-218)*a+86*(v:ℤ)*(a-1)+36 := by
    have h1 : 0 ≤ 6*(v:ℤ)-46 := by omega
    have h2 : 0 ≤ 42*(v:ℤ)-218 := by omega
    have h3 : 0 ≤ a-1 := by omega
    positivity
  linarith only [q,err,res]

theorem dichotomy {v x m : ℕ} {u : ℕ → ℕ}
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    (u (v+1)-7)^2 < 3*v^2 ∨ 16*v < u (v+1) := by
  rcases le_or_gt (u (v+1)) (16*v) with early|far
  · left
    have high := (Merged.after_70 hv hm p).2
    obtain ⟨a,b⟩ := ends hv hm p rfl
    have m₀ := mul_le_mul_of_nonneg_left a (by positivity : 0 ≤ (v:ℤ)+1)
    have vk := (Local.as_pos (p 0 (by omega))).2.1.trans_lt (Cross.mixed hv hm p)
    exact root_gap vk (no_tall hv hm p rfl high (ratio hv hm p early))
      high (by linarith only [b,m₀])
  exact Or.inr far
end A366724.Rigid
#check @A366724.Rigid.dichotomy
#print axioms A366724.Rigid.dichotomy
