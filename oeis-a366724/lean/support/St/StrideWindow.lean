import StrideFlight

namespace A366724.Step
open RowTest Local
variable {k j y p m s L a x u : ℕ}

theorem width_le (atop : 2*a ≤ k+1) (as0 : a ≤ u) (uk : u ≤ k+1)
    (sz : x=k+1-2*a) : width k u ≤ width k a+(u-a)*x := by
  have r : (x:ℤ)=(k:ℤ)+1-2*a := by omega
  have z : (u:ℤ)*(k+1-u:ℤ) ≤ (a:ℤ)*(k+1-a:ℤ)+((u:ℤ)-a)*x := by
    rw [r]
    linarith only [sq_nonneg ((u:ℤ)-a)]
  apply Int.ofNat_le.mp
  unfold width
  rw [Nat.cast_mul,Nat.cast_sub uk,Nat.cast_add,Nat.cast_add,Nat.cast_mul,Nat.cast_mul,
    Nat.cast_sub (show a ≤ k+1 by omega),Nat.cast_sub as0]
  push_cast
  exact z

theorem width_sum (atop : 2*a ≤ k+1) (as0 : a ≤ s) (sp : s ≤ a+p)
    (sz : x=k+1-2*a) (q : ℕ) (sk : s+q ≤ k+1) :
    2*Local.span k (s+q) ≤ 2*Local.span k s + 2*q*width k a+(2*p+q)*q*x := by
  induction q with
  | zero => simp
  | succ q ih =>
    specialize ih (by omega)
    have b := width_le atop (show a ≤ s+q by omega) (by omega) sz
    have t := Nat.mul_le_mul_right x (show s+q-a ≤ p+q by omega)
    rw [← add_assoc,span_step]
    unfold width at b ih ⊢
    linarith only [ih,b,t,Nat.zero_le x]

theorem cover (g : Grid k m false L) (full : Local.span k k ≤ L)
    (hp : 3 ≤ p) (lo : 2 ≤ j) (hi : 2*(j+7*p) ≤ k)
    (l : p*width k (j-1) < m) (r : m ≤ p*width k j)
    (close : 24*p^2*(k+1-2*(j-1)) ≤ width k (j-1))
    (flag : p%3 ≠ 0 ∨ (5 ≤ p ∧ k ≤ 3*j) ∨ 2*k ≤ 5*j) :
    k < 6*p*(p.gcd (6*m))^2 := by
  have pm : 1 ≤ m := by omega
  have room := (Local.span_mono k (show j ≤ k by omega)).trans full
  obtain ⟨y,y1,y2,md⟩ := next_hit pm room
  have top := span_floor (k:=k) (j:=j) (q:=p) (by omega)
  obtain ⟨s,js,sj,left,right⟩ := trap (show 1 ≤ p by omega) y1 (by omega : y ≤ Local.span k (j+p))
  have pace (i : ℕ) (si : s ≤ i) (is0 : i ≤ s+5*p+1) :
      Local.span k i+m ≤ Local.span k (i+p) := by
    have step := wider (show j ≤ i by omega) (show j+i ≤ k+1 by omega)
    exact (Nat.add_le_add_left (r.trans (Nat.mul_le_mul_left p step)) _).trans
      (span_floor (by omega))
  have w := width_sum (show 2*(j-1) ≤ k+1 by omega) (show j-1 ≤ s by omega)
    (show s ≤ j-1+p by omega) rfl (6*p-1) (by omega)
  have ab : s+(6*p-1)=s+6*p-1 := by omega
  rw [ab] at w
  let x := k+1-2*(j-1)
  have v := Nat.mul_le_mul_right x (Nat.mul_le_mul
    (show 2*p+(6*p-1) ≤ 8*p by omega) (show 6*p-1 ≤ 6*p by omega))
  have b := Nat.mul_le_mul_right (width k (j-1)) (show 2*(6*p-1)+2=12*p by omega).le
  unfold x at v
  have zh : Local.span k (s+6*p-1) ≤ Local.span k s+6*m := by linarith only [w,b,v,l,close]
  exact seven_mark g hp (by omega) (by omega) md left right
    ((Local.span_mono k (by omega : s+6*p+1 ≤ k)).trans full) pace zh (by omega) (by omega)

end A366724.Step
#print axioms A366724.Step.cover
