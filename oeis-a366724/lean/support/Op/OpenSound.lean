import OpenCore
namespace A366724.Opening
open Depot
variable {u y w j k a b c d l h n : ℕ}

structure Fits (u y w j : ℕ) : Prop where
  level : 2 ≤ j
  left : floor24 j+y ≤ u+w
  right : u ≤ floor24 j+w+y

theorem bad_gap (t : Fits u y w j) (g : gap u y w k = true) : False := by
  obtain ⟨k0,x,z⟩ := of_decide_eq_true g
  rcases le_or_gt j k with a|a
  · have := floor_order (le_trans (by decide : 1 ≤ 2) t.level) a
    have := t.right
    omega
  have := floor_order (by omega : 1 ≤ k+1) a
  have := t.left
  omega

theorem bad_none (t : Fits u y w j) (g : noneAt u y w k=true) : False := by
  rw [noneAt,Bool.or_eq_true,decide_eq_true_eq] at g
  rcases g with q|q
  · have := floor_order (by decide : 1 ≤ 2) t.level
    have := t.left
    omega
  exact bad_gap t q

structure Chain (a b c d : ℕ) : Prop where
  start : a ≤ 2048
  bc : b < c
  left : Fits (2*floor24 b) (floor24 c) (3*b^2) a
  right : Fits (2*floor24 c) (floor24 b) (3*b^2) d
  c0 : 2 ≤ c

theorem dropped (e : Chain a b c d) (g : drop b c=true) : False := by
  simp only [drop,Bool.or_eq_true,projected] at g
  rcases g with (((r|r)|r)|r)|r
  · exact bad_gap e.right r
  · exact bad_gap e.right r
  · exact bad_gap e.right r
  · exact bad_none e.right r
  exact bad_none e.left r

def Free (b : ℕ) : Prop := ∀ a c d, Chain a b c d → False

theorem no_interval (t : interval b l h=true) : Free b := by
  intro a c d e
  simp only [interval,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good] at t
  obtain ⟨⟨u,v⟩,p⟩ := t
  have lo : l < c := by
    by_contra! z
    have h0 := floor_order (le_trans (by decide : 1 ≤ 2) e.left.level) e.start
    have h1 := floor_order (le_trans (by decide : 1 ≤ 2) e.c0) z
    have h2 := e.left.right
    have h3 := e.bc
    omega
  have hi : c ≤ h := by
    by_contra! z
    have h1 := floor_order (by omega : 1 ≤ h+1) z
    have h2 := e.left.left
    omega
  have z := p (c-l-1) (by omega)
  rw [show l+(c-l-1)+1=c by omega] at z
  exact dropped e z

def RangeOK (a b : ℕ) : Prop := ∀ k, a ≤ k → k < b → Free k

theorem validated (s : region a n = true) : RangeOK a (a+n) := by
  intro k l h
  have t := Pin.all_good.mp s (k-a) (by omega)
  rw [Nat.add_sub_of_le l] at t
  exact no_interval t

theorem stretched (s : long a n = true) : RangeOK a (a+n) := by
  intro k l h
  have t := Pin.all_good.mp s (k-a) (by omega)
  rw [Nat.add_sub_of_le l,flat] at t
  exact no_interval t

theorem merge (x : RangeOK a b) (y : RangeOK b c) : RangeOK a c := by
  intro k l h
  exact (lt_or_ge k b).elim (x k l) (fun t ↦ y k t h)

end A366724.Opening
#print axioms A366724.Opening.validated
#print axioms A366724.Opening.stretched
