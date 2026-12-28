import RetFront
import RetRear
namespace A366724.Return
open Local Orbit
variable {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ} {k v x m z H a J : ℕ}
    (c : Crossing s k v x m z) (h : Phase s R k (start k) z H)
include c h
theorem obtain_record (unit : Straight s (start k) z k v)
    (many : start k ≤ x+a*m) (al : a < v) :
    ∃ b ≤ z, s b=k ∧ v-a+1 ≤ s (b+1) := by
  have last := c.endEq
  rw [Nat.succ_mul] at last
  have atV := c.visits v (by omega)
  have av := Nat.mul_le_mul_right m al.le
  have bp : start k ≤ x+v*m := by omega
  have hm := c.step
  have vk := c.vk
  have diff : k-v < m := by
    by_contra! bad
    have q := straight_run unit bp atV (i:=m) (by omega) (by omega)
    rw [show x+v*m+m=z by omega,c.at_end] at q
    omega
  let y := x+a*m+(k-v)
  have run (r : ℕ) (hr : r ≤ v-a) : s (y+r*m)=k := by
    have r' : a+r ≤ v := by omega
    have pos := Nat.mul_le_mul_right m (show a ≤ a+r by omega)
    have le := Nat.mul_le_mul_right m r'
    have top := c.visits (a+r) (by omega)
    have q := straight_run unit (show start k ≤ x+(a+r)*m by
      change start k ≤ x+a*m at many; omega) top (i:=k-v) (by omega) (by omega)
    rw [add_mul] at q
    rw [show y+r*m=x+(a*m+r*m)+(k-v) by unfold y; omega,q]
    omega
  have s0 : s y=k := by simpa using run 0 (by omega)
  have high := h.rule.progression y m (v-a) hm (fun r hr ↦ (run r hr).trans s0.symm)
  have top := run (v-a) le_rfl
  have eq : y+(v-a)*m=x+v*m+(k-v) := by unfold y; rw [Nat.sub_mul]; omega
  refine ⟨y+(v-a)*m,by omega,top,?_⟩
  rw [h.rule.next,top]
  rw [s0] at high
  exact high

theorem gained (unit : Straight s (start k) z k v)
    (many : start k ≤ x+a*m) (al : a < v) (reach : J ≤ v-a+1)
    (low : H+3 ≤ J) (top : 2*J ≤ k+2) :
    Return.Strip k m H J := by
  obtain ⟨b,bz,t,score⟩ := obtain_record c h unit many al
  obtain ⟨p,_,base⟩ := h.get_grade bz t (by omega : 1 ≤ H+3) (by omega)
  obtain ⟨q,qb,stop⟩ := h.get_grade bz t (by omega : 1 ≤ J) (reach.trans score)
  have g := c.vk
  exact strip_of c.low (by omega) (by omega)
    (c.copied h base stop (by omega) le_rfl top low)
end A366724.Return
#print axioms A366724.Return.gained
