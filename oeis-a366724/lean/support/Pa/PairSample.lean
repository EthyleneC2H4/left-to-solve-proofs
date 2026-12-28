import PairCurve
namespace A366724.Pair
open A366724.Filters

def remJ (u v l a g : ℕ) := (jplus u v a g + 13*(l-1))%l

def test (u v l a g : ℕ) :=
  let y := remJ u v l a g
  decide (pos u v a g y % l = neg u v a g y % l)

def mark (u v l g a : ℕ) :=
  if test u v l a g then 1 <<< remJ u v l a g else 0

def col (u v l g : ℕ) := collect (mark u v l g) l
def allJ (u v l : ℕ) := collect (col u v l) l

variable {u v a g y l : ℕ}

theorem readJ (e : Node u v a g y) (hl : 0 < l) :
    remJ u v l (a%l) (g%l) = y%l := by
  have x : jplus u v (a%l) (g%l) ≡ jplus u v a g [MOD l] := by
    apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
    unfold jplus
    simp only [Nat.cast_mul,Nat.cast_pow,Nat.cast_add,ZMod.natCast_mod]
  have t : jplus u v a g+13*(l-1)=13*l+y := by rw [e.line];omega
  have s := x.add_right (13*(l-1))
  rw [t,mul_comm 13 l] at s
  exact s.trans Nat.ModEq.modulus_mul_add

theorem pass (e : Node u v a g y) (hl : 0 < l) :
    test u v l (a%l) (g%l)=true := by
  simp only [test,readJ e hl,decide_eq_true_eq]
  apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
  have w := congrArg (fun k : ℕ ↦ (k:ZMod l)) e.step
  unfold pos neg at *
  simp only [Nat.cast_mul,Nat.cast_pow,Nat.cast_add,ZMod.natCast_mod] at *
  exact w

theorem col_hit (e : Node u v a g y) (hl : 0 < l) :
    (col u v l (g%l)).testBit (y%l) = true := by
  apply gathered (Nat.mod_lt a hl)
  simp [mark,pass e hl,readJ e hl,Nat.shiftLeft_eq]

theorem all_hit (e : Node u v a g y) (hl : 0 < l) :
    (allJ u v l).testBit (y%l) = true :=
  gathered (Nat.mod_lt _ hl) (col_hit e hl)

end A366724.Pair
#print axioms A366724.Pair.col_hit
#print axioms A366724.Pair.all_hit
