import TrioSamples
import TrioData
namespace A366724.Trio
variable {t x m v i n s k K X : ℕ} {u : ℕ → ℕ}

theorem combo (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (f : 16*v < K)
    (w : 3*s ≤ v+1) (q : v+1 ≤ 5*s) (a : X=mid (u s))
    (size : (8*date x)^5 ≤ X^12) : Target X (mid (u (2*s))) (mid (u (3*s))) (date x) := by
  obtain ⟨l,r,y⟩ := frame hv hm p e f w q
  rw [← a] at y
  have range (i : ℕ) (t : s ≤ i) (h : i ≤ v+1) :
      X ≤ mid (u i) ∧ 5*mid (u i) ≤ 8*X := by
    have m0 := Cross.path_mono p t h
    have m1 := Cross.path_mono p h le_rfl
    unfold mid at *
    omega
  have good (i : ℕ) (h : i ≤ v+1) :=
    crop hv l r y (p i h) (by have := Cross.path_mono p h le_rfl;omega)
  obtain ⟨b1,b2⟩ := range (2*s) (by omega) (by omega)
  obtain ⟨c1,c2⟩ := range (3*s) (by omega) w
  have odd (i) : Odd (mid (u i)) := ⟨_,rfl⟩
  have h1 := good s (by omega)
  have h2 := good (2*s) (by omega)
  have h3 := good (3*s) w
  rw [← a] at h1
  refine ⟨by omega,b1,⟨a.symm ▸ odd s,odd _,odd _⟩,size,?_,?_,?_,?_⟩
  all_goals
    unfold date at h1 h2 h3 ⊢
    linarith only [h1.1,h1.2,h2.1,h2.2,h3.1,h3.2,
      Nat.pow_le_pow_left b1 2,Nat.pow_le_pow_left b2 2,
      Nat.pow_le_pow_left c1 2,Nat.pow_le_pow_left c2 2,Nat.zero_le x,Nat.zero_le (X^2)]

theorem cut (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (f : 16*v < K)
    (w : 3*s ≤ v+1) (q : v+1 ≤ 5*s) (a : X=mid (u s))
    (top : X ≤ 2^100000) : X^12 < (8*date x)^5 := by
  by_contra! bad
  have g := combo hv hm p e f w q a bad
  exact empty_zone _ _ _ _ g g.big top

theorem origin (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (f : 16*v < K)
    (top : K < 2^99999) : K^3 < 192*(u 0+2)^5 := by
  let s := (v+1)/3
  have w : 3*s ≤ v+1 := by unfold s;omega
  have q : v+1 ≤ 5*s := by unfold s;omega
  have h := (frame hv hm p e f w q).2.2
  have le := Cross.path_mono p (show s ≤ v+1 by omega) le_rfl
  have bound : mid (u s) ≤ 2^100000 := by
    have z : (2:ℕ)^100000=2^99999*2 := by
      rw [show 100000=99999+1 by rfl,pow_succ]
    unfold mid;omega
  have charge := cut hv hm p e f w q rfl bound
  have base := (any_box hv (p 0 (by omega))).2
  rw [zero_mul,add_zero] at base
  have cap : 8*date x ≤ 128*(u 0+2)^4 := by
    unfold date
    unfold Bend.stamp at base
    omega
  by_contra! bad
  linarith only [charge,Nat.pow_le_pow_left bad 4,Nat.pow_le_pow_left cap 5,
    Nat.pow_le_pow_left h 12,Nat.zero_le ((u 0+2)^20)]

end A366724.Trio
#check @A366724.Trio.origin
#print axioms A366724.Trio.cut
#print axioms A366724.Trio.origin
