import RetLoose
namespace A366724.Return
variable {x v m K n i j : ℕ} {u : ℕ → ℕ}

namespace Segment
variable (p : Segment K v x m u)
include p

theorem convex (hv : 28 ≤ v) (sm : K ≤ 2*(v+4)^2)
    (lo : 4*(v+1) ≤ 5*i) (si : 7*(v+1) ≤ 8*(i+2)) (endp : i+3 ≤ v) :
    2*u (i+1) ≤ u i+u (i+2) := by
  have l := p.big
  have k := p.earlier (i+2) (by omega)
  have sq := Nat.pow_le_pow_left si 2
  rcases lt_or_ge (16*v) K with late|late
  · have h (j : ℕ) (a : i ≤ j) (b : j+1 ≤ v) :=
      Bend.either_side l late (by omega : 3 ≤ v)
        (p.sizeable b (by omega)) (p.seen j b)
    have cap : 5*(u (i+2)+1) ≤ 16*(i+2)^2 := by
      linarith only [k,sq,sm,Nat.mul_le_mul_left v hv,hv]
    exact Bend.flat (n:=i+2) (m:=m) (c:=x+(i+2)*m) (by omega) (by omega) cap
      (by ring) (by ring) (h _ le_rfl (by omega)) (h _ (by omega) (by omega))
      (h _ (by omega) (by omega))
  have f (j : ℕ) (a : i ≤ j) (b : j+1 ≤ v) :
      1500 ≤ u j ∧ 5*v ≤ 2*u j := by
    have z := p.large_end b (by omega)
    have := p.short
    omega
  have h (j : ℕ) (a : i ≤ j) (b : j+1 ≤ v) :=
    shift_bound (by omega : 3 ≤ v) (f j a b).1 (f j a b).2 (p.seen j b)
  have cap : 5*(u (i+2)+1) ≤ (i+2)^2 := by
    have vb : 128 ≤ v := by omega
    linarith only [k,sq,late,Nat.mul_le_mul_left v vb,vb]
  exact flat_wide (n:=i+2) (m:=m) (c:=x+(i+2)*m) (by omega) (by omega) cap
    (by ring) (by ring) (h _ le_rfl (by omega)) (h _ (by omega) (by omega))
    (h _ (by omega) (by omega))

theorem no : False := by
  have l := p.big
  have sm : K ≤ 2*(v+4)^2 := le_of_not_gt p.third
  have vb : 28 ≤ v := by
    by_contra! bad
    have z := Nat.pow_le_pow_left (show v+4 ≤ 31 by omega) 2
    norm_num at z
    omega
  let r := (v+1)/16
  let i := v-1-2*r
  have a : i+2*r+1=v := by unfold i r;omega
  have z : v ≤ 30*r := by unfold r;omega
  have b : 4*(v+1) ≤ 5*i := by unfold i r;omega
  have s : 7*(v+1) ≤ 8*(i+2) := by unfold i r;omega
  have t := Bend.twice (u:=u) (i:=i) (r:=r)
    (fun j lo hi ↦ p.convex vb sm (by omega) (by omega) (by omega))
  have q := p.inc (show i < i+r by omega) (by omega)
  have w := Cross.gap_ceiling p.low (p.seen i (by omega)) (p.seen (i+r) (by omega))
    (p.seen (i+2*r) a.le) (by ring) q (by omega)
  have diff : r ≤ u (i+r)-u i := by
    have inc0 (j : ℕ) (h : j ≤ r) : u i+j ≤ u (i+j) := by
      induction j with
      | zero => simp
      | succ j ih =>
        exact (Nat.succ_le_succ (ih (by omega))).trans
          (p.inc (show i+j < i+j.succ by omega) (by omega))
    have := inc0 r le_rfl
    omega
  have m0 := p.large_end (i:=i+r) (by omega) (by omega)
  have p1 := Nat.mul_le_mul (show 1880 ≤ u (i+r) by omega) (Nat.pow_le_pow_left diff 2)
  have p2 := Nat.pow_le_pow_left z 2
  have t0 : 2*(v^2+v-2) ≤ 2*(v^2+v) := by omega
  linarith only [w,t0,p1,p2,Nat.mul_le_mul_left v vb,vb]
end Segment

theorem Old.half (p : Old K v x m) : K < 2*v := by
  rcases p.split with h|h
  · exact h
  obtain ⟨_,q⟩ := p.prepare h.le
  exact q.no.elim

end A366724.Return
#check @A366724.Return.Old.half
#print axioms A366724.Return.Old.half
