import MarlowFinal
import VineMother
import SpireRat

namespace A366724.Marlow
open Finset 
noncomputable section

open Bend
variable {p q a n m x v K : ℕ} {u : ℕ → ℕ}

def guard (v x m K : ℕ) := ∀ a q p n : ℕ,
    0 < a → 0 < q → p.Prime → 13 ≤ p → p.Coprime q → Avoid p →
    1 ≤ n → 2*n < p → a*q*p^4 ≤ v+1 →
    K^(4*n+1) ≤ (Spire.test a q x m).natAbs^(n+1)

theorem good (p : ℕ) (u : ℕ → ℕ) : Good p (fun i ↦ core (u i)) := by
  intro i
  refine ⟨2*(u i:ZMod p)+1,?_⟩
  unfold core
  push_cast
  ring

theorem natural (h : 3 ≤ v) (f : Cross.path v x m u) (e : K=u (v+1)) (i : ℕ) (l : i ≤ v+1) :
    0 ≤ core (u i) ∧ core (u i)^2 ≤ 24*((x:ℤ)+i*m+1) ∧
        24*((x:ℤ)+i*m+1) ≤ core (u i)^2+24*((v+1:ℕ):ℤ)^2*K := by
  obtain ⟨c,b⟩ := Spire.samples f h e l
  have d : (err v:ℤ) ≤ 24*((v:ℤ)+1)^2 := by
    unfold err;push_cast;nlinarith only [show 3 ≤ (v:ℤ) by omega]
  unfold stamp at c b
  push_cast at c b ⊢
  exact ⟨(Spire.pos (h.trans (Local.as_pos (f i l)).2.1)).le,c,
    b.trans (by gcongr)⟩

theorem unconditional (hv : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u) :
    guard v x m (u (v+1)) := by
  intro a q p n ap qp hp pp co d hn c b
  obtain ⟨l,_,_⟩ := range pp qp ap b
  have h : 3 ≤ v := by
    have t := Nat.pow_le_pow_left pp 4
    omega
  have t := (Bend.box h (f (v+1) le_rfl)).1
  have z := (Vine.stages hv hm f).2.2
  have s : 2^v ≤ u (v+1) := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp
    rw [← pow_mul,Nat.mul_comm,pow_mul]
    exact (Nat.pow_le_pow_left (by decide) v).trans z
  have k : 2^(v+1-1) ≤ u (v+1) := by simpa using s
  exact tuples hp pp qp co hn c d ap hm b k t (good p u) (natural h f rfl)

theorem eight (hv : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u)
    (a₀ : 0<a) (q₀ : 0<q) (w : ¬17 ∣ q) (b : a*q*83521 ≤ v+1) :
    (u (v+1))^33 ≤ (Spire.test a q x m).natAbs^9 := by
  have d : Avoid 17 := by unfold Avoid;decide +kernel
  have p : Nat.Prime 17 := by decide
  exact unconditional hv hm f a q 17 8 a₀ q₀ p (by decide)
    (p.coprime_iff_not_dvd.mpr w) d (by decide) (by decide) b

theorem fifty (hv : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u)
    (a₀ : 0<a) (q₀ : 0<q) (w : ¬101 ∣ q) (b : a*q*104060401 ≤ v+1) :
    (u (v+1))^201 ≤ (Spire.test a q x m).natAbs^51 := by
  have d : Avoid 101 := by unfold Avoid;decide +kernel
  have p : Nat.Prime 101 := by decide
  exact unconditional hv hm f a q 101 50 a₀ q₀ p (by decide)
    (p.coprime_iff_not_dvd.mpr w) d (by decide) (by decide) b

end
end A366724.Marlow
#print axioms A366724.Marlow.good
#print axioms A366724.Marlow.natural
#print axioms A366724.Marlow.unconditional
#print axioms A366724.Marlow.eight
#print axioms A366724.Marlow.fifty
