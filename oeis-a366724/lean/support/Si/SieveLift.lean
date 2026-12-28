import SieveTiles
import ContactBox
namespace A366724.Filters
open A366724.Moving
variable {a h m p N i n : ℕ}

theorem cast_value (p i : ℕ) (hp : 0 < p) :
    (value p (i%p):ZMod p) = (P i:ZMod p)+72 := by
  have b := Nat.mul_le_mul_left 13 (Nat.pow_le_pow_left (Nat.mod_lt i hp).le 2)
  have t : 13*(i%p)^2 ≤ (i%p)^4+2*(i%p)^3+82*(i%p)+13*p^2 :=
    b.trans (Nat.le_add_left _ _)
  unfold value P
  rw [ZMod.natCast_mod,Nat.cast_sub t]
  push_cast
  rw [ZMod.natCast_mod,ZMod.natCast_self]
  ring

theorem lookup (hp : 0 < p) (e : Actual a h m) :
    (2*value p ((a+h)%p)+p-value p (a%p))%p=value p ((a+h+m)%p) := by
  have r : value p (a%p) < p := Nat.mod_lt _ hp
  have k : value p (a%p) ≤ 2*value p ((a+h)%p)+p := by omega
  have h0 := congrArg (fun j : ℤ ↦ (j:ZMod p)) e.eq
  rw [Int.cast_add,Int.cast_mul,Int.cast_ofNat] at h0
  have z : ((2*value p ((a+h)%p)+p-value p (a%p):ℕ):ZMod p) =
      (value p ((a+h+m)%p):ZMod p) := by
    rw [Nat.cast_sub k,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,ZMod.natCast_self,
      cast_value _ _ hp,cast_value _ _ hp,cast_value _ _ hp]
    linear_combination -h0
  have v := congrArg ZMod.val z
  rw [ZMod.val_natCast,ZMod.val_natCast,Nat.mod_eq_of_lt (show value p ((a+h+m)%p) < p
    by exact Nat.mod_lt _ hp)] at v
  exact v

theorem hit (hp : 0 < p) (e : Actual a h m) (endp : m ≤ N) :
    (periodic p h N).testBit m=true := by
  apply tile_hit hp endp
  apply board_hit hp (Nat.mod_lt _ hp)
  apply catalog_hit (Nat.mod_lt a hp) hp (Nat.mod_lt _ hp) (Nat.add_mod a h p).symm
  rw [← Nat.add_mod (a+h) m p]
  exact lookup hp e

theorem none {l : List ℕ} (ok : sweep N l i n=true) (pos : ∀ r ∈ l, 0 < r)
    (lo : i ≤ h) (hi : h < i+n) (lm : m ≤ N) (large : m+7 ≤ h) :
    ¬Actual a h m := by
  intro e
  exact (retained l e.hl large (N:=N) fun r h ↦ hit (pos r h) e lm).not_ge (swept ok lo hi)

end A366724.Filters
#print axioms A366724.Filters.lookup
#print axioms A366724.Filters.none

