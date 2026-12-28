import ShallowRows
namespace A366724.RowTest
open Local
variable {k p v m L : ℕ}

theorem spacing (g : Interior k v m L) (high : 500 ≤ k)
    (hp : 1 ≤ p) (good : p%3 ≠ 0) (wide : 100*p^3 ≤ k) : p*k^2 < 6*m := by
  have lower := strong g high
  have pk : 100*p ≤ k := by
    have t := Nat.pow_le_pow_right hp (show 1 ≤ 3 by omega)
    rw [pow_one] at t
    omega
  have small : p*k < m := by
    linarith only [lower,Nat.mul_le_mul_right k pk,Nat.zero_le (k^2)]
  by_contra! stop
  obtain ⟨j,hj,jk,l,r⟩ := row_choice (by omega : 100 ≤ k) small stop
  have t := span_floor (k:=k) (j:=j) (q:=p) (by omega)
  have b : Local.span k j ≤ L := (Local.span_mono k (by omega : j ≤ k)).trans g.full
  obtain ⟨y,ay,by',co⟩ := next_hit (by have := g.hm;omega : 1 ≤ m) b
  obtain ⟨s,js,sj,sy,ys⟩ := trap hp ay (by omega : y ≤ Local.span k (j+p))
  refine seven g.grid (dvd_refl _) hp (by omega) (by omega) co sy ys
    ((Local.span_mono k (by omega : s+6*p+1 ≤ k)).trans g.full)
    ?_ ?_ (inside_lock hp good wide (by omega) (by omega))
    (inside_lock hp good wide (by omega) (by omega))
  · intro i a c
    have h := slide (show j ≤ i by omega) (show 2*i+p ≤ k+1 by omega)
    omega
  have u := base_width (p:=p) (q:=6*p-1) hj js (by omega) (by omega : j ≤ k)
  rw [show s+(6*p-1)=s+6*p-1 by omega] at u
  apply le_trans u
  apply Nat.add_le_add_left
  apply Nat.le_of_mul_le_mul_right _ hp
  have q : 42*p^3*k ≤ m := by
    linarith only [Nat.mul_le_mul_right k wide,lower,Nat.zero_le (k^2)]
  have z := Nat.mul_le_mul_left (6*p-1) l.le
  have a := Nat.mul_le_mul_right (7*p*k*p) (show 6*p-1 ≤ 6*p by omega)
  have e : (6*p-1+1)*m=6*p*m := by rw [Nat.sub_add_cancel (by omega)]
  linarith only [a,z,e,q]

theorem power32 (g : Interior k v m L) (high : 10^7 ≤ k) : 5*k^2 < m := by
  have t := spacing g (by omega) (show 1 ≤ 32 by decide) (by decide) (by norm_num; omega)
  linarith only [t,Nat.zero_le (k^2)]
end A366724.RowTest
#print axioms A366724.RowTest.spacing
#print axioms A366724.RowTest.power32
