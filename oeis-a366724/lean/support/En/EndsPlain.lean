import EndsScreen
import EndsOnes

namespace A366724.LastFour
open Local Dates Quartic
variable {a b k t m : ℕ}

def Around (a b k : ℕ) : Prop :=
  P a+P k=2*P b ∨ (a=1 ∧ P a+P k+24=2*P b)

theorem around (hm : 1 ≤ m) (p : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) :
    ∃ a b k : ℕ, 1 ≤ a ∧ a < b ∧ b < k ∧ 50000 < k ∧
      24*((t-m:ℕ):ℤ)=P b ∧ 24*(t:ℤ)=P k ∧ Around a b k := by
  have x := p 2 (by decide)
  have y := p 1 (by decide)
  have z := p 0 (by decide)
  rw [one_mul] at y
  rw [zero_mul,Nat.sub_zero] at z
  rcases packed_one z.2 with l|⟨k,hk,ek⟩
  · omega
  rcases packed_one y.2 with l|⟨b,hb,eb⟩
  · exact (no_two hk (by omega)).elim
  have bk : b < k := by
    by_contra! t1
    have := p_strict.monotone t1
    omega
  rcases packed_one x.2 with h|⟨a,ha,ea⟩
  · have f : 2 ≤ b := by
      by_contra! no
      rw [show b=1 by omega,show P 1=0 by decide] at eb
      omega
    have high : 50000 < k := by
      by_contra! low
      have bound : 2*(b:ℤ)+1 ≤ 100001 := by omega
      exact exceptional_1000 f bk
        (bound.trans (by decide +kernel : (100001:ℤ) ≤ 10^1000)) (by omega)
    exact ⟨1,b,k,le_rfl,f,bk,high,eb,ek,.inr ⟨rfl,by rw [show P 1=0 by decide];omega⟩⟩
  have ab : a < b := by
    by_contra! no
    have := p_strict.monotone no
    omega
  have eq : P a+P k=2*P b := by omega
  have t1 := plain ha ab bk eq
  exact ⟨a,b,k,ha,ab,bk,by omega,eb,ek,.inl eq⟩

theorem one_lens (ha : 1 ≤ a) (ab : a < b) (bk : b < k) (high : 50000 < k)
    (e : Around a b k) :
    Lens (k-b) (b-a-(k-b)) b ∧
    (R (k-b:ℕ) (b-a-(k-b):ℕ) (center b)=0 ∨
      b=k-b+(b-a-(k-b))+1 ∧ R (k-b:ℕ) (b-a-(k-b):ℕ) (center b)= -192) := by
  have h : P a+P k ≤ 2*P b := by rcases e with f|⟨_,f⟩ <;> omega
  have dec : k-b < b-a := by
    by_contra! no
    have f := inc_translate ha ab (show 0 < b-a by omega)
    unfold inc at f
    rw [Nat.add_sub_of_le ab.le] at f
    have := p_strict.monotone (show b+(b-a) ≤ k by omega)
    omega
  have y : (400:ℤ) ≤ center b^2 := by
    have p : (20:ℤ) ≤ center b := by unfold center;omega
    exact (by decide : (400:ℤ) ≤ 20^2).trans (pow_le_pow_left₀ (by decide) p 2)
  have l : R (k-b:ℕ) (b-a-(k-b):ℕ) (center b)=8*(P a+P k-2*P b) := by
    unfold center
    rw [expand (by omega : k-b+(b-a-(k-b)) ≤ b),
      show b-(k-b+(b-a-(k-b)))=a by omega,show b+(k-b)=k by omega]
  constructor
  · refine ⟨by omega,by omega,by omega,?_,?_⟩ <;>
      rcases e with f|⟨_,f⟩ <;> omega
  rcases e with f|⟨h1,f⟩
  · exact .inl (by omega)
  exact .inr ⟨by omega,by omega⟩

end A366724.LastFour
#print axioms A366724.LastFour.around
#print axioms A366724.LastFour.one_lens
