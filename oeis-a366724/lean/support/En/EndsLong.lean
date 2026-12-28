import EndsLog
namespace A366724.LastFour
open Local Depot

variable {v x m a b k n t : ℕ} {u : ℕ → ℕ}

theorem triple (hv : 2 ≤ v) (hk : 50000 < k) (s : 2^(v-1) ≤ k)
    (va : v < a) (ab : a < b) (bk : b < k)
    (p : Cross.located v (x+m) a) (q : Cross.located v (x+2*m) b)
    (z : Cross.located v (x+3*m) k) :
    9*k ≤ 10*b ∧ 3*v^2 ≤ b ∧ Lens (k-b) (b-a-(k-b)) b := by
  have f := Opening.zone hv p (ab.le.trans bk.le)
  have g := Opening.zone hv q bk.le
  have h := Opening.zone hv z le_rfl
  have e : 32*(12*k*v*(v+1)) ≤ 3*k^2 := weight (area hk s)
  have qb := high (by omega : 2 ≤ b) hk (by omega)
  obtain ⟨vb,small⟩ := allows hk s qb
  have dec := Cross.jump_decreases hv p q z (by ring) va ab bk vb
  have j : k-b+(b-a-(k-b))<b := by omega
  refine ⟨qb,vb,by omega,by omega,j,?_ ,?_⟩
  all_goals
    unfold budget at small
    have u : (2*(b:ℤ)+1)^2 = (((2*b+1)^2:ℕ):ℤ) := by push_cast;rfl
    unfold center
    rw [relation j,u,show b-(k-b+(b-a-(k-b)))=a by omega,show b+(k-b)=k by omega]
    omega

theorem global (hm : 1 ≤ m) (p : Cross.path (n+2) x m u)
    (hk : 50000 < u (n+3)) :
    9*u (n+3) ≤ 10*u (n+2) ∧ 3*(n+2)^2 ≤ u (n+2) ∧
    Lens (u (n+3)-u (n+2)) (u (n+2)-u (n+1)-(u (n+3)-u (n+2))) (u (n+2)) := by
  have hv : 2 ≤ n+2 := by omega
  have exp := Ladder.exponent hv hm p rfl
  have lim : 3*(n+2) ≤ u (n+2+1) := by
    have e := (Step2048.distant hv hm p).1
    omega
  have f := (as_pos (p n (by omega))).2.1
  have h1 := Cross.all_distinct hv hm p lim (show n < n+1 by omega) (by omega)
  have h2 := Cross.all_distinct hv hm p lim (show n+1 < n+2 by omega) (by omega)
  have h3 := Cross.all_distinct hv hm p lim (show n+2 < n+3 by omega) le_rfl
  refine triple (x:=x+n*m) (m:=m) hv hk exp (by omega) h2 h3 ?_ ?_ ?_
  · convert p (n+1) (by omega) using 1
    ring
  · convert p (n+2) (by omega) using 1
    ring
  · convert p (n+3) le_rfl using 1
    ring

end A366724.LastFour
#print axioms A366724.LastFour.triple
#print axioms A366724.LastFour.global
