import LadSize
namespace A366724.Ladder
variable {K v x m n d : ℕ} {u : ℕ → ℕ}

theorem power_floor (h : 0 < K)
    (test : ∀ d : ℕ, 2^(2*d) ≤ K → ∀ L, L ≤ v → pile L (d+1) ≤ K) :
    2^(v-1) ≤ K := by
  let d := K.log2/2
  have e := Nat.log2_self_le h.ne'
  have a : 2^(2*d) ≤ K := by
    exact (Nat.pow_le_pow_right (by decide : 0 < 2) (show 2*d ≤ K.log2 by unfold d;omega)).trans e
  have cap : K < 4^(d+1) := by
    rw [show (4:ℕ)=2^2 by decide,← pow_mul]
    exact Nat.lt_log2_self.trans_le
      (Nat.pow_le_pow_right (by decide : 0 < 2) (by unfold d;omega))
  have k : v < 2*d+3 := by
    by_contra! w
    have r := test d a (2*d+3) w
    rw [headway] at r
    omega
  by_cases s : v ≤ 2*d+1
  · exact (Nat.pow_le_pow_right (by decide : 0 < 2) (show v-1 ≤ 2*d by omega)).trans a
  have t := test d a (2*d+2) (by omega)
  have m : pile (2*d+2) d ≤ pile (2*d+2) (d+1) := by
    change pile (2*d+2) d ≤ (∑ i ∈ Finset.range (d+1+1), (2*d+2).choose i)
    rw [Finset.sum_range_succ]
    exact Nat.le_add_right _ _
  have g := headway d
  rw [show 2*d+3=2*d+2+1 by omega,add_pile,show (4:ℕ)=2^2 by decide,← pow_mul,
      show 2*(d+1)=v-1+1 by omega,pow_succ] at g
  omega

theorem strong (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 2^(v-1) ≤ K := by
  have high := lower hv hm p e
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have z := Bend.full_cubic (by omega : 3 ≤ v) hm p e (b.2.trans_eq e.symm) (b.1.trans_eq e.symm)
  have h : (v+1)^3 ≤ K := by have := b.2;omega
  obtain ⟨B,bl,br⟩ := size (by omega : 1 ≤ v+1)
  refine power_floor (by have := b.2;omega) ?_
  intro d t L l
  have extra := Nat.le_mul_of_pos_right (B^4) (show 0 < v+1-L by omega)
  exact count hv hm p e l (bl.trans extra) (bound high h br t)

end A366724.Ladder
#check @A366724.Ladder.strong
#print axioms A366724.Ladder.strong
