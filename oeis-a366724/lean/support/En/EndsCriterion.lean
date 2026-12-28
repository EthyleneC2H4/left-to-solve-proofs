import EndsCatch
import DateExact
import ExactPrefix

namespace A366724.LastFour
open Local Dates Depot

variable {k i n b r d : ℕ}

theorem room (h : 50000 < k) : floor24 k+k^2 < (k+1)^4 := by
  apply Int.ofNat_lt.mp
  rw [Nat.cast_add,Nat.cast_pow,Nat.cast_pow,Nat.cast_add,Nat.cast_one,cast_floor (by omega)]
  unfold Quartic.P
  have q : (50000:ℤ) < k := by omega
  have a : 0 ≤ (k:ℤ)^2*(k-100) := mul_nonneg (sq_nonneg _) (by omega)
  have g : 50*(k:ℤ) ≤ (k:ℤ)^2 := by nlinarith only [q]
  linarith only [a,g,q]

theorem phaseBound (h : 50000 < k) (j : i < columns k) : Dates.phase (day k i) ≤ k := by
  have t := Nat.log2_self_le (show k≠0 by omega)
  have q := area (v:=k.log2+1) h (by simpa only [Nat.add_sub_cancel] using t)
  have w : 2*columns k=(k.log2+2)*(k.log2+1) := by
    rw [columns,twice,show k.log2+2-1=k.log2+1 by omega]
  have g : 24*i ≤ k := by linarith only [w,q,j,Nat.zero_le i]
  have x := Nat.mul_le_mul_left k g
  have y : 24*k*i ≤ k^2 := by linarith only [x]
  have low : 24*day k i < (k+1)^4 := by
    apply lt_of_le_of_lt _ (room h)
    dsimp only [day]
    rw [mul_assoc 24 k] at y
    omega
  rw [show (k+1)^4=((k+1)^2)^2 by ring] at low
  exact Nat.le_of_lt_succ (Nat.sqrt_lt'.mpr (Nat.sqrt_lt'.mpr low))

theorem failed (x : screen r d=false) :
    ∃ T m, Dates.phase T ≤ locate r d+r ∧ clean T m=false := by
  simp only [screen] at x
  split at x
  · next e =>
      simp only [legal,decide_eq_true_eq] at e
      rw [← Bool.not_eq_true,scan,Pin.all_good] at x
      simp only [Pin.all_good] at x
      push Not at x
      obtain ⟨i,hi,j,_,bad⟩ := x
      exact ⟨_,_,phaseBound e.2.2.2.2.1 hi,Bool.eq_false_iff.mpr bad⟩
  contradiction

theorem through (s : LastFour.Safe 1 5001) (hn : 2 ≤ n) :
    (∀ m, 1 < m → m ≤ n → formula m) ↔
      ∀ r d, locate r d+r < n → screen r d=true := by
  constructor
  · intro t r d y
    by_contra w
    obtain ⟨T,m,ht,h⟩ := failed (Bool.eq_false_iff.mpr w)
    rw [(Dates.each hn).mp t T m (ht.trans_lt y)] at h
    contradiction
  intro g m a l
  apply Local.horizon a l
  rintro v hv ⟨t,z,hz,ht,p⟩
  obtain ⟨k,low,r,d,e,w⟩ := findHit s hn hv hz ht p
  rw [g _ _ (e.trans_lt low)] at w
  contradiction

theorem equivalent (s : LastFour.Safe 1 5001) :
    (type_of% @OMA.S_oeis_a366724.main) ↔ ∀ r d, screen r d=true := by
  refine ⟨accepts,?_⟩
  intro w m hm
  exact (through s hm).mpr (fun r d _ ↦ w r d) m hm le_rfl

end A366724.LastFour
#check @A366724.LastFour.through
#check @A366724.LastFour.equivalent
#print axioms A366724.LastFour.failed
#print axioms A366724.LastFour.through
#print axioms A366724.LastFour.equivalent
